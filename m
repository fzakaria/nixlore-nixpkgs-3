From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenRA 20180307 fails to run mods on Gentoo Linux
Date: Sat, 14 Apr 2018 05:40:56 +0000
Message-ID: <38925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38925
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
On Gentoo Linux (testing branch with the ~amd64 keyword accepted in /etc/portage/make.conf) I installed Nix using the installer script on the website, then I ran:
```bash
nix-env -i openra
```
after environment variables were properly set. It installed OpenRA 20180307 without a problem, then I ran `openra`, it started the mod-selecting dialog without a problem. No matter which mod I choose I got the command-line output:
```bash
Fontconfig warning: line 5: unknown element "its:rules"
Fontconfig warning: line 6: unknown element "its:translateRule"
Fontconfig error: line 6: invalid attribute 'translate'
Fontconfig error: line 6: invalid attribute 'selector'
Fontconfig error: line 7: invalid attribute 'xmlns:its'
Fontconfig error: line 7: invalid attribute 'version'
Fontconfig warning: line 9: unknown element "description"
Fontconfig error: Cannot load default config file
Gtk-Message: 15:25:41.290: GtkDialog mapped without a transient parent. This is disc

(zenity:15620): Gtk-WARNING **: 15:25:41.293: Could not find the icon 'pan-down-symbolic'. The 'hicolor' theme
was not found either, perhaps you need to install it.
You can get a copy from:
        http://icon-theme.freedesktop.org/releases
exception inside UnhandledException handler: An exception was thrown by the type initializer for System.Console

[ERROR] FATAL UNHANDLED EXCEPTION: System.TypeInitializationException: An exception was thrown by the type initializer for System.Console ---> System.TypeInitializationException: An exception was thrown by the type initializer for System.ConsoleDriver ---> System.Exception: Magic number is wrong: 542
  at System.TermInfoReader.ReadHeader (System.Byte[] buffer, System.Int32& position) [0x00000] in <filename unknown>:0 
  at System.TermInfoReader..ctor (System.String term, System.String filename) [0x00000] in <filename unknown>:0 
  at System.TermInfoDriver..ctor (System.String term) [0x00000] in <filename unknown>:0 
  at System.ConsoleDriver.CreateTermInfoDriver (System.String term) [0x00000] in <filename unknown>:0 
  at System.ConsoleDriver..cctor () [0x00000] in <filename unknown>:0 
  --- End of inner exception stack trace ---
  at System.Console.SetupStreams (System.Text.Encoding inputEncoding, System.Text.Encoding outputEncoding) [0x00000] in <filename unknown>:0 
  at System.Console..cctor () [0x00000] in <filename unknown>:0 
  --- End of inner exception stack trace ---
  at System.Diagnostics.Process.Start_noshell (System.Diagnostics.ProcessStartInfo startInfo, System.Diagnostics.Process process) [0x00000] in <filename unknown>:0 
  at System.Diagnostics.Process.Start_common (System.Diagnostics.ProcessStartInfo startInfo, System.Diagnostics.Process process) [0x00000] in <filename unknown>:0 
  at System.Diagnostics.Process.Start (System.Diagnostics.ProcessStartInfo startInfo) [0x00000] in <filename unknown>:0 
  at OpenRA.Platform.GetCurrentPlatform () [0x00000] in <filename unknown>:0 
```
and it crashed.

### Steps to reproduce
On Gentoo Linux (testing branch), with an Xorg server all set up and running i3, run:
```bash
curl https://nixos.org/nix/install | sh
nix-env -i openra
openra
```
then in the dialog that pops up select whichever mod you want. It should then crash and you should get the above output at the command-line. This error may not be Nix-specific as OpenRA 20180307 installed via an ebuild I wrote on Gentoo also crashed with a similar error (the specific one is https://gist.github.com/fusion809/d6f47fa6ce04aa193b8aa7230ba0496f).

## Technical details
`nix-shell -p nix-info --run "nix-info -m"` returns:
```bash
 - system: `"x86_64-linux"`
 - host os: `Linux 4.16.2-gentoo, Gentoo, noversion`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(fusion809): `"nixpkgs-18.09pre135295.392874b9b14"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/fusion809/channels/nixpkgs`
```
EDIT: Oh and this problem doesn't exist on NixOS 18.03.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38925
