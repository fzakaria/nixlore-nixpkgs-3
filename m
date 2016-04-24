From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS installer tests: Add a test using Gummiboot
Date: Sun, 24 Apr 2016 22:52:54 +0000
Message-ID: <14957.c214058249@nixpkgs.nixlore.dev>
In-Reply-To: <14957@nixpkgs.nixlore.dev>
References: <14957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14957#issuecomment-214058249
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess it doesn't hit the #14902 issue because it doesn't change the gummiboot configuration when it executes nixos-rebuild switch.

No, it does not hit that because that requires `nix.package` to be set by the user. If I add this:
```
diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index c9aa9f9..515405a 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -35,6 +35,7 @@ let
         ''}

         hardware.enableAllFirmware = lib.mkForce false;
+        nix.package = pkgs.nixStable;

         ${replaceChars ["\n"] ["\n  "] extraConfig}
       }
@@ -211,6 +212,7 @@ let
                 pkgs.gummiboot
                 pkgs.perlPackages.XMLLibXML
                 pkgs.perlPackages.ListCompare
+                pkgs.nixStable
               ]
               ++ optional (bootLoader == "grub" && grubVersion == 1) pkgs.grub
               ++ optionals (bootLoader == "grub" && grubVersion == 2) [ pkgs.grub2 pkgs.grub2_efi ];
```
...then I do get the error in #14902:
```
machine# copying NixOS/Nixpkgs sources...
machine# 
machine# *** Copying ‘/nix/store/yzcyinv0zh62w9cw50gxzjfsdjv2qjvj-nixos-16.09pre-git’ from ‘/tmp/root/nix/store/yzcyinv0zh62w9cw50gxzjfsdjv2qjvj-nixos-16.09pre-git’
machine# 
machine# created 1 symlinks in user environment
machine# finalising the installation...
machine# Created /boot/EFI.
machine# Created /boot/EFI/gummiboot.
machine# Created /boot/EFI/Boot.
machine# Created /boot/loader.
machine# Created /boot/loader/entries.
machine# Copied /nix/store/23ymqlw874az7fm5qb1y0hf84hcjh4n3-gummiboot-48/lib/gummiboot/gummibootx64.efi to /boot/EFI/gummiboot/gummibootx64.efi.
machine# Copied /nix/store/23ymqlw874az7fm5qb1y0hf84hcjh4n3-gummiboot-48/lib/gummiboot/gummibootx64.efi to /boot/EFI/Boot/BOOTX64.EFI.
machine# Traceback (most recent call last):
machine#   File "/nix/store/mwlr2f6s9zwfi3gfq40aljnp3yv67bds-gummiboot-builder.py", line 112, in <module>
machine#     gens = get_generations("system")
machine#   File "/nix/store/mwlr2f6s9zwfi3gfq40aljnp3yv67bds-gummiboot-builder.py", line 67, in get_generations
machine#     "--option", "build-users-group", ""
machine#   File "/nix/store/8gv8s398yqbwfk01x29x1b5hhfq29s8k-python-2.7.11/lib/python2.7/subprocess.py", line 566, in check_output
machine#     process = Popen(stdout=PIPE, *popenargs, **kwargs)
machine#   File "/nix/store/8gv8s398yqbwfk01x29x1b5hhfq29s8k-python-2.7.11/lib/python2.7/subprocess.py", line 710, in __init__
machine#     errread, errwrite)
machine#   File "/nix/store/8gv8s398yqbwfk01x29x1b5hhfq29s8k-python-2.7.11/lib/python2.7/subprocess.py", line 1335, in _execute_child
machine#     raise child_exception
machine# OSError: [Errno 2] No such file or directory
machine: exit status 1
machine: output: 
error: command `nixos-install < /dev/null >&2' did not succeed (exit code 1)
command `nixos-install < /dev/null >&2' did not succeed (exit code 1)
cleaning up
```
