From: "Jonathan Glines" <auntieNeo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] Oops, got nitrogen and typespeed branches mixed up.
Date: Mon, 09 Jun 2014 05:33:41 +0000
Message-ID: <2876.patch.5a8457d25e50@nixpkgs.nixlore.dev>
In-Reply-To: <2876@nixpkgs.nixlore.dev>
References: <2876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2876/commits/5a8457d25e5093e0a145db11349272fcdc1cab60
X-GitHub-Login: auntieNeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/nitrogen/default.nix | 16 ----------------
 pkgs/top-level/all-packages.nix     |  2 --
 2 files changed, 18 deletions(-)
 delete mode 100644 pkgs/tools/X11/nitrogen/default.nix

diff --git a/pkgs/tools/X11/nitrogen/default.nix b/pkgs/tools/X11/nitrogen/default.nix
deleted file mode 100644
index e9e6587179af..000000000000
--- a/pkgs/tools/X11/nitrogen/default.nix
+++ /dev/null
@@ -1,16 +0,0 @@
-{ stdenv, fetchurl, pkgconfig }:
-
-stdenv.mkDerivation rec {
-  name = "nitrogen-1.5.2";
-
-  src = fetchurl {
-    url = "http://projects.l3ib.org/nitrogen/files/nitrogen-1.5.2.tar.gz";
-    sha256 = "60a2437ce6a6c0ba44505fc8066c1973140d4bb48e1e5649f525c7b0b8bf9fd2";
-  };
-
-  meta = {
-    description = "A background browser and setter for X windows";
-    homepage = http://projects.l3ib.org/nitrogen/;
-    platforms = stdenv.lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7ac66ede5b6e..20864b95628b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1609,8 +1609,6 @@ let
 
   nilfs_utils = callPackage ../tools/filesystems/nilfs-utils {};
 
-  nitrogen = callPackage ../tools/X11/nitrogen {};
-
   nlopt = callPackage ../development/libraries/nlopt {};
 
   npapi_sdk = callPackage ../development/libraries/npapi-sdk {};
