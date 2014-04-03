From: "Danny Wilson" <danny@prime.vc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/31] Fix Bison tests failing when /bin/sh isn't Bash.
Date: Thu, 03 Apr 2014 17:17:04 +0000
Message-ID: <2117.patch.dd4decc1ddaf@nixpkgs.nixlore.dev>
In-Reply-To: <2117@nixpkgs.nixlore.dev>
References: <2117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2117/commits/dd4decc1ddafd1a2b07d979e1e2eebc3835fcbb7
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/parsing/bison/3.x.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/tools/parsing/bison/3.x.nix b/pkgs/development/tools/parsing/bison/3.x.nix
index 284223905f64..1b20796db51c 100644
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
