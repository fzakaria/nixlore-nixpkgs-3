From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! b4: init at 0.4.0
Date: Sat, 02 May 2020 08:50:37 +0000
Message-ID: <86558.patch.9ed32f0facd6@nixpkgs.nixlore.dev>
In-Reply-To: <86558@nixpkgs.nixlore.dev>
References: <86558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86558/commits/9ed32f0facd634679a4472e6e5b51b3ff066f8a6
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-and-tools/b4/default.nix           | 4 ++--
 pkgs/top-level/all-packages.nix                               | 2 ++
 pkgs/top-level/python-packages.nix                            | 2 --
 3 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/version-management/git-and-tools/b4/default.nix b/pkgs/applications/version-management/git-and-tools/b4/default.nix
index 751834994795..b96b6c4d22a9 100644
--- a/pkgs/applications/version-management/git-and-tools/b4/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/b4/default.nix
@@ -1,7 +1,7 @@
-{ stdenv, buildPythonApplication, fetchgit, lib, isPy27,
+{ stdenv, buildPythonPackage, fetchgit, lib, isPy27,
 requests }:
 
-buildPythonApplication rec {
+buildPythonPackage rec {
   pname = "b4";
   version = "0.4.0";
   disabled = isPy27;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 66599002d5fe..ba4f9c322f81 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16292,6 +16292,8 @@ in
 
   audit = callPackage ../os-specific/linux/audit { };
 
+  b4 = callPackage ../applications/version-management/git-and-tools/b4 { };
+
   b43Firmware_5_1_138 = callPackage ../os-specific/linux/firmware/b43-firmware/5.1.138.nix { };
 
   b43Firmware_6_30_163_46 = callPackage ../os-specific/linux/firmware/b43-firmware/6.30.163.46.nix { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9aa34e0062b8..755c724e275e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -490,8 +490,6 @@ in {
 
   azure-multiapi-storage = callPackage ../development/python-modules/azure-multiapi-storage { };
 
-  b4 = callPackage ../applications/version-management/git-and-tools/b4 { };
-
   backports_csv = callPackage ../development/python-modules/backports_csv {};
 
   backports-shutil-which = callPackage ../development/python-modules/backports-shutil-which {};
