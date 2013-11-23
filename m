From: "Danny Wilson" <danny@prime.vc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] Fix Bison tests failing when /bin/sh isn't Bash.
Date: Sat, 23 Nov 2013 23:29:54 +0000
Message-ID: <1270.patch.cd58a28745c4@nixpkgs.nixlore.dev>
In-Reply-To: <1270@nixpkgs.nixlore.dev>
References: <1270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1270/commits/cd58a28745c41e7f7a8c9596fe936d30525b2cc9
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/parsing/bison/3.x.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/tools/parsing/bison/3.x.nix b/pkgs/development/tools/parsing/bison/3.x.nix
index e80f903db124..1c4f62de890f 100644
--- a/pkgs/development/tools/parsing/bison/3.x.nix
+++ b/pkgs/development/tools/parsing/bison/3.x.nix
@@ -11,6 +11,11 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ m4 perl ] ++ stdenv.lib.optionals doCheck [ flex ];
   propagatedBuildInputs = [ m4 ];
 
+  # Not every system (looking at you SmartOS) has /bin/sh implemented by Bash
+  preBuild = stdenv.lib.optionalString doCheck ''
+    sed -i -e "s|/bin/sh|$SHELL|g" examples/{test,*/*.test}
+  '';
+
   doCheck = flex != null;
 
   meta = {
