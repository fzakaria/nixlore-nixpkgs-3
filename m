From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mozillavpn: remove unused dependencies
Date: Sat, 19 Dec 2026 11:49:40 +0000
Message-ID: <604618.patch.58bca4593488@nixpkgs.nixlore.dev>
In-Reply-To: <604618@nixpkgs.nixlore.dev>
References: <604618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604618/commits/58bca4593488aef67fba91f8a872356327da136a
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mozillavpn/package.nix | 14 +-------------
 1 file changed, 1 insertion(+), 13 deletions(-)

diff --git a/pkgs/by-name/mo/mozillavpn/package.nix b/pkgs/by-name/mo/mozillavpn/package.nix
index ac047f437ae7..92e465cd1798 100644
--- a/pkgs/by-name/mo/mozillavpn/package.nix
+++ b/pkgs/by-name/mo/mozillavpn/package.nix
@@ -4,13 +4,8 @@
   cmake,
   fetchFromGitHub,
   fetchGoModules,
-  fetchpatch,
   go,
   lib,
-  libcap,
-  libgcrypt,
-  libgpg-error,
-  libsecret,
   nix-update-script,
   pkg-config,
   polkit,
@@ -32,30 +27,23 @@ stdenv.mkDerivation (finalAttrs: {
     fetchSubmodules = true;
     hash = "sha256-METKAZ8c7trfs7XyoQz/mjovIJ/+PLQinxwa/jyg7Jw=";
   };
-  patches = [
-  ];
 
   netfilter = fetchGoModules {
     pname = "${finalAttrs.pname}-netfilter";
     inherit (finalAttrs)
       version
       src
-      patches
       ;
     modRoot = "linux/netfilter";
     hash = "sha256-RDSZdmQ31RW4PjZsula9V/asT36GJRdxlAHV/wX2DS8=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit (finalAttrs) src patches;
+    inherit (finalAttrs) src;
     hash = "sha256-8u6nlVXSyrfRA7/5Q8BJzdWJiDRa9ODHQLPWKPjtiWg=";
   };
 
   buildInputs = [
-    libcap
-    libgcrypt
-    libgpg-error
-    libsecret
     polkit
     qt6.qt5compat
     qt6.qtbase
