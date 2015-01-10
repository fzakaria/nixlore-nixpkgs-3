From: "koral" <koral@mailoo.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Added mkvtoolnix-cli = mkvtoolnix without GUI dependencies.
Date: Sat, 10 Jan 2015 13:54:39 +0000
Message-ID: <5689.patch.29d7fa652523@nixpkgs.nixlore.dev>
In-Reply-To: <5689@nixpkgs.nixlore.dev>
References: <5689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5689/commits/29d7fa652523369cd4b999532a625fc878f127f2
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mkvtoolnix/default.nix | 7 +++++--
 pkgs/top-level/all-packages.nix                | 5 +++++
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/mkvtoolnix/default.nix b/pkgs/applications/video/mkvtoolnix/default.nix
index 83e9589f165b..df0cb1b81106 100644
--- a/pkgs/applications/video/mkvtoolnix/default.nix
+++ b/pkgs/applications/video/mkvtoolnix/default.nix
@@ -6,6 +6,7 @@
 , boost
 , xdg_utils
 , expat
+, withGUI ? true
 , wxGTK
 , zlib
 , ruby
@@ -14,6 +15,8 @@
 , curl
 }:
 
+assert withGUI -> wxGTK != null;
+
 stdenv.mkDerivation rec {
   version = "7.5.0";
   name = "mkvtoolnix-${version}";
@@ -25,8 +28,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libmatroska flac libvorbis file boost xdg_utils
-    expat wxGTK zlib ruby gettext pkgconfig curl
-  ];
+    expat zlib ruby gettext pkgconfig curl
+    ] ++ stdenv.lib.optional withGUI wxGTK;
 
   configureFlags = "--with-boost-libdir=${boost.lib}/lib";
   buildPhase = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a2e87913768a..120d04ce4904 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6441,6 +6441,11 @@ let
 
   mkvtoolnix = callPackage ../applications/video/mkvtoolnix { };
 
+  mkvtoolnix-cli = mkvtoolnix.override {
+    withGUI = false;
+    wxGTK = null;
+  };
+
   mlt-qt4 = callPackage ../development/libraries/mlt {
     qt = qt4;
   };
