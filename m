From: "Xavier Zwirtz" <me@xavierzwirtz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hg-evolve: enable doCheck fixed hg-evolve checkPhase by passing mercurial as a buildInput removed doCheck = false
Date: Fri, 28 Feb 2020 20:32:57 +0000
Message-ID: <81320.patch.e69cb99d847a@nixpkgs.nixlore.dev>
In-Reply-To: <81320@nixpkgs.nixlore.dev>
References: <81320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81320/commits/e69cb99d847a39fae14112bddeaa975e7f3f433f
X-GitHub-Login: xavierzwirtz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hg-evolve/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/hg-evolve/default.nix b/pkgs/development/python-modules/hg-evolve/default.nix
index b2857eb24579..ab907742540a 100644
--- a/pkgs/development/python-modules/hg-evolve/default.nix
+++ b/pkgs/development/python-modules/hg-evolve/default.nix
@@ -2,6 +2,7 @@
 , buildPythonPackage
 , fetchPypi
 , isPy3k
+, mercurial
 }:
 
 buildPythonPackage rec {
@@ -13,7 +14,9 @@ buildPythonPackage rec {
     sha256 = "08bjrgxv8zrrz5xxydzkjl4a8cw3g62nmzfnvdzxxcrf1c96qw76";
   };
 
-  doCheck = false;
+  buildInputs = [
+    mercurial
+  ];
 
   meta = with stdenv.lib; {
     description = "Enables the “changeset evolution” feature of Mercurial core";
