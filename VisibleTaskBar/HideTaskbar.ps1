if (!([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole("Administrators")) 
{ 
    Start-Process powershell.exe "-File `"$PSCommandPath`"" -Verb RunAs; exit
}

Add-Type -TypeDefinition @'
using System;
using System.Runtime.InteropServices;
public class User32 {
    [DllImport("user32.dll")]
    public static extern IntPtr FindWindow(string className, string windowName);
    [DllImport("user32.dll")]
    public static extern bool ShowWindow(IntPtr hwnd, int nCmdShow);
}
'@;

$hwnd = [User32]::FindWindow('Shell_TrayWnd', '');
[User32]::ShowWindow($hwnd, 0);