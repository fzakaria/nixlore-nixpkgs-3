From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python38Packages.cython: fix build
Date: Fri, 18 Oct 2019 19:24:33 +0000
Message-ID: <71356.patch.46030997cecc@nixpkgs.nixlore.dev>
In-Reply-To: <71356@nixpkgs.nixlore.dev>
References: <71356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71356/commits/46030997cecc61884b76f8d7c745747fea9d7655
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/Cython/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/Cython/default.nix b/pkgs/development/python-modules/Cython/default.nix
index b88c3c69b5d9..f018e65ddd5c 100644
--- a/pkgs/development/python-modules/Cython/default.nix
+++ b/pkgs/development/python-modules/Cython/default.nix
@@ -1,7 +1,7 @@
 { lib
 , stdenv
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , python
 , glibcLocales
 , pkgconfig
@@ -25,11 +25,13 @@ let
 
 in buildPythonPackage rec {
   pname = "Cython";
-  version = "0.29.13";
+  version = "unstable-2019-10-14"; # includes python3.8 fixes
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "c29d069a4a30f472482343c866f7486731ad638ef9af92bfe5fca9c7323d638e";
+  src = fetchFromGitHub {
+    owner = pname;
+    repo = pname;
+    rev = "70dd7561d431f248e20c2a1365111418ea494cbd";
+    sha256 = "0l7h6z46a4870hwbi4g56f5lh1x78162yy5vzjz4ddzzgm7wap6a";
   };
 
   nativeBuildInputs = [
