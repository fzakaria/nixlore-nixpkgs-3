From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cannot boot linux_latest_hardened on lvm-on-luks anymore
Date: Sun, 10 May 2020 18:00:19 +0000
Message-ID: <87260.c626365551@nixpkgs.nixlore.dev>
In-Reply-To: <87260@nixpkgs.nixlore.dev>
References: <87260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87260#issuecomment-626365551
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, this is my fault!

Yeah, my guess is that we need to re-enable AIO. I did notice some additional harmless-seeming warnings at boot that seemed AIO-related when writing #84522 (which switched to a patchset that disables AIO by default), but I guess it didn't affect any of my systems because they use ZFS.

I was hoping AIO was only required by marginal things (like Oracle...), but LVM is pretty important. Given that nginx also uses AIO per https://github.com/NixOS/nixpkgs/pull/84522#issuecomment-616307897, it might be worth explicitly turning it on in the default shared Kconfig (as I did for System V IPC in the original PR). I'm not sure if the AIO code is known to be particularly crufty by Linux standards or if it's just a general attack surface reduction thing; a few of the linux-hardened defaults are a bit better-suited to the Android environment than a desktop Linux distro. [kconfig-hardened-check](https://github.com/a13xp0p0v/kconfig-hardened-check) credits `CONFIG_AIO=n` to the original linux-hardened author's Android-based [GrapheneOS](https://grapheneos.org/) which makes me suspect this might be the case here.

@cyplo Here's a nixpkgs diff to re-enable AIO:

```diff
diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 0a58ed87e6c..06fd21bb87b 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -615,6 +615,8 @@ let
 
       SYSVIPC            = yes;  # System-V IPC
 
+      AIO                = yes;  # POSIX asynchronous I/O
+
       UNIX               = yes;  # Unix domain sockets.
 
       MD                 = yes;     # Device mapper (RAID, LVM, etc.)
```

It'd definitely be good to know if this fixes things for you. `nixos-rebuild -I nixpkgs=/path/to/patched/nixpkgs` should be enough to test this. If you don't want to use a custom nixpkgs then you can do a fiddly `linuxPackagesFor (linux_latest_hardened.override { ... })` thing like the definition of [`hardenedLinuxPackagesFor`](https://github.com/NixOS/nixpkgs/blob/99847a4e9dc466ca51954dcf881aac8dd5f4df77/pkgs/top-level/all-packages.nix#L17065-L17075) in `all-packages.nix`.
