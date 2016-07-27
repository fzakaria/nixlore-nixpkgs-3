From: "Ryan Trinkle" <ryan.trinkle@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghcjs: work around haskell/cabal#3494
Date: Wed, 27 Jul 2016 18:36:28 +0000
Message-ID: <17314.patch.bf6fdae0f265@nixpkgs.nixlore.dev>
In-Reply-To: <17314@nixpkgs.nixlore.dev>
References: <17314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17314/commits/bf6fdae0f26546d96d08a51f623f910c2a0efa18
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See also NixOS/nixpkgs#16144
---
 pkgs/development/compilers/ghcjs/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/ghcjs/default.nix b/pkgs/development/compilers/ghcjs/default.nix
index f677cd771229..2c7688190978 100644
--- a/pkgs/development/compilers/ghcjs/default.nix
+++ b/pkgs/development/compilers/ghcjs/default.nix
@@ -97,6 +97,8 @@ in mkDerivation (rec {
       --replace "@CC@"     "${stdenv.cc}/bin/cc"
   '';
   preBuild = ''
+    export HOME="$TMP"
+
     local topDir=$out/lib/ghcjs-${version}
     mkdir -p $topDir
 
