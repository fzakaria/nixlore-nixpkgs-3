From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lmdb: build static and dynamic libs separately
Date: Tue, 11 Feb 2020 09:08:15 +0000
Message-ID: <79810.patch.5314c69939b4@nixpkgs.nixlore.dev>
In-Reply-To: <79810@nixpkgs.nixlore.dev>
References: <79810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79810/commits/5314c69939b42cac59193aedef6b9b9da21c0dec
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and halve closure as a result (the dynamic case is interesting there).
---
 pkgs/development/libraries/lmdb/default.nix | 7 ++++++-
 pkgs/top-level/static.nix                   | 2 ++
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/lmdb/default.nix b/pkgs/development/libraries/lmdb/default.nix
index 25bac68faf6a..7515cedf5635 100644
--- a/pkgs/development/libraries/lmdb/default.nix
+++ b/pkgs/development/libraries/lmdb/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub }:
+{ stdenv, fetchFromGitHub, static ? false }:
 
 stdenv.mkDerivation rec {
   pname = "lmdb";
@@ -16,6 +16,11 @@ stdenv.mkDerivation rec {
   patches = [ ./hardcoded-compiler.patch ];
   patchFlags = [ "-p3" ];
 
+  # Only build one library version, either static or dynamic.
+  postPatch = ''
+    sed '/^ILIBS\t/s/liblmdb${if static then "\\$(SOEXT)" else "\.a"}//' -i Makefile
+  '';
+
   outputs = [ "bin" "out" "dev" ];
 
   makeFlags = [
diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
index 0de1db7d99b3..90db0a308f79 100644
--- a/pkgs/top-level/static.nix
+++ b/pkgs/top-level/static.nix
@@ -268,4 +268,6 @@ in {
   python27 = super.python27.override { static = true; };
 
   libev = super.libev.override { static = true; };
+
+  lmdb = super.lmdb.override { static = true; };
 }
