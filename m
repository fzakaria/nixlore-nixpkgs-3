From: "John Ericson" <Ericson2314@Yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] ghcjs: @luigy fixed my bugs
Date: Wed, 17 Feb 2016 16:20:06 +0000
Message-ID: <13074.patch.974050659535@nixpkgs.nixlore.dev>
In-Reply-To: <13074@nixpkgs.nixlore.dev>
References: <13074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13074/commits/9740506595353ae95f06a1a735ca49fa98661443
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghcjs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/ghcjs/default.nix b/pkgs/development/compilers/ghcjs/default.nix
index 65a21c6cfd1c..ebd567039c95 100644
--- a/pkgs/development/compilers/ghcjs/default.nix
+++ b/pkgs/development/compilers/ghcjs/default.nix
@@ -100,8 +100,8 @@ in buildEnv {
     # Install dummy RTS
     cp ${ghcPackageCfgDir}/builtin_rts.conf ${ghcjsPackageCfgDir}/
     sed -E -i ${ghcjsPackageCfgDir}/builtin_rts.conf \
-      -e "s_^(library-dirs:).*_\1 ${ghcjsPackageCfgDir}/include_" \
-      -e "s_^(library-dirs:).*_\1 ${ghcjsPackageCfgDir}/lib_"
+      -e "s_^(include-dirs:).*_\1 ${ghcjsLibDir}/include_" \
+      -e "s_^(library-dirs:).*_\1 ${ghcLibDir}/rts_"
 
     # Install dummy configuration
     cp ${ghcLibDir}/settings ${ghcjsLibDir}/
@@ -132,7 +132,7 @@ in buildEnv {
     $out/bin/ghcjs-pkg check
 
     # symlink node
-    echo ${nodejs}/bin/node > 2${ghcjsLibDir}/node
+    echo ${nodejs}/bin/node > ${ghcjsLibDir}/node
 
     touch ${ghcjsLibDir}/ghcjs_boot.completed
   '';
