From: "John Ericson" <Ericson2314@Yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] ghcjs: Add CLI docs
Date: Wed, 17 Feb 2016 16:20:04 +0000
Message-ID: <13074.patch.2d9ebd571c49@nixpkgs.nixlore.dev>
In-Reply-To: <13074@nixpkgs.nixlore.dev>
References: <13074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13074/commits/2d9ebd571c490a9ed19ef9a26a8a2cf8c4bae2f3
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghcjs/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/ghcjs/default.nix b/pkgs/development/compilers/ghcjs/default.nix
index 70bc8e0251d7..e87371c804b7 100644
--- a/pkgs/development/compilers/ghcjs/default.nix
+++ b/pkgs/development/compilers/ghcjs/default.nix
@@ -113,7 +113,7 @@ in buildEnv {
     # Install headers
     mkdir ${ghcjsLibDir}/include/
     rsync -r ${ghcFork}/data/include/ ${ghcjsLibDir}/include/
-    rsync -r ${src}/ghcjs/lib/include/* ${ghcjsLibDir}/include/
+    rsync -r ${src}/ghcjs/lib/include/ ${ghcjsLibDir}/include/
 
     # Install unlit
     cp ${ghcLibDir}/unlit ${ghcjsLibDir}/
@@ -124,6 +124,9 @@ in buildEnv {
     # Install shims
     cp -r ${shims} ${ghcjsLibDir}/shims
 
+    # Install documentation
+    cp -r ${src}/ghcjs/doc/ ${ghcjsLibDir}/
+
     # Finalize package DB
     $out/bin/ghcjs-pkg recache
     $out/bin/ghcjs-pkg check
