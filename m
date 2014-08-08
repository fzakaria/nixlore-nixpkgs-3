From: "Joel Taylor" <me@joelt.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/23] reorder gem phases
Date: Fri, 08 Aug 2014 03:26:01 +0000
Message-ID: <3491.patch.d3d5d884a1a7@nixpkgs.nixlore.dev>
In-Reply-To: <3491@nixpkgs.nixlore.dev>
References: <3491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3491/commits/d3d5d884a1a7011f9b560ceb1fdb46dd6f8e3efc
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/gem.nix | 19 +++++--------------
 1 file changed, 5 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/gem.nix b/pkgs/development/interpreters/ruby/gem.nix
index e226d5cf9e02..b3b18e7bbe0b 100644
--- a/pkgs/development/interpreters/ruby/gem.nix
+++ b/pkgs/development/interpreters/ruby/gem.nix
@@ -3,7 +3,7 @@
 { name
 , namePrefix ? "ruby${ruby.majorVersion}" + "-"
 , buildInputs ? []
-, doCheck ? false
+, doCheck ? false # TODO: fix this
 , dontBuild ? true
 , meta ? {}
 , gemPath ? []
@@ -37,19 +37,10 @@ in ruby.stdenv.mkDerivation (attrs // {
     fi
   '';
 
-  buildPhase = ''
-    runHook preBuild
-    test -d .git || {
-      chmod 755 .
-      ${git}/bin/git init
-      ${git}/bin/git add .
-    }
-    if gem build *.gemspec; then
-      export src=*.gem
-    else
-      echo >&2 "gemspec missing, not rebuilding gem"
-    fi
-    runHook postBuild
+  checkPhase = ''
+    runHook preCheck
+    ${attrs.checkPhase or "${rake}/bin/rake spec"}
+    runHook postCheck
   '';
 
   installPhase = ''
