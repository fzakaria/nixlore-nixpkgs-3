From: "jammerful" <jammerful@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] makeself: 2.2.0 -> 2.3.1
Date: Mon, 23 Oct 2017 23:06:19 +0000
Message-ID: <30744.patch.25ea55046d8b@nixpkgs.nixlore.dev>
In-Reply-To: <30744@nixpkgs.nixlore.dev>
References: <30744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30744/commits/25ea55046d8b823779b1cd6628654876913fc706
X-GitHub-Login: jammerful
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/makeself/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/misc/makeself/default.nix b/pkgs/applications/misc/makeself/default.nix
index 361ced02b7ed..8a752bbaf86e 100644
--- a/pkgs/applications/misc/makeself/default.nix
+++ b/pkgs/applications/misc/makeself/default.nix
@@ -1,12 +1,14 @@
-{ stdenv, fetchgit }:
+{ stdenv, fetchFromGitHub }:
 
 stdenv.mkDerivation rec {
-  name = "makeself-2.2.0";
+  version = "2.3.1";
+  name = "makeself-${version}";
 
-  src = fetchgit {
-    url = "https://github.com/megastep/makeself.git";
-    rev = "b836b9281ae99abe1865608b065551da56c80719";
-    sha256 = "f7c97f0f8ad8128f2f1b54383319f2cc44cbb05b60ced222784debdf326f23ad";
+  src = fetchFromGitHub {
+    owner = "megastep";
+    repo = "makeself";
+    rev = "release-${version}";
+    sha256 = "01r7vb9vyb99s3g5cw0c04s1ahcingynk3ki17wknlk2asjrbc4p";
   };
 
   patchPhase = ''
