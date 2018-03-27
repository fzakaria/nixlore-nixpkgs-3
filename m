From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libuuid: use OSSP uuid
Date: Tue, 27 Mar 2018 17:56:24 +0000
Message-ID: <37925.patch.e166d16cdfb7@nixpkgs.nixlore.dev>
In-Reply-To: <37925@nixpkgs.nixlore.dev>
References: <37925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37925/commits/e166d16cdfb7ece6895f7de40cba16bf53532089
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Old libuuid came from util-linux. I'm trying to remove it so we can
get better cross platform support. Currently waiting on build status.
---
 pkgs/top-level/all-packages.nix | 21 +--------------------
 1 file changed, 1 insertion(+), 20 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index be6957c7a572..4dae888d3121 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13080,26 +13080,7 @@ with pkgs;
 
   fwts = callPackage ../os-specific/linux/fwts { };
 
-  libossp_uuid = callPackage ../development/libraries/libossp-uuid { };
-
-  libuuid =
-    if targetPlatform != buildPlatform && targetPlatform.config == "i586-pc-gnu"
-    then (utillinuxMinimal // {
-      crossDrv = lib.overrideDerivation utillinuxMinimal.crossDrv (args: {
-        # `libblkid' fails to build on GNU/Hurd.
-        configureFlags = args.configureFlags
-          + " --disable-libblkid --disable-mount --disable-libmount"
-          + " --disable-fsck --enable-static --disable-partx";
-        doCheck = false;
-        CPPFLAGS =                    # ugly hack for ugly software!
-          lib.concatStringsSep " "
-            (map (v: "-D${v}=4096")
-                 [ "PATH_MAX" "MAXPATHLEN" "MAXHOSTNAMELEN" ]);
-      });
-    })
-    else if stdenv.isLinux
-    then utillinuxMinimal
-    else null;
+  libuuid = callPackage ../development/libraries/libossp-uuid { };
 
   light = callPackage ../os-specific/linux/light { };
 
