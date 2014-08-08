From: "Joel Taylor" <me@joelt.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/23] gem build updates
Date: Fri, 08 Aug 2014 03:25:58 +0000
Message-ID: <3491.patch.f3cabf2f559d@nixpkgs.nixlore.dev>
In-Reply-To: <3491@nixpkgs.nixlore.dev>
References: <3491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3491/commits/f3cabf2f559d95f399fe107c0dc75a2ad856aa45
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/gem.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/gem.nix b/pkgs/development/interpreters/ruby/gem.nix
index bb0bc2e48630..e226d5cf9e02 100644
--- a/pkgs/development/interpreters/ruby/gem.nix
+++ b/pkgs/development/interpreters/ruby/gem.nix
@@ -29,14 +29,21 @@ in ruby.stdenv.mkDerivation (attrs // {
     };
 
   unpackPhase = ''
-    gem unpack $src --target=gem-build
-    cd gem-build/*
+    if test -d $src; then
+      cd $src
+    else
+      gem unpack $src --target=gem-build
+      cd gem-build/*
+    fi
   '';
 
   buildPhase = ''
     runHook preBuild
-    ${git}/bin/git init
-    ${git}/bin/git add .
+    test -d .git || {
+      chmod 755 .
+      ${git}/bin/git init
+      ${git}/bin/git add .
+    }
     if gem build *.gemspec; then
       export src=*.gem
     else
