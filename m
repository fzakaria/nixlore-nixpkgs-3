From: "womfoo" <womfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pdfmod crashes on nixos-unstable
Date: Thu, 07 Jul 2016 15:11:29 +0000
Message-ID: <16777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16777
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps to reproduce
```
$ nix-env -i pdfmod
installing ‘pdfmod-0.9.1’

$ pdfmod 

Unhandled Exception:
System.DllNotFoundException: libglib-2.0.so.0
  at (wrapper managed-to-native) GLib.Marshaller:g_malloc (uintptr)
  at GLib.Marshaller.StringToPtrGStrdup (System.String str) [0x00000] in <filename unknown>:0 
  at Gdk.Global.set_ProgramClass (System.String value) [0x00000] in <filename unknown>:0 
  at PdfMod.PdfMod.Main (System.String[] args) [0x00000] in <filename unknown>:0 
[ERROR] FATAL UNHANDLED EXCEPTION: System.DllNotFoundException: libglib-2.0.so.0
  at (wrapper managed-to-native) GLib.Marshaller:g_malloc (uintptr)
  at GLib.Marshaller.StringToPtrGStrdup (System.String str) [0x00000] in <filename unknown>:0 
  at Gdk.Global.set_ProgramClass (System.String value) [0x00000] in <filename unknown>:0 
  at PdfMod.PdfMod.Main (System.String[] args) [0x00000] in <filename unknown>:0 
```
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
  16.09pre85931.125ffff (Flounder)
- Nix version: (run `nix-env --version`)
  nix-env (Nix) 1.11.2
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  "16.09pre85931.125ffff"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16777
