From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `boot.initrd.network.ssh.enable` breaks initrd build
Date: Tue, 16 Aug 2016 00:07:59 +0000
Message-ID: <17767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17767
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Support for running dropbear in init-stage-1 is broken. The initrd cannot be generated when this option is enabled.
### Steps to reproduce
1. add `boot.initrd.network.ssh.enable = true;` to configuration.nix
2. set `boot.initrd.network.ssh.hostRSAKey` as well, to avoid the failed assertion
3. `nixos-rebuild build`
### Potential Fix

The problem has something to do with dropbear pulling in libnss, libc when it's not supposed to. I think dropbear should be rebuilt using static linking anyway, so my proposed fix is:

```
diff --git a/nixos/modules/system/boot/initrd-ssh.nix b/nixos/modules/system/boot/initrd-ssh.nix
index d0a4ce5..0c59560 100644
--- a/nixos/modules/system/boot/initrd-ssh.nix
+++ b/nixos/modules/system/boot/initrd-ssh.nix
@@ -91,8 +91,7 @@ in
     } ];

     boot.initrd.extraUtilsCommands = ''
-      copy_bin_and_libs ${pkgs.dropbear}/bin/dropbear
-      cp -pv ${pkgs.glibc.out}/lib/libnss_files.so.* $out/lib
+      copy_bin_and_libs ${pkgs.dropbear.override { enableStatic=true; }}/bin/dropbear
     '';

     boot.initrd.extraUtilsCommandsTest = ''
```

Dropbear fails to build statically though, so I abandoned the endeavor at this point, since I'm not even sure I know what the real problem is. Removing that `cp -pv` line does fix the build, at least.
## Technical details
- System: "16.03pre75806.77f8f35"
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09.git.ee23909 (Flounder)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17767
