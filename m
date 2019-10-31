From: "Lars Gregori" <github@larsgregori.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] remove passthru with jdk
Date: Thu, 31 Oct 2019 20:29:34 +0000
Message-ID: <72385.patch.dade0b313fda@nixpkgs.nixlore.dev>
In-Reply-To: <72385@nixpkgs.nixlore.dev>
References: <72385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72385/commits/dade0b313fdae5bff2a9b3127ab58fe388deb50d
X-GitHub-Login: choas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/sapmachine/11.nix      | 4 ----
 pkgs/development/compilers/sapmachine/default.nix | 4 ----
 2 files changed, 8 deletions(-)

diff --git a/pkgs/development/compilers/sapmachine/11.nix b/pkgs/development/compilers/sapmachine/11.nix
index e04c69f7827b..27d196d8f927 100644
--- a/pkgs/development/compilers/sapmachine/11.nix
+++ b/pkgs/development/compilers/sapmachine/11.nix
@@ -33,10 +33,6 @@ in stdenv.mkDerivation rec {
     EOF
   '';
 
-  passthru = {
-    home = jdk;
-  };
-
   meta = with stdenv.lib; {
     homepage = https://sap.github.io/SapMachine/;
     license = licenses.gpl2;
diff --git a/pkgs/development/compilers/sapmachine/default.nix b/pkgs/development/compilers/sapmachine/default.nix
index b4781e1bb7f9..c9aa86530dc0 100644
--- a/pkgs/development/compilers/sapmachine/default.nix
+++ b/pkgs/development/compilers/sapmachine/default.nix
@@ -33,10 +33,6 @@ in stdenv.mkDerivation rec {
     EOF
   '';
 
-  passthru = {
-    home = jdk;
-  };
-
   meta = with stdenv.lib; {
     homepage = https://sap.github.io/SapMachine/;
     license = licenses.gpl2;
