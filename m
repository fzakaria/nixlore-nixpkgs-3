From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keybase: fix sources
Date: Sat, 25 Apr 2015 12:14:08 +0000
Message-ID: <7544.patch.b34f7f308d9f@nixpkgs.nixlore.dev>
In-Reply-To: <7544@nixpkgs.nixlore.dev>
References: <7544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7544/commits/b34f7f308d9f257474a27ed528743dc065e4437f
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/keybase-node-client/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/keybase-node-client/default.nix b/pkgs/applications/misc/keybase-node-client/default.nix
index 048b42159b8f..511fc9ec5319 100644
--- a/pkgs/applications/misc/keybase-node-client/default.nix
+++ b/pkgs/applications/misc/keybase-node-client/default.nix
@@ -2,7 +2,7 @@
 
 with stdenv.lib;
 
-let 
+let
   nodePackages = callPackage (import <nixpkgs/pkgs/top-level/node-packages.nix>) {
     neededNatives = [] ++ optional (stdenv.isLinux) utillinux;
     self = nodePackages;
@@ -13,10 +13,10 @@ in nodePackages.buildNodePackage rec {
   name = "keybase-node-client-${version}";
   version = "0.7.7";
 
-  src = [(fetchurl {
+  src = fetchurl {
     url = "https://github.com/keybase/node-client/archive/v${version}.tar.gz";
     sha256 = "1p2plxz4lf5pbrvl5sql00lk459lnxcz7cxc4cdhfzc6h4ql425f";
-  })];
+  };
 
   deps = (filter (v: nixType v == "derivation") (attrValues nodePackages));
   buildInputs = [ makeWrapper gnupg ];
