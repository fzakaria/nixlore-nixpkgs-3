From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] docs: get version from doc-support build
Date: Thu, 04 Jul 2019 13:17:24 +0000
Message-ID: <64301.patch.d11f5a9d15c2@nixpkgs.nixlore.dev>
In-Reply-To: <64301@nixpkgs.nixlore.dev>
References: <64301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64301/commits/d11f5a9d15c2d1eb735750392d69d515ae51df6c
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/Makefile                | 7 +++----
 doc/default.nix             | 2 +-
 doc/doc-support/default.nix | 2 ++
 3 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/doc/Makefile b/doc/Makefile
index 4cd493d5565c..06a70519488e 100644
--- a/doc/Makefile
+++ b/doc/Makefile
@@ -74,11 +74,10 @@ highlightjs:
 manual-full.xml: ${MD_TARGETS} .version functions/library/locations.xml functions/library/generated *.xml **/*.xml **/**/*.xml
 	xmllint --nonet --xinclude --noxincludenode manual.xml --output manual-full.xml
 
-.version:
-	nix-instantiate --eval \
-		-E '(import ../lib).version' > .version
+.version: doc-support/result
+	ln -rfs ./doc-support/result/version .version
 
-doc-support/result:
+doc-support/result: doc-support/default.nix
 	(cd doc-support; nix-build)
 
 functions/library/locations.xml: doc-support/result
diff --git a/doc/default.nix b/doc/default.nix
index 7b44376034ca..5cd91e0f1121 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -29,7 +29,7 @@ in pkgs.stdenv.mkDerivation {
   ];
 
   postPatch = ''
-    echo ${lib.version} > .version
+    ln -s ${doc-support} ./doc-support/result
   '';
 
   installPhase = ''
diff --git a/doc/doc-support/default.nix b/doc/doc-support/default.nix
index 93f6287d4b09..94b3ea464d9f 100644
--- a/doc/doc-support/default.nix
+++ b/doc/doc-support/default.nix
@@ -2,6 +2,7 @@
 let
   locationsXml = import ./lib-function-locations.nix { inherit pkgs nixpkgs; };
   functionDocs = import ./lib-function-docs.nix { inherit locationsXml pkgs; };
+  version = pkgs.lib.version;
 in pkgs.runCommand "doc-support" {}
 ''
   mkdir result
@@ -9,6 +10,7 @@ in pkgs.runCommand "doc-support" {}
     cd result
     ln -s ${locationsXml} ./function-locations.xml
     ln -s ${functionDocs} ./function-docs
+    echo -n "${version}" > ./version
   )
   mv result $out
 ''
