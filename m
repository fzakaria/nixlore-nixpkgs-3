From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] virtualbox module: handle using wrapper if extensionPack is enabled
Date: Mon, 14 Oct 2019 14:32:54 +0000
Message-ID: <71127.patch.5c710139bde8@nixpkgs.nixlore.dev>
In-Reply-To: <71127@nixpkgs.nixlore.dev>
References: <71127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71127/commits/5c710139bde8c32cb0ef10d330d9bb4894ea6656
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/virtualisation/virtualbox-host.nix | 10 +++++++---
 .../virtualization/virtualbox/wrapper.nix      | 18 ++++++++++++++++++
 pkgs/top-level/all-packages.nix                |  4 +---
 3 files changed, 26 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/applications/virtualization/virtualbox/wrapper.nix

diff --git a/nixos/modules/virtualisation/virtualbox-host.nix b/nixos/modules/virtualisation/virtualbox-host.nix
index 6081d4153a6c..f4d2f1d9de4c 100644
--- a/nixos/modules/virtualisation/virtualbox-host.nix
+++ b/nixos/modules/virtualisation/virtualbox-host.nix
@@ -5,13 +5,17 @@ with lib;
 let
   cfg = config.virtualisation.virtualbox.host;
 
-  virtualbox = cfg.package.override {
+  virtualboxUnwrapped = cfg.package.override {
     inherit (cfg) enableHardening headless;
-    extensionPack = if cfg.enableExtensionPack then pkgs.virtualboxExtpack else null;
   };
+  virtualbox = if cfg.enableExtensionPack then
+    pkgs.callPackage ../../../pkgs/applications/virtualization/virtualbox/wrapper.nix {
+      virtualbox = virtualboxUnwrapped;
+    }
+  else virtualboxUnwrapped;
 
   kernelModules = config.boot.kernelPackages.virtualbox.override {
-    inherit virtualbox;
+    virtualbox = virtualboxUnwrapped;
   };
 
 in
diff --git a/pkgs/applications/virtualization/virtualbox/wrapper.nix b/pkgs/applications/virtualization/virtualbox/wrapper.nix
new file mode 100644
index 000000000000..7bf6d188ddfc
--- /dev/null
+++ b/pkgs/applications/virtualization/virtualbox/wrapper.nix
@@ -0,0 +1,18 @@
+{ stdenv, symlinkJoin, makeWrapper, virtualbox, virtualboxExtpack }:
+
+symlinkJoin {
+  name = "virtualbox-wrapped-${virtualbox.version}";
+
+  paths = [ virtualbox ];
+  nativeBuildInputs = [ makeWrapper ];
+
+  postBuild = ''\
+    for file in $(find $out/bin/*); do
+      # skip non-executables
+      patchelf --print-interpreter "$file" >/dev/null 2>&1 || continue
+      wrapProgram $file --set VBOX_EXTPACK_DIR ${virtualboxExtpack}
+    done
+  '';
+
+  inherit (virtualbox) meta version;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4822e8fc4b0d..2e4714e80602 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21326,9 +21326,7 @@ in
 
   virtualboxExtpack = callPackage ../applications/virtualization/virtualbox/extpack.nix { };
 
-  virtualboxWithExtpack = lowPrio (virtualbox.override {
-    extensionPack = virtualboxExtpack;
-  });
+  virtualboxWithExtpack = callPackage ../applications/virtualization/virtualbox/wrapper.nix { };
 
   virtualglLib = callPackage ../tools/X11/virtualgl/lib.nix {
     fltk = fltk13;
