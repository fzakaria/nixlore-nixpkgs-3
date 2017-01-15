From: "rht" <rhtbot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchBower: fold arg in all-packages into the nix file
Date: Sun, 15 Jan 2017 14:48:55 +0000
Message-ID: <21906.patch.e8fd9ec0040d@nixpkgs.nixlore.dev>
In-Reply-To: <21906@nixpkgs.nixlore.dev>
References: <21906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21906/commits/e8fd9ec0040d9d10a41f4c73e82bc253ffa8bad3
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchbower/default.nix | 5 +++--
 pkgs/top-level/all-packages.nix           | 4 +---
 2 files changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/fetchbower/default.nix b/pkgs/build-support/fetchbower/default.nix
index fd971d431df8..8340d73c9556 100644
--- a/pkgs/build-support/fetchbower/default.nix
+++ b/pkgs/build-support/fetchbower/default.nix
@@ -1,4 +1,4 @@
-{ stdenvNoCC, lib, bower2nix, cacert }:
+{ stdenvNoCC, lib, nodePackages, cacert }:
 let
   bowerVersion = version:
     let
@@ -21,8 +21,9 @@ let
     '';
     outputHashMode = "recursive";
     outputHashAlgo = "sha256";
+    inherit (nodePackages) bower2nix;
     inherit outputHash;
-    nativeBuildInputs = [ bower2nix cacert ];
+    nativeBuildInputs = [ nodePackages.bower2nix cacert ];
   };
 
 in fetchbower
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6c5852e2217f..3413576c86cc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -177,9 +177,7 @@ in
 
   etBook = callPackage ../data/fonts/et-book { };
 
-  fetchbower = callPackage ../build-support/fetchbower {
-    inherit (nodePackages) bower2nix;
-  };
+  fetchbower = callPackage ../build-support/fetchbower { };
 
   fetchbzr = callPackage ../build-support/fetchbzr { };
 
