From: "Isaac Shapira" <fresheyeball@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] sauce-connect: 4.5.1 -> 4.5.4
Date: Wed, 03 Jul 2019 18:49:25 +0000
Message-ID: <64261.patch.c7afa50aa62c@nixpkgs.nixlore.dev>
In-Reply-To: <64261@nixpkgs.nixlore.dev>
References: <64261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64261/commits/c7afa50aa62c62d1f29e8eb94ea75e461031d76d
X-GitHub-Login: Fresheyeball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/sauce-connect/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/sauce-connect/default.nix b/pkgs/development/tools/sauce-connect/default.nix
index 50e2bd8dad84..19cc14cd09b6 100644
--- a/pkgs/development/tools/sauce-connect/default.nix
+++ b/pkgs/development/tools/sauce-connect/default.nix
@@ -4,18 +4,18 @@ with lib;
 
 stdenv.mkDerivation rec {
   name = "sauce-connect-${version}";
-  version = "4.5.1";
+  version = "4.5.4";
 
   src = fetchurl (
     if stdenv.hostPlatform.system == "x86_64-linux" then {
       url = "https://saucelabs.com/downloads/sc-${version}-linux.tar.gz";
-      sha256 = "0lpfvlax7k8r65bh01i3kzrlmx0vnm9vhhir8k1gp2f4rv6z4lyx";
+      sha256 = "1w8fw47q4bzpk5jfagmc0cbp69jdd6jcv2xl1gx91cbp7xd8mcbf";
     } else if stdenv.hostPlatform.system == "i686-linux" then {
       url = "https://saucelabs.com/downloads/sc-${version}-linux32.tar.gz";
-      sha256 = "1h9n1mzmrmlrbd0921b0sgg7m8z0w71pdb5sif6h1b9f97cp353x";
+      sha256 = "1q8yy1cqz10y3bqfr86pwi47p6x62im0czzx269zcnnnh6danj3z";
     } else {
       url = "https://saucelabs.com/downloads/sc-${version}-osx.zip";
-      sha256 = "0rkyd402f1n92ad3w1460j1a4m46b29nandv4z6wvg2pasyyf2lj";
+      sha256 = "19lvaaby70s7d17hfnqwi9dd4camhbaap23naagw7ispdaj93mkx";
     }
   );
 
