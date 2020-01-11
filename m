From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] blackmagic: python -> python2
Date: Sat, 11 Jan 2020 23:13:13 +0000
Message-ID: <77535.patch.2db19ae1d371@nixpkgs.nixlore.dev>
In-Reply-To: <77535@nixpkgs.nixlore.dev>
References: <77535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77535/commits/2db19ae1d371931a31ec4ce4f9e5581633eab0be
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/blackmagic/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/misc/blackmagic/default.nix b/pkgs/development/tools/misc/blackmagic/default.nix
index ddc15f856b53..c8b568bf22fc 100644
--- a/pkgs/development/tools/misc/blackmagic/default.nix
+++ b/pkgs/development/tools/misc/blackmagic/default.nix
@@ -1,6 +1,6 @@
 { stdenv, lib, fetchFromGitHub
 , gcc-arm-embedded, libftdi1
-, python, pythonPackages
+, python2, python2Packages
 }:
 
 with lib;
@@ -25,8 +25,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libftdi1
-    python
-    pythonPackages.intelhex
+    python2
+    python2Packages.intelhex
   ];
 
   postPatch = ''
