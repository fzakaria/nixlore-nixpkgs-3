From: "Cray Elliott" <MP2E@archlinux.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mwprocapture: fix NoSignal and Unsupported screens
Date: Thu, 26 Jan 2017 04:47:44 +0000
Message-ID: <22160.patch.8c4e6b70cf7a@nixpkgs.nixlore.dev>
In-Reply-To: <22160@nixpkgs.nixlore.dev>
References: <22160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22160/commits/8c4e6b70cf7a83acfc0243d9cb673cdd989f7ccc
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

move configuration settings to boot.extraModProbeConfig, removed
$out/modprobe.conf
---
 .../hardware/video/capture/mwprocapture.nix   | 29 +++++++++++++++++++
 .../linux/mwprocapture/default.nix            |  3 --
 2 files changed, 29 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/hardware/video/capture/mwprocapture.nix b/nixos/modules/hardware/video/capture/mwprocapture.nix
index 5c18c7503f97..aee15dcec6e5 100644
--- a/nixos/modules/hardware/video/capture/mwprocapture.nix
+++ b/nixos/modules/hardware/video/capture/mwprocapture.nix
@@ -27,6 +27,35 @@ in
 
     boot.extraModulePackages = [ kernelPackages.mwprocapture ];
 
+    boot.extraModprobeConfig = ''
+      # Set the png picture to be displayed when no input signal is detected.
+      options ProCapture nosignal_file=${kernelPackages.mwprocapture}/res/NoSignal.png
+
+      # Set the png picture to be displayed when an unsupported input signal is detected.
+      options ProCapture unsupported_file=${kernelPackages.mwprocapture}/res/Unsupported.png
+
+      # Set the png picture to be displayed when an loking input signal is detected.
+      options ProCapture locking_file=${kernelPackages.mwprocapture}/res/Locking.png
+
+      # Message signaled interrupts switch
+      #options ProCapture disable_msi=0
+
+      # Set the debug level
+      #options ProCapture debug_level=0
+
+      # Force init switch eeprom
+      #options ProCapture init_switch_eeprom=0
+
+      # Min frame interval for VIDIOC_ENUM_FRAMEINTERVALS (default: 166666(100ns))
+      #options ProCapture enum_frameinterval_min=166666
+
+      # VIDIOC_ENUM_FRAMESIZES type (1: DISCRETE; 2: STEPWISE; otherwise: CONTINUOUS )
+      #options ProCapture enum_framesizes_type=0
+
+      # Parameters for internal usage
+      #options ProCapture internal_params=""
+    '';
+
   };
 
 }
diff --git a/pkgs/os-specific/linux/mwprocapture/default.nix b/pkgs/os-specific/linux/mwprocapture/default.nix
index e8a6863e5b4a..d83220d97c87 100644
--- a/pkgs/os-specific/linux/mwprocapture/default.nix
+++ b/pkgs/os-specific/linux/mwprocapture/default.nix
@@ -43,11 +43,8 @@ stdenv.mkDerivation rec {
     mkdir -p $out/lib/udev/rules.d
     # source has a filename typo
     cp scripts/10-procatpure-event-dev.rules $out/lib/udev/rules.d/10-procapture-event-dev.rules
-    cp scripts/ProCapture.conf $out/modprobe.conf
     cp -r src/res $out
 
-    substituteInPlace "$out"/modprobe.conf --replace /usr/local/share/ProCapture/src/res "$out"/res
-
     patchelf \
       --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) \
       --set-rpath "${libpath}" \
