From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tewisay: wrap with COWPATH
Date: Fri, 05 Jan 2018 22:27:54 +0000
Message-ID: <33488.patch.201620296c3f@nixpkgs.nixlore.dev>
In-Reply-To: <33488@nixpkgs.nixlore.dev>
References: <33488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33488/commits/201620296c3f3d797c2dd7ec0e2c3db02e3d97d5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tewisay/default.nix | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/misc/tewisay/default.nix b/pkgs/tools/misc/tewisay/default.nix
index 628f2074350c..2d713ae3821c 100644
--- a/pkgs/tools/misc/tewisay/default.nix
+++ b/pkgs/tools/misc/tewisay/default.nix
@@ -1,20 +1,31 @@
-{ stdenv, buildGoPackage, fetchgit, fetchhg, fetchbzr, fetchsvn }:
+{ stdenv, buildGoPackage, fetchFromGitHub, makeWrapper }:
 
 buildGoPackage rec {
   name = "tewisay-unstable-${version}";
   version = "2017-04-14";
-  rev = "e3fc38737cedb79d93b8cee07207c6c86db4e488";
 
   goPackagePath = "github.com/lucy/tewisay";
 
-  src = fetchgit {
-    inherit rev;
-    url = "https://github.com/lucy/tewisay.git";
+  src = fetchFromGitHub {
+    owner = "lucy";
+    repo = "tewisay";
+    rev = "e3fc38737cedb79d93b8cee07207c6c86db4e488";
     sha256 = "1na3xi4z90v8qydcvd3454ia9jg7qhinciy6kvgyz61q837cw5dk";
   };
 
+  nativeBuildInputs = [ makeWrapper ];
+
   goDeps = ./deps.nix;
 
+  postInstall = ''
+    install -D -t $bin/share/tewisay/cows go/src/${goPackagePath}/cows/*.cow
+  '';
+
+  preFixup = ''
+    wrapProgram $bin/bin/tewisay \
+      --prefix COWPATH : $bin/share/tewisay/cows
+  '';
+
   meta = {
     homepage = https://github.com/lucy/tewisay;
     description = "Cowsay replacement with unicode and partial ansi escape support";
