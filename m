From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radiance: init at 2.13.0
Date: Thu, 24 Dec 2026 04:08:56 +0000
Message-ID: <606316.rc5041824714@nixpkgs.nixlore.dev>
In-Reply-To: <606316.rc5037413049@nixpkgs.nixlore.dev>
References: <606316@nixpkgs.nixlore.dev> <606316.rc5037413049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606316#discussion_r5041824714
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radiance/package.nix b/pkgs/by-name/ra/radiance/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +  rocmPackages,
> +  rocmGpuTargets ? rocmPackages.clr.localGpuTargets or rocmPackages.clr.gpuTargets,
> +
> +  ffmpeg,
> +  openssl,
> +}:
> +let
> +  # Remove unsupported targets - maybe this should be an explicit list instead?

I made the following change to think through this (basically copied right out of `clr`), but kind of hate it:
```
diff --git a/pkgs/by-name/ra/radiance/package.nix b/pkgs/by-name/ra/radiance/package.nix
index 110dd1098e97..7b360ee68e6d 100644
--- a/pkgs/by-name/ra/radiance/package.nix
+++ b/pkgs/by-name/ra/radiance/package.nix
@@ -15,8 +15,23 @@
   openssl,
 }:
 let
-  # Remove unsupported targets - maybe this should be an explicit list instead?
-  supportedRocmGpuTargets = lib.subtractLists [ "gfx900" "gfx1010" ] rocmGpuTargets;
+  # Supported targets extracted from upstream README
+  # https://codeberg.org/StillDeadcode/radiance
+  radianceGpuTargets = lib.forEach [
+    "906"
+    "908"
+    "1030"
+    "1036"
+    "1100"
+    "1101"
+    "1102"
+    "1103"
+    "1150"
+    "1151"
+    "1200"
+    "1201"
+  ] (target: "gfx${target}");
+  supportedRocmGpuTargets = lib.intersectLists radianceGpuTargets rocmGpuTargets;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "radiance";
```
I think I am leaning towards the subtraction because a build failure sends a very obvious signal for removal from this derivation, and `radiance` also has a `libgeneric` for arbitrary targets. Thoughts?
