From: "Christian Gram Kalhauge" <christian@kalhauge.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Change if to optionalString
Date: Thu, 21 Jul 2016 10:02:36 +0000
Message-ID: <17145.patch.9bca29d4efe6@nixpkgs.nixlore.dev>
In-Reply-To: <17145@nixpkgs.nixlore.dev>
References: <17145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17145/commits/9bca29d4efe614e12578b8dbf1d60df94b517ab6
X-GitHub-Login: kalhauge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/generic-builder.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index faca3f2dff17..48467acbca66 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -193,10 +193,8 @@ stdenv.mkDerivation ({
       fi
       if [ -d "$p/lib" ]; then
         configureFlags+=" --extra-lib-dirs=$p/lib"${
-          if stdenv.isDarwin then
+          stdenv.lib.optionalString stdenv.isDarwin
             "; export DYLD_LIBRARY_PATH=$DYLD_LIBRARY_PATH:$p/lib;"
-          else
-            ""
         }
       fi
     done
