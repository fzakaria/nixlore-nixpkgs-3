From: =?utf-8?q?Niklas_Th=C3=B6rne?= <notrupertthorne@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] bashdb: 4.4-0.94 -> 4.4-1.0.0
Date: Sun, 04 Nov 2018 15:49:33 +0000
Message-ID: <49754.patch.b41999f8899c@nixpkgs.nixlore.dev>
In-Reply-To: <49754@nixpkgs.nixlore.dev>
References: <49754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49754/commits/b41999f8899ca6afa42a4719e0b27a49b29762cf
X-GitHub-Login: nthorne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using Python 3 rather than Python 3.6
---
 pkgs/development/tools/misc/bashdb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/bashdb/default.nix b/pkgs/development/tools/misc/bashdb/default.nix
index 6627e07a4d77..fa6ba73af508 100644
--- a/pkgs/development/tools/misc/bashdb/default.nix
+++ b/pkgs/development/tools/misc/bashdb/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, python36Packages }:
+{ stdenv, fetchurl, python3Packages }:
 
 stdenv.mkDerivation rec {
   name = "bashdb-${version}";
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
     sha256 = "0p7i7bpzs6q1i7swnkr89kxqgzr146xw8d2acmqwqbslzm9dqlml";
   };
 
-  propagatedBuildInputs = [ python36Packages.pygments ];
+  ropagatedBuildInputs = [ python3Packages.pygments ];
 
   meta = {
     description = "Bash script debugger";
