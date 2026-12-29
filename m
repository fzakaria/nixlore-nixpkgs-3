From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/23] libgsf: 1.14.60 -> 1.14.61
Date: Tue, 29 Dec 2026 22:18:27 +0000
Message-ID: <609170.patch.db0a0b6e50d3@nixpkgs.nixlore.dev>
In-Reply-To: <609170@nixpkgs.nixlore.dev>
References: <609170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609170/commits/db0a0b6e50d38294ad40b0417f5d85d65c0a79e0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/libgsf/-/compare/LIBGSF_1_14_60...LIBGSF_1_14_61

(cherry picked from commit b7c796c78d130b8f2f94d6620e200292b9f7c6a5)
---
 pkgs/by-name/li/libgsf/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libgsf/package.nix b/pkgs/by-name/li/libgsf/package.nix
index b7c21dfb3c60..06b4cd01e172 100644
--- a/pkgs/by-name/li/libgsf/package.nix
+++ b/pkgs/by-name/li/libgsf/package.nix
@@ -20,7 +20,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libgsf";
-  version = "1.14.60";
+  version = "1.14.61";
 
   outputs = [
     "out"
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "GNOME";
     repo = "libgsf";
     tag = "LIBGSF_${lib.replaceString "." "_" finalAttrs.version}";
-    hash = "sha256-URMXRIcsRn7Hi+ZhCqY+thBdLG6k4wPynuJR325Q0+Q=";
+    hash = "sha256-0Xkbe8GFIKm743t1Gh/zTs16ce+dD6ShLZtBFGVuWCM=";
   };
 
   postPatch = ''
@@ -40,6 +40,11 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace configure.ac \
       --replace "AC_PATH_PROG(PKG_CONFIG, pkg-config, no)" \
                 "PKG_PROG_PKG_CONFIG"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # https://gitlab.gnome.org/GNOME/libgsf/-/work_items/58
+    substituteInPlace tests/Makefile.am \
+      --replace-fail "test-regress-iconv" ""
   '';
 
   strictDeps = true;
