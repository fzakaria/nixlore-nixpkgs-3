From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tcl, tk, tclvfs: use GitHub project mirrors for homepage
Date: Tue, 29 Dec 2026 04:37:54 +0000
Message-ID: <608802.patch.84d090812222@nixpkgs.nixlore.dev>
In-Reply-To: <608802@nixpkgs.nixlore.dev>
References: <608802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608802/commits/84d0908122227f4eca8b783a759f88865a90d55e
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (DeepSeek V4.1 Flash)
---
 pkgs/development/interpreters/tcl/generic.nix              | 2 +-
 pkgs/development/libraries/tk/generic.nix                  | 2 +-
 pkgs/development/tcl-modules/by-name/tc/tclvfs/package.nix | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/tcl/generic.nix b/pkgs/development/interpreters/tcl/generic.nix
index 9e6736a169d1..fa739e6c8246 100644
--- a/pkgs/development/interpreters/tcl/generic.nix
+++ b/pkgs/development/interpreters/tcl/generic.nix
@@ -192,7 +192,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Tcl scripting language";
-    homepage = "https://www.tcl-lang.org/";
+    homepage = "https://github.com/tcltk/tcl";
     license = lib.licenses.tcltk;
     platforms = lib.platforms.all;
     mainProgram = "tclsh";
diff --git a/pkgs/development/libraries/tk/generic.nix b/pkgs/development/libraries/tk/generic.nix
index 1074bd526067..18e5d57485fd 100644
--- a/pkgs/development/libraries/tk/generic.nix
+++ b/pkgs/development/libraries/tk/generic.nix
@@ -103,7 +103,7 @@ tcl.mkTclDerivation {
 
   meta = {
     description = "Widget toolkit that provides a library of basic elements for building a GUI in many different programming languages";
-    homepage = "https://www.tcl-lang.org/";
+    homepage = "https://github.com/tcltk/tk";
     license = lib.licenses.tcltk;
     platforms = lib.platforms.all;
     mainProgram = "wish";
diff --git a/pkgs/development/tcl-modules/by-name/tc/tclvfs/package.nix b/pkgs/development/tcl-modules/by-name/tc/tclvfs/package.nix
index cad767f9e3a9..3f55782e8330 100644
--- a/pkgs/development/tcl-modules/by-name/tc/tclvfs/package.nix
+++ b/pkgs/development/tcl-modules/by-name/tc/tclvfs/package.nix
@@ -15,7 +15,7 @@ mkTclDerivation {
 
   meta = {
     description = "Tcl extension that exposes Tcl's Virtual File System (VFS) subsystem to the script level";
-    homepage = "https://www.tcl-lang.org/";
+    homepage = "https://github.com/tcl-mirror/tclvfs";
     license = lib.licenses.tcltk;
     longDescription = ''
       The TclVfs project aims to provide an extension to the Tcl language which
