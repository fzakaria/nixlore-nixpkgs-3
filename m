From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/88] nixpart: Move out of python-packages.nix
Date: Sun, 25 Dec 2016 06:10:21 +0000
Message-ID: <21403.patch.e17bb6195d73@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/e17bb6195d73db1a30a46298ad5047bb0fa20472
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason why it was in python-packages.nix is because we needed to
have a way to run this with different Python versions and also that the
project's API could be used by another program or library.

This is not intended so far and even if we're going to do that, we can
still move it back into python-packages.nix.

This now should make it easier to override the arguments of the package
and also should be easier to install inside a user env via "nix-env -iA
nixpart" instead of "nix-env -iA python3Packages.nixpart".

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/tests/storage.nix                    | 3 +--
 pkgs/tools/filesystems/nixpart/default.nix | 6 +++---
 pkgs/top-level/all-packages.nix            | 2 ++
 pkgs/top-level/python-packages.nix         | 2 --
 4 files changed, 6 insertions(+), 7 deletions(-)

diff --git a/nixos/tests/storage.nix b/nixos/tests/storage.nix
index 3f22a8c55336..87d22e050ecd 100644
--- a/nixos/tests/storage.nix
+++ b/nixos/tests/storage.nix
@@ -216,8 +216,7 @@ in {
 
   machine = { config, pkgs, ... }: {
     environment.systemPackages = [
-      pkgs.pythonPackages.nixpart
-      pkgs.file pkgs.btrfs-progs pkgs.xfsprogs pkgs.lvm2
+      pkgs.nixpart pkgs.file pkgs.btrfs-progs pkgs.xfsprogs pkgs.lvm2
     ];
     virtualisation.emptyDiskImages = [ 4096 4096 ];
   };
diff --git a/pkgs/tools/filesystems/nixpart/default.nix b/pkgs/tools/filesystems/nixpart/default.nix
index ce00367c771c..5dbb3a731a3b 100644
--- a/pkgs/tools/filesystems/nixpart/default.nix
+++ b/pkgs/tools/filesystems/nixpart/default.nix
@@ -1,6 +1,6 @@
-{ stdenv, fetchurl, buildPythonApplication, blivet }:
+{ stdenv, fetchurl, python3Packages }:
 
-buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   name = "nixpart-${version}";
   version = "1.0.0";
 
@@ -9,7 +9,7 @@ buildPythonApplication rec {
     sha256 = "0avwd8p47xy9cydlbjxk8pj8q75zyl68gw2w6fnkk78dcb1a3swp";
   };
 
-  propagatedBuildInputs = [ blivet ];
+  propagatedBuildInputs = [ python3Packages.blivet ];
 
   meta = {
     description = "NixOS storage manager/partitioner";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9be1cabe40c9..25700b09675d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2981,6 +2981,8 @@ in
 
   nixbot = callPackage ../tools/misc/nixbot {};
 
+  nixpart = callPackage ../tools/filesystems/nixpart {};
+
   nkf = callPackage ../tools/text/nkf {};
 
   nlopt = callPackage ../development/libraries/nlopt {};
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2870f415a7a1..6e2e2d72039a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -236,8 +236,6 @@ in {
     inherit python;
   };
 
-  nixpart = callPackage ../tools/filesystems/nixpart { };
-
   # This is used for NixOps to make sure we won't break it with the next major
   # version of nixpart.
   nixpart0 = callPackage ../tools/filesystems/nixpart/0.4 { };
