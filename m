From: "jensbin" <jensbin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: channel/nixos-16.09 - VirtualBox cannot coerce an integer to a string
Date: Thu, 09 Feb 2017 18:49:29 +0000
Message-ID: <22594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22594
X-GitHub-Login: jensbin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Building VirtualBox is failing with
```
error: cannot coerce an integer to a string, at /nix/store/wgjl8c2gw5naww7870zl3cws7csnwvmi-nixos-16.09.1650.d2cd8a0/nixos/pkgs/applications/virtualization/virtualbox/default.nix:27:13
(use ‘--show-trace’ to show detailed location information)
```

### Steps to reproduce
```
nixpkgs.config.virtualisation.virtualbox.host.enable = true;
virtualbox.enableExtensionPack = true;
```

```
$ sudo nixos-rebuild switch --upgrade
```

## Technical details

* System: NixOS: `16.09.1623.74f24c7 (Flounder)`
* Nix version: `nix-env (Nix) 1.11.6`
* Nixpkgs version: "16.09.1650.d2cd8a0"

## Fix:
Is already in master
```
--- /nix/store/wgjl8c2gw5naww7870zl3cws7csnwvmi-nixos-16.09.1650.d2cd8a0/nixos/pkgs/applications/virtualization/virtualbox/default.nix	1970-01-01 01:00:01.000000000 +0100
+++ ./pkgs/applications/virtualization/virtualbox/default.nix	2017-02-09 19:48:04.914311072 +0100
@@ -24,7 +25,7 @@
 
   # See https://github.com/NixOS/nixpkgs/issues/672 for details
   extensionPack = requireFile rec {
-    name = "Oracle_VM_VirtualBox_Extension_Pack-${version}-${extpackRev}.vbox-extpack";
+    name = "Oracle_VM_VirtualBox_Extension_Pack-${version}-${toString extpackRev}.vbox-extpack";
     sha256 = extpack;
     message = ''
       In order to use the extension pack, you need to comply with the VirtualBox Personal Use
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22594
