From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] minizincide: minor touchups per reviewer suggestion
Date: Sat, 01 Dec 2018 19:50:27 +0000
Message-ID: <51339.patch.5adde64416b6@nixpkgs.nixlore.dev>
In-Reply-To: <51339@nixpkgs.nixlore.dev>
References: <51339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51339/commits/5adde64416b6f4fce41e1152efe9902a28ace26b
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(sourceRoot needed a "source/" prefix, FWIW)
---
 pkgs/development/tools/minizinc/ide.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/minizinc/ide.nix b/pkgs/development/tools/minizinc/ide.nix
index 9e4edc236df9..ab2af43979a6 100644
--- a/pkgs/development/tools/minizinc/ide.nix
+++ b/pkgs/development/tools/minizinc/ide.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation {
     sha256 = "1hanq7c6li59awlwghgvpd8w93a7zb6iw7p4062nphnbd1dmg92f";
   };
 
-  postUnpack = ''export sourceRoot="$sourceRoot/MiniZincIDE"'';
+  sourceRoot = "source/MiniZincIDE";
 
   enableParallelBuilding = true;
 
@@ -25,7 +25,7 @@ stdenv.mkDerivation {
 
   meta = with stdenv.lib; {
     homepage = https://www.minizinc.org/;
-    description = "IDE for MiniZinc, a medium-level constraint modelling language.";
+    description = "IDE for MiniZinc, a medium-level constraint modelling language";
 
     longDescription = ''
       MiniZinc is a medium-level constraint modelling
