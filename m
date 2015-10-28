From: "Henry Till" <henrytill@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] httrack: fix on darwin
Date: Wed, 28 Oct 2015 22:29:07 +0000
Message-ID: <10679.patch.5de1ee5fecd9@nixpkgs.nixlore.dev>
In-Reply-To: <10679@nixpkgs.nixlore.dev>
References: <10679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10679/commits/5de1ee5fecd91e552004f1d10d5e7ea704fc3edc
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/httrack/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/backup/httrack/default.nix b/pkgs/tools/backup/httrack/default.nix
index 573c4b58d60d..5667bb5e7483 100644
--- a/pkgs/tools/backup/httrack/default.nix
+++ b/pkgs/tools/backup/httrack/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, zlib, openssl }:
+{ stdenv, fetchurl, zlib, openssl, libiconv }:
 
 stdenv.mkDerivation rec {
   version = "3.48.21";
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
     sha256 = "10p4gf8y9h7mxkqlbs3hqgvmvbgvcbax8jp1whbw4yidwahn06w7";
   };
 
-  buildInputs = [ zlib openssl ];
+  buildInputs = [ zlib openssl libiconv ];
 
   meta = {
     homepage = "http://www.httrack.com";
