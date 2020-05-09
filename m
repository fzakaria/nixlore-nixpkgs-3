From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] zfs: sign module
Date: Sat, 09 May 2020 20:26:14 +0000
Message-ID: <87426.patch.5bda465f1306@nixpkgs.nixlore.dev>
In-Reply-To: <87426@nixpkgs.nixlore.dev>
References: <87426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87426/commits/5bda465f13060b1c1ad325ec676cde0ad948c603
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/zfs/default.nix | 4 ++--
 pkgs/top-level/all-packages.nix        | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
index 59719922987b..77ab6ceb9b37 100644
--- a/pkgs/os-specific/linux/zfs/default.nix
+++ b/pkgs/os-specific/linux/zfs/default.nix
@@ -12,7 +12,7 @@
 , pkgconfig
 
 # Kernel dependencies
-, kernel ? null
+, kernel ? null, autoModuleSignHook ? null
 , enablePython ? true
 }:
 
@@ -90,7 +90,7 @@ let
       '';
 
       nativeBuildInputs = [ autoreconfHook269 nukeReferences ]
-        ++ optionals buildKernel (kernel.moduleBuildDependencies ++ [ perl ])
+        ++ optionals buildKernel (kernel.moduleBuildDependencies ++ [ perl autoModuleSignHook ])
         ++ optional buildUser pkgconfig;
       buildInputs = optionals buildUser [ zlib libuuid attr libtirpc ]
         ++ optional buildUser openssl
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6d5c7ce702a6..ad8cad3b62e2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19031,7 +19031,7 @@ in
 
     inherit (callPackages ../os-specific/linux/zfs {
       configFile = "kernel";
-      inherit kernel;
+      inherit kernel autoModuleSignHook;
      }) zfsStable zfsUnstable;
 
      zfs = zfsStable;
