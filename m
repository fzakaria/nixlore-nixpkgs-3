From: "Joel Taylor" <me@joelt.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/71] reorder gem phases
Date: Sun, 26 Oct 2014 20:11:03 +0000
Message-ID: <4677.patch.9c8c4c8655bd@nixpkgs.nixlore.dev>
In-Reply-To: <4677@nixpkgs.nixlore.dev>
References: <4677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4677/commits/9c8c4c8655bd005b56643ae58dcd86eab1f9e424
X-GitHub-Login: cstrahan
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
