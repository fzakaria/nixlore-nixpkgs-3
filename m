From: "Matej Cotman" <cotman.matej@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixui: do not use pkgs.path
Date: Fri, 23 Jan 2015 16:30:21 +0000
Message-ID: <5921.patch.4212dcabd923@nixpkgs.nixlore.dev>
In-Reply-To: <5921@nixpkgs.nixlore.dev>
References: <5921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5921/commits/4212dcabd92330db522964c1ca9723838e77da9d
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nixui/node-default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/package-management/nixui/node-default.nix b/pkgs/tools/package-management/nixui/node-default.nix
index 12a6768a0525..38a4cd4cfcc5 100644
--- a/pkgs/tools/package-management/nixui/node-default.nix
+++ b/pkgs/tools/package-management/nixui/node-default.nix
@@ -2,7 +2,7 @@
 , pkgs ? import <nixpkgs> {}
 }:
 let
-  nodePackages = import "${pkgs.path}/pkgs/top-level/node-packages.nix" {
+  nodePackages = import ../../../top-level/node-packages.nix {
     inherit pkgs;
     inherit (pkgs) stdenv nodejs fetchurl fetchgit;
     neededNatives = [ pkgs.python ] ++ pkgs.lib.optional pkgs.stdenv.isLinux pkgs.utillinux;
@@ -10,15 +10,15 @@ let
     generated = ./node.nix;
   };
 in rec {
-  tarball = pkgs.runCommand "nixui-0.1.0.tgz" { buildInputs = [ pkgs.nodejs ]; } ''
+  tarball = pkgs.runCommand "nixui.tgz" { buildInputs = [ pkgs.nodejs ]; } ''
     mv `HOME=$PWD npm pack ${nixui}` $out
   '';
   build = nodePackages.buildNodePackage {
-    name = "nixui-0.1.0";
+    name = "nixui";
     src = [ tarball ];
     buildInputs = nodePackages.nativeDeps."nixui" or [];
-    deps = [ nodePackages.by-spec."underscore"."^1.6.0" nodePackages.by-spec."nedb"."~1.0.0" ];
+    deps = [ nodePackages.underscore nodePackages.nedb ];
     peerDependencies = [];
     passthru.names = [ "nixui" ];
   };
-}
\ No newline at end of file
+}
