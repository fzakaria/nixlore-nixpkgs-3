From: "Hoang Xuan Phu" <phuhimself@phunehehe.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] casperjs: update to phantomjs2
Date: Sat, 30 Apr 2016 10:27:00 +0000
Message-ID: <15099.patch.bb7e3c675376@nixpkgs.nixlore.dev>
In-Reply-To: <15099@nixpkgs.nixlore.dev>
References: <15099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15099/commits/bb7e3c67537668e1b83006f8236545231ed0c6f0
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/casperjs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/casperjs/default.nix b/pkgs/development/tools/casperjs/default.nix
index 021bbac8b7ce..387a367b3279 100644
--- a/pkgs/development/tools/casperjs/default.nix
+++ b/pkgs/development/tools/casperjs/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, phantomjs, python, nodePackages }:
+{ stdenv, fetchFromGitHub, phantomjs2, python, nodePackages }:
 
 let version = "1.1.1";
 
@@ -13,11 +13,11 @@ in stdenv.mkDerivation rec {
     sha256 = "187prrm728xpn0nx9kxfxa4fwd7w25z78nsxfk6a6kl7c5656jpz";
   };
 
-  buildInputs = [ phantomjs python nodePackages.eslint ];
+  buildInputs = [ phantomjs2 python nodePackages.eslint ];
 
   patchPhase = ''
     substituteInPlace bin/casperjs --replace "/usr/bin/env python" "${python}/bin/python" \
-                                   --replace "'phantomjs'" "'${phantomjs}/bin/phantomjs'"
+                                   --replace "'phantomjs'" "'${phantomjs2}/bin/phantomjs'"
   '';
 
   dontBuild = true;
