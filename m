From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/83] tqsl: use wxGTK_3
Date: Thu, 12 Apr 2018 15:56:05 +0000
Message-ID: <38858.patch.d3afb3fc8dd1@nixpkgs.nixlore.dev>
In-Reply-To: <38858@nixpkgs.nixlore.dev>
References: <38858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38858/commits/d3afb3fc8dd17ce3be18a41cc862a1aedd9e86f2
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/tqsl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/tqsl/default.nix b/pkgs/applications/misc/tqsl/default.nix
index 829ed2585627..4b2f409dd9d5 100644
--- a/pkgs/applications/misc/tqsl/default.nix
+++ b/pkgs/applications/misc/tqsl/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, makeWrapper, cmake, expat, openssl, zlib, db, curl, wxGTK }:
+{ stdenv, fetchurl, makeWrapper, cmake, expat, openssl, zlib, db, curl, wxGTK_3 }:
 
 let
   lib_suffix =
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
     zlib
     db
     curl
-    wxGTK
+    wxGTK_3
   ];
 
   patches = [ ./cmake_lib_path.patch ];
