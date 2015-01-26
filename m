From: "Ambroz Bizjak" <ambrop7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libelf: Fix cross-compile by adding glibc as a native build input.
Date: Mon, 26 Jan 2015 18:05:59 +0000
Message-ID: <5991.patch.3eaf94dfc3d4@nixpkgs.nixlore.dev>
In-Reply-To: <5991@nixpkgs.nixlore.dev>
References: <5991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5991/commits/3eaf94dfc3d46b50ed65dc1b75f6e659a31e762a
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libelf/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libelf/default.nix b/pkgs/development/libraries/libelf/default.nix
index 407b367d6b7f..17b74d2d76cd 100644
--- a/pkgs/development/libraries/libelf/default.nix
+++ b/pkgs/development/libraries/libelf/default.nix
@@ -1,4 +1,4 @@
-{ fetchurl, stdenv, gettext }:
+{ fetchurl, stdenv, gettext, glibc }:
 
 stdenv.mkDerivation (rec {
   name = "libelf-0.8.13";
@@ -9,6 +9,9 @@ stdenv.mkDerivation (rec {
   };
 
   doCheck = true;
+  
+  # For cross-compiling, native glibc is needed for the "gencat" program.
+  nativeBuildInputs = [ glibc ];
 
   meta = {
     description = "ELF object file access library";
