From: "Danny Wilson" <danny@prime.vc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/28] Fix Bison tests failing when /bin/sh isn't Bash.
Date: Wed, 27 Aug 2014 14:48:34 +0000
Message-ID: <3816.patch.fbcec7810441@nixpkgs.nixlore.dev>
In-Reply-To: <3816@nixpkgs.nixlore.dev>
References: <3816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3816/commits/fbcec7810441dea83d953f86a4e812e9969f2d20
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/parsing/bison/3.x.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/tools/parsing/bison/3.x.nix b/pkgs/development/tools/parsing/bison/3.x.nix
index 5947f85343c4..1e3b44ccb921 100644
--- a/pkgs/development/tools/parsing/bison/3.x.nix
+++ b/pkgs/development/tools/parsing/bison/3.x.nix
@@ -11,6 +11,13 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ m4 perl ];
   propagatedBuildInputs = [ m4 ];
 
+  # Not every system (looking at you SmartOS) has /bin/sh implemented by Bash
+  preBuild = stdenv.lib.optionalString doCheck ''
+    sed -i -e "s|/bin/sh|$SHELL|g" examples/{test,*/*.test}
+  '';
+
+  doCheck = flex != null;
+
   meta = {
     homepage = "http://www.gnu.org/software/bison/";
     description = "GNU Bison, a Yacc-compatible parser generator";
