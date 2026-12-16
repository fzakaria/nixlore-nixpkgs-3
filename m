From: "Friedrich Altheide" <friedrich.altheide@secunet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] virtualbox: 7.2.22 -> 7.2.24
Date: Wed, 16 Dec 2026 12:00:32 +0000
Message-ID: <603167.patch.e2d45a1a5ce7@nixpkgs.nixlore.dev>
In-Reply-To: <603167@nixpkgs.nixlore.dev>
References: <603167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603167/commits/e2d45a1a5ce71f6dc1ac2367819b6d1f87c11c2f
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Contributed by: secunet Security Networks AG
On-behalf-of: @secunet-ag <https://github.com/secunet-ag>

Note: The “Co-authored by” information listed below is provided solely for the purpose of identifying the co-authors and has no bearing on copyright or intellectual property rights.
Co-authored-by: Friedrich Altheide <friedrich.altheide@w34you.de>
---
 pkgs/by-name/vi/virtualbox/guest-additions-iso/default.nix | 2 +-
 pkgs/by-name/vi/virtualbox/guest-additions/default.nix     | 4 ++--
 pkgs/by-name/vi/virtualbox/package.nix                     | 4 ++--
 pkgs/by-name/vi/virtualboxExtpack/package.nix              | 4 ++--
 4 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/vi/virtualbox/guest-additions-iso/default.nix b/pkgs/by-name/vi/virtualbox/guest-additions-iso/default.nix
index 4b4742e7f63d..596cbe61d304 100644
--- a/pkgs/by-name/vi/virtualbox/guest-additions-iso/default.nix
+++ b/pkgs/by-name/vi/virtualbox/guest-additions-iso/default.nix
@@ -5,7 +5,7 @@
 }:
 fetchurl {
   url = "http://download.virtualbox.org/virtualbox/${virtualboxVersion}/VBoxGuestAdditions_${virtualboxVersion}.iso";
-  sha256 = "fc41354d8b974051fa33ca5a4f9c999a58c6e0dfc595b02a924a544392234b3d";
+  sha256 = "6efb75ecc1faf55354bf8149a6e812c5de6f352370caf1153e110c2a03e8ae0f";
   meta = {
     description = "Guest additions ISO for VirtualBox";
     longDescription = ''
diff --git a/pkgs/by-name/vi/virtualbox/guest-additions/default.nix b/pkgs/by-name/vi/virtualbox/guest-additions/default.nix
index cde839e06acc..189ffb60edfd 100644
--- a/pkgs/by-name/vi/virtualbox/guest-additions/default.nix
+++ b/pkgs/by-name/vi/virtualbox/guest-additions/default.nix
@@ -20,9 +20,9 @@
   kernelModuleMakeFlags,
 }:
 let
-  virtualboxVersion = "7.2.22";
+  virtualboxVersion = "7.2.24";
   virtualboxSubVersion = "";
-  virtualboxSha256 = "440a2b3eeb46e7e992961b70ef24f43e95b3c99fa2ab30aac20b963ef9e91ad7";
+  virtualboxSha256 = "5edaf2571f419052470d2884ec38896867300b6314b2acf752591854c07c82d8";
 
   platform =
     if stdenv.hostPlatform.isAarch64 then
diff --git a/pkgs/by-name/vi/virtualbox/package.nix b/pkgs/by-name/vi/virtualbox/package.nix
index 5b7bd3f6cecd..7c434d5d0fc6 100644
--- a/pkgs/by-name/vi/virtualbox/package.nix
+++ b/pkgs/by-name/vi/virtualbox/package.nix
@@ -75,9 +75,9 @@ let
   buildType = "release";
   # Use maintainers/scripts/update.nix to update the version and all related hashes or
   # change the hashes in extpack.nix and guest-additions/default.nix as well manually.
-  virtualboxVersion = "7.2.22";
+  virtualboxVersion = "7.2.24";
   virtualboxSubVersion = "";
-  virtualboxSha256 = "440a2b3eeb46e7e992961b70ef24f43e95b3c99fa2ab30aac20b963ef9e91ad7";
+  virtualboxSha256 = "5edaf2571f419052470d2884ec38896867300b6314b2acf752591854c07c82d8";
 
   kvmPatchVboxVersion = "7.2.22";
   kvmPatchVersion = "20261021";
diff --git a/pkgs/by-name/vi/virtualboxExtpack/package.nix b/pkgs/by-name/vi/virtualboxExtpack/package.nix
index 783e8e1dd4e7..65fb93e3a5ec 100644
--- a/pkgs/by-name/vi/virtualboxExtpack/package.nix
+++ b/pkgs/by-name/vi/virtualboxExtpack/package.nix
@@ -4,7 +4,7 @@
 }:
 fetchurl rec {
   pname = "virtualbox-extpack";
-  version = "7.2.22";
+  version = "7.2.24";
   name = "Oracle_VirtualBox_Extension_Pack-${version}.vbox-extpack";
   url = "https://download.virtualbox.org/virtualbox/${version}/${name}";
   sha256 =
@@ -12,7 +12,7 @@ fetchurl rec {
     # Thus do not use `nix-prefetch-url` but instead plain old `sha256sum`.
     # Checksums can also be found at https://download.virtualbox.org/virtualbox/${version}/SHA256SUMS
     let
-      value = "cd5fb32cac59157dc361c90be68ccef1404831aac48ec8377569620afbc9d207";
+      value = "2af06b09d5d573488f0eaa07d33ba4de074cd3ac9efbd26546f9c7c7039088e6";
     in
     assert (builtins.stringLength value) == 64;
     value;
