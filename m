From: =?utf-8?q?Niklas_Th=C3=B6rne?= <notrupertthorne@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] bashdb: 4.4-0.94 -> 4.4-1.0.0
Date: Sun, 04 Nov 2018 15:49:32 +0000
Message-ID: <49754.patch.b1e25aed54d9@nixpkgs.nixlore.dev>
In-Reply-To: <49754@nixpkgs.nixlore.dev>
References: <49754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49754/commits/b1e25aed54d93c47b7fa4cbe8a071c9baa62f42a
X-GitHub-Login: nthorne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added pygments dependency.
---
 pkgs/development/tools/misc/bashdb/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/bashdb/default.nix b/pkgs/development/tools/misc/bashdb/default.nix
index 9d251408d890..6627e07a4d77 100644
--- a/pkgs/development/tools/misc/bashdb/default.nix
+++ b/pkgs/development/tools/misc/bashdb/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl }:
+{ stdenv, fetchurl, python36Packages }:
 
 stdenv.mkDerivation rec {
   name = "bashdb-${version}";
@@ -10,6 +10,8 @@ stdenv.mkDerivation rec {
     sha256 = "0p7i7bpzs6q1i7swnkr89kxqgzr146xw8d2acmqwqbslzm9dqlml";
   };
 
+  propagatedBuildInputs = [ python36Packages.pygments ];
+
   meta = {
     description = "Bash script debugger";
     homepage = http://bashdb.sourceforge.net/;
