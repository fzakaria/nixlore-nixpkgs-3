From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rssguard: use fetchgit; wrapGAppsHook
Date: Mon, 05 Jun 2017 17:37:43 +0000
Message-ID: <26408.patch.85aa14fa373c@nixpkgs.nixlore.dev>
In-Reply-To: <26408@nixpkgs.nixlore.dev>
References: <26408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26408/commits/85aa14fa373c5986d0aa08d66461c8c38458b16d
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../feedreaders/rssguard/default.nix          | 21 +++++++------------
 pkgs/top-level/all-packages.nix               |  1 -
 2 files changed, 7 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/networking/feedreaders/rssguard/default.nix b/pkgs/applications/networking/feedreaders/rssguard/default.nix
index 0c17485b27b3..a9e3c1d74e26 100644
--- a/pkgs/applications/networking/feedreaders/rssguard/default.nix
+++ b/pkgs/applications/networking/feedreaders/rssguard/default.nix
@@ -1,26 +1,19 @@
-{ stdenv, fetchFromGitHub, qmakeHook, qtwebengine, qttools }:
+{ stdenv, fetchgit, qmakeHook, qtwebengine, qttools, wrapGAppsHook }:
 
 stdenv.mkDerivation rec {
   name = "rssguard-${version}";
   version = "3.4.0";
 
-  src = fetchFromGitHub {
-    owner = "martinrotter";
-    repo = "rssguard";
-    # fetchFromGitHub doesn't support rev being a tag when fetchSubmodules=true,
-    # so need to use the hash commit. See:
-    # https://github.com/NixOS/nixpkgs/issues/26302
-    #rev = "${version}";
-    rev = "cb15ba92c9bc1b80e2b81d7976438e562ee1ef90";
+  src = fetchgit {
+    url = https://github.com/martinrotter/rssguard;
+    rev = "refs/tags/${version}";
     sha256 = "1cdpfjj2lm1q2qh0w0mh505blcmi4n78458d3z3c1zn9ls9b9zsp";
     fetchSubmodules = true;
   };
 
-  buildInputs =  [ qmakeHook qtwebengine qttools ];
-
-  preConfigure = ''
-    qmakeFlags="$qmakeFlags CONFIG+=release"
-  '';
+  buildInputs =  [ qtwebengine qttools ];
+  nativeBuildInputs = [ qmakeHook wrapGAppsHook ];
+  qmakeFlags = [ "CONFIG+=release" ];
 
   meta = with stdenv.lib; {
     description = "Simple RSS/Atom feed reader with online synchronization";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c148252df667..2ace6bb8ace3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15163,7 +15163,6 @@ with pkgs;
   polybar = callPackage ../applications/misc/polybar { };
 
   rssguard = libsForQt5.callPackage ../applications/networking/feedreaders/rssguard { };
-  #rssguard = libsForQt5.callPackage ../applications/networking/newsreaders/rssguard { };
 
   scudcloud = callPackage ../applications/networking/instant-messengers/scudcloud { };
 
