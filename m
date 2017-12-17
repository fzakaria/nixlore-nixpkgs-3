From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/17] fixup! pythonPackages.pyparser: init at 1.0
Date: Sun, 17 Dec 2017 14:34:58 +0000
Message-ID: <32760.patch.79c358b1bd10@nixpkgs.nixlore.dev>
In-Reply-To: <32760@nixpkgs.nixlore.dev>
References: <32760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32760/commits/79c358b1bd10649e36da3e0a9f3b11e47191b0fc
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyparser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyparser/default.nix b/pkgs/development/python-modules/pyparser/default.nix
index a6c9ec8d7b22..38d86aeaa1a8 100644
--- a/pkgs/development/python-modules/pyparser/default.nix
+++ b/pkgs/development/python-modules/pyparser/default.nix
@@ -1,4 +1,4 @@
-{ buildPythonPackage, fetchPypi, fetchpatch, python, stdenv, pythonPackages }:
+{ buildPythonPackage, fetchPypi, fetchpatch, python, stdenv, parse }:
 
 let
   # pyparser only builds with parse == 1.6.5
@@ -40,7 +40,7 @@ buildPythonPackage rec {
     sha256 = "1x8jp48kzxav3l1il5xz61hyxbs4q6f24ifmvz554afxmcnnxdyi";
   };
 
-  buildInputs = with pythonPackages; [
+  buildInputs = [
     parse
   ];
 
