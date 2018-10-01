From: "Matt Votava" <mvnetbiz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Explain purpose of patches
Date: Mon, 01 Oct 2018 13:46:36 +0000
Message-ID: <47597.patch.f053035e3137@nixpkgs.nixlore.dev>
In-Reply-To: <47597@nixpkgs.nixlore.dev>
References: <47597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47597/commits/f053035e3137a4236239d7d92de9f5b3b9fa054e
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/ckb.nix                |  3 ++-
 .../misc/ckb/ckb-animations-location.patch    | 12 ----------
 pkgs/tools/misc/ckb/default.nix               | 22 +++++++++----------
 3 files changed, 13 insertions(+), 24 deletions(-)
 delete mode 100644 pkgs/tools/misc/ckb/ckb-animations-location.patch

diff --git a/nixos/modules/hardware/ckb.nix b/nixos/modules/hardware/ckb.nix
index 8429572a8822..04856a9e5dac 100644
--- a/nixos/modules/hardware/ckb.nix
+++ b/nixos/modules/hardware/ckb.nix
@@ -26,12 +26,13 @@ in
       systemd.services.ckb = {
         description = "Corsair Keyboard Daemon";
         wantedBy = ["multi-user.target"];
-        script = "${cfg.package}/bin/ckb-daemon";
+        script = "${cfg.package}/bin/ckb-next-daemon";
         serviceConfig = {
           Restart = "always";
           StandardOutput = "syslog";
         };
       };
+      services.udev.packages = [ cfg.package ];
     };
 
     meta = {
diff --git a/pkgs/tools/misc/ckb/ckb-animations-location.patch b/pkgs/tools/misc/ckb/ckb-animations-location.patch
deleted file mode 100644
index 8e53685e76a6..000000000000
--- a/pkgs/tools/misc/ckb/ckb-animations-location.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/src/ckb/animscript.cpp b/src/ckb/animscript.cpp
-index f49a64c..d7a3459 100644
---- a/src/ckb/animscript.cpp
-+++ b/src/ckb/animscript.cpp
-@@ -30,7 +30,7 @@ QString AnimScript::path(){
- #ifdef __APPLE__
-     return QDir(QApplication::applicationDirPath() + "/../Resources").absoluteFilePath("ckb-animations");
- #else
--    return QDir("/usr/lib").absoluteFilePath("ckb-animations");
-+    return QDir(QApplication::applicationDirPath() + "/../libexec").absoluteFilePath("ckb-animations");
- #endif
- }
diff --git a/pkgs/tools/misc/ckb/default.nix b/pkgs/tools/misc/ckb/default.nix
index 52e9cd087c98..c2a961d9ed5d 100644
--- a/pkgs/tools/misc/ckb/default.nix
+++ b/pkgs/tools/misc/ckb/default.nix
@@ -23,33 +23,33 @@ stdenv.mkDerivation rec {
   ];
 
   patches = [
+
+    # ckb daemon loads a kernel module by calling the actual modprobe binary
     (substituteAll {
       name = "ckb-modprobe.patch";
       src = ./ckb-modprobe.patch;
       inherit kmod;
     })
+
+    # stop cmake trying to install to /usr and /etc
     ./daemon.patch
+
+    # stop cmake trying to install to /etc
     ./libs_ckb_next.patch
-    ./dev_name.patch
-    #Update udev rules for /dev/input/by-id. remove on next ckb release.
+
+    ./dev_name.patch # add correct device alias (mouse vs keyboard)
+
+    # ckb's udev rule runs sed on device name for some reason
     (substituteAll {
       name = "udev_rules.patch";
       src = ./udev_rules.patch;
       inherit gnused;
     })
+
   ];
 
   doCheck = false;
 
-  #installPhase = ''
-  #  runHook preInstall
-
-  #  install -D --mode 0755 --target-directory $out/bin bin/ckb-daemon bin/ckb
-  #  install -D --mode 0755 --target-directory $out/libexec/ckb-animations bin/ckb-animations/*
-
-  #  runHook postInstall
-  #'';
-
   meta = with stdenv.lib; {
     description = "Driver and configuration tool for Corsair keyboards and mice";
     homepage = https://github.com/ckb-next/ckb-next;
