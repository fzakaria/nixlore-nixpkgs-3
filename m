From: "Eelco Dolstra" <eelco.dolstra@logicblox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] pstack: Remove
Date: Mon, 02 Mar 2015 08:17:05 +0000
Message-ID: <6626.patch.d940c7b4a881@nixpkgs.nixlore.dev>
In-Reply-To: <6626@nixpkgs.nixlore.dev>
References: <6626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6626/commits/d940c7b4a881f5f48e5a58eaf375ee4a7562479d
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't work anymore. And anyway, this probably shouldn't have been
a package in the first place (it's just some gdb options).

(cherry picked from commit 4a63787b78cd0cf20d343e4bbc31a3057d7876c8)
---
 pkgs/development/tools/misc/gdb/pstack.nix | 11 -----------
 pkgs/top-level/all-packages.nix            |  2 --
 2 files changed, 13 deletions(-)
 delete mode 100644 pkgs/development/tools/misc/gdb/pstack.nix

diff --git a/pkgs/development/tools/misc/gdb/pstack.nix b/pkgs/development/tools/misc/gdb/pstack.nix
deleted file mode 100644
index 12cdc6542609..000000000000
--- a/pkgs/development/tools/misc/gdb/pstack.nix
+++ /dev/null
@@ -1,11 +0,0 @@
-{ stdenv, gdb }:
-stdenv.mkDerivation {
-  name = "pstack-20120823";
-  buildCommand = ''
-    mkdir -p $out/bin
-    cat > $out/bin/pstack <<EOF
-    ${gdb}/bin/gdb -ex "set pagination 0" -ex "thread apply all bt" --batch -p \$1
-    EOF
-    chmod a+x $out/bin/pstack
-  '';
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d0f30964d277..b60491cedd2a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4657,8 +4657,6 @@ let
 
   premake = premake4;
 
-  pstack = callPackage ../development/tools/misc/gdb/pstack.nix { };
-
   racerRust = callPackage ../development/tools/rust/racer { rust = rustcMaster; };
 
   radare = callPackage ../development/tools/analysis/radare {
