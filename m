From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/29] Remove mcrl
Date: Fri, 04 Nov 2016 02:11:37 +0000
Message-ID: <20142.patch.df76eac6c6b0@nixpkgs.nixlore.dev>
In-Reply-To: <20142@nixpkgs.nixlore.dev>
References: <20142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20142/commits/df76eac6c6b03d87a2ed5e5652fd3b08997634cf
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not build because source no longer exists
---
 pkgs/tools/misc/mcrl/default.nix | 14 --------------
 pkgs/top-level/all-packages.nix  |  2 --
 2 files changed, 16 deletions(-)
 delete mode 100644 pkgs/tools/misc/mcrl/default.nix

diff --git a/pkgs/tools/misc/mcrl/default.nix b/pkgs/tools/misc/mcrl/default.nix
deleted file mode 100644
index bf5043e8b63a..000000000000
--- a/pkgs/tools/misc/mcrl/default.nix
+++ /dev/null
@@ -1,14 +0,0 @@
-{stdenv, fetchurl, coreutils}:
-
-stdenv.mkDerivation {
-  name = "mcrl-2.18.4";
-  src = fetchurl {
-    url = http://homepages.cwi.nl/~mcrl/mcrl-2.18.4.tar.gz ;
-    sha256 = "0gld7x3cv3y0vwjr1snz24xzr818sj1l2dfn8qhirfyhc7dnnqfw";
-  };
-
-  RMPROG = "${coreutils}/bin/rm -f";
-}
-
-
-
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 13a794628fa1..693341380fba 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -884,8 +884,6 @@ in
 
   mathics = pythonPackages.mathics;
 
-  mcrl = callPackage ../tools/misc/mcrl { };
-
   meson = callPackage ../development/tools/build-managers/meson { };
 
   mp3fs = callPackage ../tools/filesystems/mp3fs { };
