From: "Rob Vermaas" <rob.vermaas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] Use callPackage for nodePackages, to allow easier overriding of node-packages set.
Date: Mon, 02 Mar 2015 08:18:08 +0000
Message-ID: <6626.patch.65a89fcce7ec@nixpkgs.nixlore.dev>
In-Reply-To: <6626@nixpkgs.nixlore.dev>
References: <6626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6626/commits/65a89fcce7ec021838dac824fce9908b6dcd794a
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c662278a68f4..3402770b9783 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1607,7 +1607,7 @@ let
   nodejs = callPackage ../development/web/nodejs { };
   nodejs-unstable = callPackage ../development/web/nodejs { unstableVersion = true; };
 
-  nodePackages = recurseIntoAttrs (import ./node-packages.nix {
+  nodePackages = recurseIntoAttrs (callPackage ./node-packages.nix {
     inherit pkgs stdenv nodejs fetchurl fetchgit;
     neededNatives = [python] ++ lib.optional (lib.elem system lib.platforms.linux) utillinux;
     self = pkgs.nodePackages;
