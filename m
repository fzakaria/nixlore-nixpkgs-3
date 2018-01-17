From: "Luke Adams" <luke.adams@belljar.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] progress
Date: Wed, 17 Jan 2018 06:13:37 +0000
Message-ID: <33970.patch.76a3b491edc1@nixpkgs.nixlore.dev>
In-Reply-To: <33970@nixpkgs.nixlore.dev>
References: <33970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33970/commits/76a3b491edc1203f8de2a553ee8b25628bd0b338
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/anbox/kmod-binder.nix | 8 ++------
 pkgs/top-level/all-packages.nix                        | 4 ++--
 2 files changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/virtualization/anbox/kmod-binder.nix b/pkgs/applications/virtualization/anbox/kmod-binder.nix
index b1cf168f456b..22840a69df81 100644
--- a/pkgs/applications/virtualization/anbox/kmod-binder.nix
+++ b/pkgs/applications/virtualization/anbox/kmod-binder.nix
@@ -1,18 +1,14 @@
 { stdenv, lib, fetchFromGitHub, fetchurl
 
 , linuxPackages
+, anbox
 }:
 let
   version = "2018-01-06";
 in
 stdenv.mkDerivation {
   name = "anbox-kmod-binder-${version}";
-  src = fetchFromGitHub {
-    owner = "anbox";
-    repo = "anbox";
-    rev = "da3319106e6f568680017592aecdee34f0e407ac";
-    sha256 = "0mgc6gp1km12qnshvsr26zn8bdd9gdix2s9xab594vq06ckznysd";
-  };
+  src = anbox.src;
 
   nativeBuildInputs = [ ];
   buildInputs = [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ea933f1a3f5e..5664fed8e0bb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -459,7 +459,7 @@ with pkgs;
   anbox = callPackage ../applications/virtualization/anbox {
     boost = boost15x;
   };
-
+  # need to move to kmods section
   anbox-binder = callPackage ../applications/virtualization/anbox/kmod-binder.nix { };
   anbox-ashmem = callPackage ../applications/virtualization/anbox/kmod-ashmem.nix { };
 
@@ -12893,7 +12893,7 @@ with pkgs;
     acpi_call = callPackage ../os-specific/linux/acpi-call {};
 
     amdgpu-pro = callPackage ../os-specific/linux/amdgpu-pro { };
-
+    
     batman_adv = callPackage ../os-specific/linux/batman-adv {};
 
     bcc = callPackage ../os-specific/linux/bcc { };
