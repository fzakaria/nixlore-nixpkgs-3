From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radiance: init at 2.13.0
Date: Wed, 30 Dec 2026 19:32:51 +0000
Message-ID: <606316.r6565367938@nixpkgs.nixlore.dev>
In-Reply-To: <606316@nixpkgs.nixlore.dev>
References: <606316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606316#pullrequestreview-6565367938
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Adding a review just for status tracking purposes.

Suggest applying @Wulfsta's diff to have (what *I* think is) the correct behavior for calculating the list of GPU targets to build and mark derivation as broken if that list is empty.

```diff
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
