From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: android-studio requires KVM?
Date: Fri, 08 Jun 2018 15:17:45 +0000
Message-ID: <41703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41703
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When I install android-studio, and then try to run a simple [hello world app](https://github.com/chiuki/android-hello-world), I get the error 

```
KVM is required to run this AVD.
Unknown Error
```

in a pop-up window.

I tried adding KVM to where I thought it would reach the target, i.e.

```
--- a/pkgs/applications/editors/android-studio/common.nix
+++ b/pkgs/applications/editors/android-studio/common.nix
@@ -15,6 +15,7 @@
 , gzip
 , fontconfig
 , freetype
+, kvm
 , libpulseaudio
 , libX11
 , libXext
@@ -61,6 +62,7 @@ let
           gnused
 
           # For Android emulator
+          kvm
           file
           glxinfo
           pciutils
```

but this had no discernible effect.


### Steps to reproduce
1. add `android-studio` to systemPackages
1. `sudo nixos-rebuild switch`
1. `android-studio`
1. Go through setup wizard. Install everything.
1. Try to run an app


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.43, NixOS, 18.09pre140958.696c6bed4e8 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.2`
 - channels(root): `"nixos"`
 - channels(qolen): `"nixos-18.09pre140682.5da85431fb1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41703
