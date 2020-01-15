From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syslinux: 2015-11-09 -> 2019-02-07
Date: Wed, 15 Jan 2020 03:07:19 +0000
Message-ID: <77703.c574474735@nixpkgs.nixlore.dev>
In-Reply-To: <77703@nixpkgs.nixlore.dev>
References: <77703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77703#issuecomment-574474735
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for the PR!

I don't know if you had seen #55500, which had to be reverted? I haven't followed through and re-updated, so that's a great help.

Though, noted there:

> ```
>  # This is syslinux-6.04-pre3^1; syslinux-6.04-pre3 fails to run.
>  # Same issue here https://www.syslinux.org/archives/2019-February/026330.html
> ```

I had to go with b40487005223a78c3bb4c300ef6c436b3f6ec1f7, as the next commit didn't boot once built.

```diff
diff --git a/pkgs/os-specific/linux/syslinux/default.nix b/pkgs/os-specific/linux/syslinux/default.nix
index 0e0f4c945b6..e36a9274b65 100644
--- a/pkgs/os-specific/linux/syslinux/default.nix
+++ b/pkgs/os-specific/linux/syslinux/default.nix
@@ -3,10 +3,12 @@
 stdenv.mkDerivation {
   name = "syslinux-2019-02-06";
 
+  # This is syslinux-6.04-pre3^1; syslinux-6.04-pre3 fails to run.
+  # Same issue here https://www.syslinux.org/archives/2019-February/026330.html
   src = fetchFromRepoOrCz {
     repo = "syslinux";
-    rev = "05ac953c23f90b2328d393f7eecde96e41aed067";
-    sha256 = "07a9jfm5957daziq28vdnb21gnlfsvc85aqyf3fz8hxbpx1krl1l";
+    rev = "b40487005223a78c3bb4c300ef6c436b3f6ec1f7";
+    sha256 = "1qrxl1114sr2i2791z9rf8v53g200aq30f08808d7i8qnmgvxl2w";
   };
 
   patches = let
```

This can be tested using:

```
nix-build nixos/tests/boot.nix -A biosCdrom
```

Which ends hanging at:

```
machine # Booting from DVD/CD...
machine #
machine # ISOLINUX 6.04  ETCD Copyright (C) 1994-2015 H. Peter Anvin et al
machine #
machine # Failed to load ldlinux.c32
machine # Boot failed: press a key to retry...
```
