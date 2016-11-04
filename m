From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/29] Remove cowsay
Date: Fri, 04 Nov 2016 02:11:47 +0000
Message-ID: <20142.patch.e6b054faabf9@nixpkgs.nixlore.dev>
In-Reply-To: <20142@nixpkgs.nixlore.dev>
References: <20142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20142/commits/e6b054faabf9fc9fe7c5e829ba6c6c16f99bbea7
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sources no longer exist
---
 pkgs/tools/misc/cowsay/default.nix | 23 -----------------------
 pkgs/top-level/all-packages.nix    |  2 --
 2 files changed, 25 deletions(-)
 delete mode 100644 pkgs/tools/misc/cowsay/default.nix

diff --git a/pkgs/tools/misc/cowsay/default.nix b/pkgs/tools/misc/cowsay/default.nix
deleted file mode 100644
index a9bdf1b2b92f..000000000000
--- a/pkgs/tools/misc/cowsay/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ stdenv, fetchurl, perl }:
-
-stdenv.mkDerivation {
-  name = "cowsay-3.03";
-
-  src = fetchurl {
-    url = http://www.nog.net/~tony/warez/cowsay-3.03.tar.gz;
-    sha256 = "1s3c0g5vmsadicc4lrlkmkm8znm4y6wnxd8kyv9xgm676hban1il";
-  };
-
-  buildInputs = [ perl ];
-
-  installPhase = ''
-    bash ./install.sh $out
-  '';
-
-  meta = {
-    description = "A program which generates ASCII pictures of a cow with a message";
-    homepage = http://www.nog.net/~tony/warez/cowsay.shtml;
-    platforms = stdenv.lib.platforms.all;
-    maintainers = [ stdenv.lib.maintainers.rob ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 405c2e7a1554..affa35f137ec 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1132,8 +1132,6 @@ in
 
   colormake = callPackage ../development/tools/build-managers/colormake { };
 
-  cowsay = callPackage ../tools/misc/cowsay { };
-
   cpuminer = callPackage ../tools/misc/cpuminer { };
 
   cpuminer-multi = callPackage ../tools/misc/cpuminer-multi { };
