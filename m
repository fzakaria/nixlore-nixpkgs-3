From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pinta (unstable channel): System.DllNotFoundException: libgtk-x11-2.0.so.0
Date: Thu, 28 Apr 2016 13:55:44 +0000
Message-ID: <15052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15052
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I try to start pinta I get the following error:
```
Unhandled Exception:
System.DllNotFoundException: libgtk-x11-2.0.so.0
  at (wrapper managed-to-native) Gtk.Application:gtk_init (int&,intptr&)
  at Gtk.Application.Init () [0x00000] in <filename unknown>:0 
  at Pinta.MainClass.Main (System.String[] args) [0x00000] in <filename unknown>:0 
[ERROR] FATAL UNHANDLED EXCEPTION: System.DllNotFoundException: libgtk-x11-2.0.so.0
  at (wrapper managed-to-native) Gtk.Application:gtk_init (int&,intptr&)
  at Gtk.Application.Init () [0x00000] in <filename unknown>:0 
  at Pinta.MainClass.Main (System.String[] args) [0x00000] in <filename unknown>:0 
```
### Steps to reproduce
```
nix-env -iA nixos.pinta
pinta
```
## Technical details
- System: Flounder
- Nix version: nix-env (Nix) 1.11.2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15052
