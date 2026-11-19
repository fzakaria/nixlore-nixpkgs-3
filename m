From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/53] snappy: 1.2.2 -> 1.3.1 and add update script
Date: Thu, 19 Nov 2026 16:45:37 +0000
Message-ID: <590520.patch.ca98f219ef98@nixpkgs.nixlore.dev>
In-Reply-To: <590520@nixpkgs.nixlore.dev>
References: <590520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590520/commits/ca98f219ef982a5a38c1b25783dceea6ffd0aba1
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snappy/package.nix         | 14 +++++++-------
 pkgs/by-name/sn/snappy/revert-PUBLIC.patch |  4 ++--
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/sn/snappy/package.nix b/pkgs/by-name/sn/snappy/package.nix
index 0a7c8477a786..5e35caf50753 100644
--- a/pkgs/by-name/sn/snappy/package.nix
+++ b/pkgs/by-name/sn/snappy/package.nix
@@ -6,17 +6,18 @@
   fetchpatch,
   testers,
   static ? stdenv.hostPlatform.isStatic,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "snappy";
-  version = "1.2.2";
+  version = "1.3.1";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "snappy";
     tag = finalAttrs.version;
-    hash = "sha256-bMZD8EI9dvDGupfos4hi/0ShBkrJlI5Np9FxE6FfrNE=";
+    hash = "sha256-QVBzdVdQAHOBD7wwbOncYNbA4unRgTLI2Xac9RjERM4=";
   };
 
   patches = [
@@ -34,8 +35,8 @@ stdenv.mkDerivation (finalAttrs: {
     # For a different revision (in case nixpkgs is behind or something) you can go through the full revision history.
     # Should the patch not be available for the nixpkgs version, ideally wait until the patch becomes available before bumping, or vendor it if necessary.
     (fetchpatch {
-      url = "https://build.opensuse.org/public/source/openSUSE:Factory/snappy/reenable-rtti.patch?rev=e3449869b466869fc6b8a03a1a528fa6";
-      hash = "sha256-JhVhkHh7XPx1Bzf5xnOgWLgwh1oihX3O+emQWzE4Dho=";
+      url = "https://build.opensuse.org/public/source/openSUSE:Factory/snappy/reenable-rtti.patch?rev=26dd9a294fdef957239de93ca330c878";
+      hash = "sha256-ao/pWrDNJdtDCfWBEmeUV3tPWRS8l95X9o+hTaSjiVk=";
     })
   ];
 
@@ -55,9 +56,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postInstall = ''
-    substituteInPlace "$out"/lib/cmake/Snappy/SnappyTargets.cmake \
-      --replace-fail 'INTERFACE_INCLUDE_DIRECTORIES "''${_IMPORT_PREFIX}/include"' 'INTERFACE_INCLUDE_DIRECTORIES "'$dev'"'
-
     mkdir -p $dev/lib/pkgconfig
     cat <<EOF > $dev/lib/pkgconfig/snappy.pc
       Name: snappy
@@ -68,6 +66,8 @@ stdenv.mkDerivation (finalAttrs: {
     EOF
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   #checkTarget = "test";
 
   # requires gbenchmark and gtest but it also installs them out $dev
diff --git a/pkgs/by-name/sn/snappy/revert-PUBLIC.patch b/pkgs/by-name/sn/snappy/revert-PUBLIC.patch
index e08eec0d5684..62b690a37c05 100644
--- a/pkgs/by-name/sn/snappy/revert-PUBLIC.patch
+++ b/pkgs/by-name/sn/snappy/revert-PUBLIC.patch
@@ -1,11 +1,11 @@
 https://github.com/google/snappy/issues/206
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
-@@ -261,7 +261,6 @@ target_sources(snappy
+@@ -319,7 +319,6 @@ target_sources(snappy
      "snappy-stubs-internal.cc"
      "snappy.cc"
      "${PROJECT_BINARY_DIR}/config.h"
 -  PUBLIC
      $<BUILD_INTERFACE:${PROJECT_SOURCE_DIR}/snappy-c.h>
-     $<INSTALL_INTERFACE:include/snappy-c.h>
+     $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/snappy-c.h>
      $<BUILD_INTERFACE:${PROJECT_SOURCE_DIR}/snappy-sinksource.h>
