From: "Sven Slootweg" <jamsoftgamedev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] capstone: Fix pkgconfig file generation
Date: Sat, 14 Jan 2017 23:08:36 +0000
Message-ID: <21897.patch.d9bb892e770f@nixpkgs.nixlore.dev>
In-Reply-To: <21897@nixpkgs.nixlore.dev>
References: <21897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21897/commits/d9bb892e770f5baefd3f96b29a40592fb4c230ea
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/capstone/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/capstone/default.nix b/pkgs/development/libraries/capstone/default.nix
index 97a975232602..9c953e411a4e 100644
--- a/pkgs/development/libraries/capstone/default.nix
+++ b/pkgs/development/libraries/capstone/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, bash }:
+{ stdenv, fetchurl, bash, pkgconfig }:
 
 stdenv.mkDerivation rec {
   name    = "capstone-${version}";
@@ -12,6 +12,10 @@ stdenv.mkDerivation rec {
   configurePhase = '' patchShebangs make.sh '';
   buildPhase = '' ./make.sh '';
   installPhase = '' env PREFIX=$out ./make.sh install '';
+  
+  buildInputs = [
+    pkgconfig
+  ];
 
   enableParallelBuilding = true;
 
