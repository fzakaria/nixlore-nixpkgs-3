From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/17] TODO check if kernel is build in parallel
Date: Fri, 10 Nov 2017 02:23:07 +0000
Message-ID: <31463.patch.26293f37f587@nixpkgs.nixlore.dev>
In-Reply-To: <31463@nixpkgs.nixlore.dev>
References: <31463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31463/commits/26293f37f58757f8c794f41cee554b4bd69f3209
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/manual-config.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index 242f9bc53839..d249a8a93adf 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -56,6 +56,7 @@ let
 
   commonMakeFlags = [
     "O=$(buildRoot)"
+
   ] ++ stdenv.lib.optionals (stdenv.platform ? kernelMakeFlags)
     stdenv.platform.kernelMakeFlags;
 
@@ -259,6 +260,8 @@ stdenv.mkDerivation ((drvAttrs config stdenv.platform (kernelPatches ++ nativeKe
   makeFlags = commonMakeFlags ++ [
     "ARCH=${stdenv.platform.kernelArch}"
   ];
+  # ++ stdenv.lib.optional enableParallelBuilding "-j{}";
+    # cfg.buildCores # TODO set
 
   karch = stdenv.platform.kernelArch;
 
