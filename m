From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/62] libcommuni: 2016-08-17 -> 3.5.0
Date: Tue, 29 Aug 2017 15:13:05 +0000
Message-ID: <28690.patch.5ad107de5d06@nixpkgs.nixlore.dev>
In-Reply-To: <28690@nixpkgs.nixlore.dev>
References: <28690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28690/commits/5ad107de5d062d4ac8a3aa897a9773e5889b372e
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libcommuni/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/libcommuni/default.nix b/pkgs/development/libraries/libcommuni/default.nix
index 2dc9c6577a40..6192266bd4aa 100644
--- a/pkgs/development/libraries/libcommuni/default.nix
+++ b/pkgs/development/libraries/libcommuni/default.nix
@@ -1,15 +1,16 @@
-{ stdenv, fetchFromGitHub, qtbase, qtdeclarative, qmake, which
+{ stdenv, fetchFromGitHub
+, qtbase, qtdeclarative, qmake, which
 }:
 
 stdenv.mkDerivation rec {
   name = "libcommuni-${version}";
-  version = "2016-08-17";
+  version = "3.5.0";
 
   src = fetchFromGitHub {
     owner = "communi";
     repo = "libcommuni";
-    rev = "dedba6faf57c31c8c70fd563ba12d75a9caee8a3";
-    sha256 = "0wvs53z34vfs5xlln4a6sbd4981svag89xm0f4k20mb1i052b20i";
+    rev = "v${version}";
+    sha256 = "15crqc7a4kwrfbxs121rpdysw0694hh7dr290gg7pm61akvnrqcm";
   };
 
   buildInputs = [ qtbase qtdeclarative ];
@@ -26,7 +27,7 @@ stdenv.mkDerivation rec {
   doCheck = true;
 
   # Hack to avoid TMPDIR in RPATHs.
-  preFixup = ''rm -rf "$(pwd)" '';
+  preFixup = "rm -rf lib";
 
   meta = with stdenv.lib; {
     description = "A cross-platform IRC framework written with Qt";
