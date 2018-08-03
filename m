From: "Sophia Donataccio" <srdqty@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] mlton: add one-liner from old derivation to fix source files
Date: Fri, 03 Aug 2018 01:59:11 +0000
Message-ID: <44386.patch.fd9a07c7d4dc@nixpkgs.nixlore.dev>
In-Reply-To: <44386@nixpkgs.nixlore.dev>
References: <44386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44386/commits/fd9a07c7d4dc1679805e2699bdea8ade3c0ed1d9
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates from-git-source.nix to use the one-liner to fix up the bash
shebang lines.
---
 pkgs/development/compilers/mlton/from-git-source.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/mlton/from-git-source.nix b/pkgs/development/compilers/mlton/from-git-source.nix
index 6678335b4b9c..3a3538a7ea42 100644
--- a/pkgs/development/compilers/mlton/from-git-source.nix
+++ b/pkgs/development/compilers/mlton/from-git-source.nix
@@ -18,6 +18,8 @@ stdenv.mkDerivation {
   buildInputs = [mltonBootstrap gmp];
 
   preBuild = ''
+    find . -type f | grep -v -e '\.tgz''$' | xargs sed -i "s@/usr/bin/env bash@$(type -p bash)@"
+
     makeFlagsArray=(
       MLTON_VERSION="${version} ${rev}"
       CC="$(type -p cc)"
