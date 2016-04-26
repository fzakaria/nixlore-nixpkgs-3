From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] chromium: Move fetchurl calls to getChannel
Date: Tue, 26 Apr 2016 09:02:06 +0000
Message-ID: <14995.patch.d2713b93566c@nixpkgs.nixlore.dev>
In-Reply-To: <14995@nixpkgs.nixlore.dev>
References: <14995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14995/commits/d2713b93566c894110f2b6719e7804a9ba9857a8
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We always do something like "fetchurl channelProduct", so let's move it
to getChannel directly so we can avoid those fetchurl calls all over the
place.

Also, we can still access subattributes from the fetchurl call if we
need to, so there really is no need to expose the product's attributes
directly.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
(backported from commit 37dbd62a83874cccb766a11e4e28ba88f226614e)
---
 .../networking/browsers/chromium/source/default.nix       | 6 +++---
 pkgs/applications/networking/browsers/chromium/update.nix | 8 ++++----
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/source/default.nix b/pkgs/applications/networking/browsers/chromium/source/default.nix
index 394dd81cc2f2..6e0decbca25d 100644
--- a/pkgs/applications/networking/browsers/chromium/source/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/source/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, fetchpatch, patchutils, python
+{ stdenv, fetchpatch, patchutils, python
 , channel ? "stable"
 }:
 
@@ -19,7 +19,7 @@ let
 in stdenv.mkDerivation {
   name = "chromium-source-${version}";
 
-  src = fetchurl main;
+  src = main;
 
   buildInputs = [ python ]; # cannot patch shebangs otherwise
 
@@ -73,6 +73,6 @@ in stdenv.mkDerivation {
 
   passthru = {
     inherit version channel;
-    plugins = fetchurl binary;
+    plugins = binary;
   };
 }
diff --git a/pkgs/applications/networking/browsers/chromium/update.nix b/pkgs/applications/networking/browsers/chromium/update.nix
index 9a5d6272e4f7..89fb630ad88d 100644
--- a/pkgs/applications/networking/browsers/chromium/update.nix
+++ b/pkgs/applications/networking/browsers/chromium/update.nix
@@ -3,7 +3,7 @@
 let
   inherit (import ../../../../../. {
     inherit system;
-  }) lib writeText stdenv;
+  }) lib fetchurl writeText stdenv;
 
   sources = if builtins.pathExists ./upstream-info.nix
             then import ./upstream-info.nix
@@ -53,12 +53,12 @@ in rec {
   in {
     inherit (chanAttrs) version;
 
-    main = {
+    main = fetchurl {
       url = "${bucketURL}/chromium-${chanAttrs.version}.tar.xz";
       inherit (chanAttrs) sha256;
     };
 
-    binary = let
+    binary = fetchurl (let
       pname = if channel == "dev"
               then "google-chrome-unstable"
               else "google-chrome-${channel}";
@@ -69,7 +69,7 @@ in rec {
       sha256 = if stdenv.is64bit
                then chanAttrs.sha256bin64
                else chanAttrs.sha256bin32;
-    };
+    });
   };
 
   updateHelpers = writeText "update-helpers.sh" ''
