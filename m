From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] camlistore: remove reference to go
Date: Sun, 30 Apr 2017 12:35:54 +0000
Message-ID: <25346.patch.0cbaf26534d5@nixpkgs.nixlore.dev>
In-Reply-To: <25346@nixpkgs.nixlore.dev>
References: <25346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25346/commits/0cbaf26534d5e873743b6dd2691b2ffc614d98c4
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/camlistore/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/camlistore/default.nix b/pkgs/applications/misc/camlistore/default.nix
index 23bd89b4f057..274e934c8fd4 100644
--- a/pkgs/applications/misc/camlistore/default.nix
+++ b/pkgs/applications/misc/camlistore/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, go, fetchgit, git }:
+{ stdenv, lib, go, fetchgit, git, removeReferencesTo }:
 
 stdenv.mkDerivation rec {
   version = "0.9";
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
     leaveDotGit = true;
   };
 
-  buildInputs = [ go git ];
+  buildInputs = [ go git removeReferencesTo ];
 
   buildPhase = ''
     go run make.go
@@ -23,6 +23,10 @@ stdenv.mkDerivation rec {
     cp bin/* $out/bin
   '';
 
+  postFixup = ''
+    remove-references-to -t ${go} $out/bin/*
+  '';
+
   meta = with stdenv.lib; {
     description = "A way of storing, syncing, sharing, modelling and backing up content";
     homepage = https://camlistore.org;
