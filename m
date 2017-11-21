From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] [wip] kernel: attempt to rerun unpackPhase if sthg fishy (e.g. buildRoot unset)
Date: Tue, 21 Nov 2017 08:04:20 +0000
Message-ID: <31463.c345946941@nixpkgs.nixlore.dev>
In-Reply-To: <31463@nixpkgs.nixlore.dev>
References: <31463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31463#issuecomment-345946941
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot this branch was a PR and started pushing some random stuff but I tried just the initial patch with nix-build it won't work. So I can't remove the preUnpack phase, at least not without doing some extra debugging
```
/nix/store/izkijl7w7qkjdfr09qk43v1n3bnbdnvm-stdenv/setup: line 1047: cd: /homeless-shelter: No such file or directory
builder for ‘/nix/store/1c96x4kxk266c7xgv0haqwa78n7rz04y-linux-config-4.9.60-mptcp_v0.93.drv’ failed with exit code 1
error: build of ‘/nix/store/1c96x4kxk266c7xgv0haqwa78n7rz04y-linux-config-4.9.60-mptcp_v0.93.drv’ failed
```
The patch
```
diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index 28ad5aeca35..bbc5b2dcf46 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -87,8 +87,8 @@ let
       inherit src;
 
       preUnpack = ''
-        mkdir build
-        export buildRoot="$(pwd)/build"
+        # mkdir build
+        # export buildRoot="$(pwd)/build"
       '';
 
       patches = map (p: p.patch) kernelPatches;
@@ -102,6 +102,13 @@ let
       '';
 
       configurePhase = ''
+        # if [ -z "$buildRoot" ]; then
+
+          # assume we are in the $sourceRoot folder
+          echo "buildRoot is not set"
+          mkdir build
+          export buildRoot="$PWD/build"
+        # fi
         runHook preConfigure
         ln -sv ${configfile} $buildRoot/.config
         make $makeFlags "''${makeFlagsArray[@]}" oldconfig

```
