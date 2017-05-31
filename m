From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] nixos: add pkgs_multiarch argument
Date: Wed, 31 May 2017 20:23:58 +0000
Message-ID: <26287.patch.57e0c3a048a2@nixpkgs.nixlore.dev>
In-Reply-To: <26287@nixpkgs.nixlore.dev>
References: <26287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26287/commits/57e0c3a048a278af22df0c54c91575dbd5355880
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a zip of package sets for all supported architectures on the system.
---
 nixos/modules/misc/nixpkgs.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
index 1793c1447d60..0fdef831981c 100644
--- a/nixos/modules/misc/nixpkgs.nix
+++ b/nixos/modules/misc/nixpkgs.nix
@@ -42,6 +42,10 @@ let
     merge = lib.mergeOneOption;
   };
 
+  prefixArch = pkgs:
+    let system = pkgs.stdenv.system;
+    in mapAttrsRecursiveCond (x: !(isDerivation x)) (path: pkg: { ${system} = pkg; }) pkgs;
+
   _pkgs = import ../../.. config.nixpkgs;
 
 in
@@ -102,6 +106,7 @@ in
     _module.args = {
       pkgs = _pkgs;
       pkgs_i686 = _pkgs.pkgsi686Linux;
+      pkgs_multiarch = recursiveUpdate (prefixArch _pkgs) (prefixArch _pkgs.pkgsi686Linux);
     };
   };
 }
