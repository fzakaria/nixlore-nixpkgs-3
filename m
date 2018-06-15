From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] anbox: improve attribute names
Date: Fri, 15 Jun 2018 18:45:50 +0000
Message-ID: <42076.patch.06dae60f59cd@nixpkgs.nixlore.dev>
In-Reply-To: <42076@nixpkgs.nixlore.dev>
References: <42076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42076/commits/06dae60f59cdd83fbbef3d395e8e5d9310ddf0bf
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/anbox.nix             | 4 ++--
 pkgs/applications/virtualization/anbox/default.nix | 2 +-
 pkgs/top-level/all-packages.nix                    | 4 ++--
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/virtualisation/anbox.nix b/nixos/modules/virtualisation/anbox.nix
index a489ffa63f7d..0d379c8b3822 100644
--- a/nixos/modules/virtualisation/anbox.nix
+++ b/nixos/modules/virtualisation/anbox.nix
@@ -24,10 +24,10 @@ in
   config = mkIf cfg.enable {
     virtualisation.lxc.enable = true;
 
-    environment.systemPackages = [ pkgs.anbox.exe ];
+    environment.systemPackages = [ pkgs.anbox ];
 
     boot.kernelModules = [ "ashmem" "binder" ];
-    boot.extraModulePackages = with kernelPackages.anbox; [ ashmem binder ];
+    boot.extraModulePackages = with kernelPackages; [ ashmem binder ];
 
     services.udev.extraRules = ''
       KERNEL=="binder", MODE="0666"
diff --git a/pkgs/applications/virtualization/anbox/default.nix b/pkgs/applications/virtualization/anbox/default.nix
index a25b1c7f89d4..3f0751520a81 100644
--- a/pkgs/applications/virtualization/anbox/default.nix
+++ b/pkgs/applications/virtualization/anbox/default.nix
@@ -115,7 +115,7 @@ in {
     '';
   };
 
-  exe = stdenv.mkDerivation {
+  anbox = stdenv.mkDerivation {
     name = "anbox-${version}";
     inherit src meta;
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7a959d340059..c3d915d755a9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13634,7 +13634,7 @@ with pkgs;
 
     amdgpu-pro = callPackage ../os-specific/linux/amdgpu-pro { };
 
-    anbox = callPackage ../applications/virtualization/anbox { };
+    inherit (callPackage ../applications/virtualization/anbox { }) ashmem binder;
 
     batman_adv = callPackage ../os-specific/linux/batman-adv {};
 
@@ -14899,7 +14899,7 @@ with pkgs;
   android-studio = androidStudioPackages.stable;
   android-studio-preview = androidStudioPackages.beta;
 
-  anbox = callPackage ../applications/virtualization/anbox { };
+  inherit (callPackage ../applications/virtualization/anbox { }) anbox anbox-image;
 
   antfs-cli = callPackage ../applications/misc/antfs-cli {};
 
