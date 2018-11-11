From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] notepadqq: 1.2.0 -> 1.4.8
Date: Sun, 11 Nov 2018 22:43:01 +0000
Message-ID: <50250.patch.a459d6a87987@nixpkgs.nixlore.dev>
In-Reply-To: <50250@nixpkgs.nixlore.dev>
References: <50250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50250/commits/a459d6a879879c3c4ecb326245d7db5af3e55894
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

meta.homepage is now https://notepadqq.com/
---
 pkgs/applications/editors/notepadqq/default.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/editors/notepadqq/default.nix b/pkgs/applications/editors/notepadqq/default.nix
index 6d1bba8c4d5d..ab79c3e780b2 100644
--- a/pkgs/applications/editors/notepadqq/default.nix
+++ b/pkgs/applications/editors/notepadqq/default.nix
@@ -1,13 +1,14 @@
-{ stdenv, fetchgit, pkgconfig, which, qtbase, qtsvg, qttools, qtwebkit}:
+{ stdenv, fetchFromGitHub, pkgconfig, which, qtbase, qtsvg, qttools, qtwebkit}:
 
 let
-  version = "1.2.0";
+  version = "1.4.8";
 in stdenv.mkDerivation {
   name = "notepadqq-${version}";
-  src = fetchgit {
-    url = "https://github.com/notepadqq/notepadqq.git";
-    rev = "ab074d30e02d49e0fe6957c1523e7fed239aff7d";
-    sha256 = "0j8vqsdw314qpk5lrgccm9n7gbyr14ac3s65sl1qn87pxhrz1hpg";
+  src = fetchFromGitHub {
+    owner = "notepadqq";
+    repo = "notepadqq";
+    rev = "v${version}";
+    sha256 = "0lbv4s7ng31dkznzbkmp2cvkqglmfj6lv4mbg3r410fif2nrva7k";
     fetchSubmodules = true;
   };
 
@@ -23,8 +24,10 @@ in stdenv.mkDerivation {
     export LRELEASE="lrelease"
   '';
 
+  enableParallelBuilding = true;
+
   meta = {
-    homepage = http://notepadqq.altervista.org/;
+    homepage = https://notepadqq.com/;
     description = "Notepad++-like editor for the Linux desktop";
     license = stdenv.lib.licenses.gpl3;
     platforms = stdenv.lib.platforms.linux;
