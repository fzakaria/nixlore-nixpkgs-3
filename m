From: "Ellis Whitehead" <ellis@ellisw.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] liblxqt-mount: changing to use release tarball; lxqt-panel: update depenency name
Date: Mon, 18 May 2015 16:30:01 +0000
Message-ID: <7890.patch.253f880b58c3@nixpkgs.nixlore.dev>
In-Reply-To: <7890@nixpkgs.nixlore.dev>
References: <7890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7890/commits/253f880b58c3e4d7db567f80679fc2586971fb87
X-GitHub-Login: ellis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lxqt-0.9/base/liblxqt-mount.nix | 13 ++++++++-----
 pkgs/desktops/lxqt-0.9/core/lxqt-panel.nix    |  4 ++--
 2 files changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/desktops/lxqt-0.9/base/liblxqt-mount.nix b/pkgs/desktops/lxqt-0.9/base/liblxqt-mount.nix
index 98088fffcde3..c8cc54ed46e3 100644
--- a/pkgs/desktops/lxqt-0.9/base/liblxqt-mount.nix
+++ b/pkgs/desktops/lxqt-0.9/base/liblxqt-mount.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchgit
+{ stdenv, fetchFromGitHub
 , cmake
 , qt54
 , liblxqt
@@ -9,10 +9,13 @@ stdenv.mkDerivation rec {
   version = "0.9.0";
   name = "${basename}-${version}";
 
-  src = fetchgit {
-    url = "https://github.com/lxde/${basename}.git";
-    rev = "1c8422bd78dfb06b631568b1780ec5f59682cbdc";
-    sha256 = "7214227f9410b33044f15debe4202f87795dd39b27c7fa328c0780c9a79f2a96";
+  src = fetchFromGitHub {
+    #url = "https://github.com/lxde/${basename}/archive/${version}.tar.gz";
+    #rev = "1c8422bd78dfb06b631568b1780ec5f59682cbdc";
+    owner = "lxde";
+    repo = basename;
+    rev = "${version}";
+    sha256 = "1njfbg5ia7417dqn0bb11998ivdp2dg14ym7hihi5v2wvm48n161";
   };
 
   buildInputs = [ stdenv cmake qt54.base qt54.tools liblxqt ];
diff --git a/pkgs/desktops/lxqt-0.9/core/lxqt-panel.nix b/pkgs/desktops/lxqt-0.9/core/lxqt-panel.nix
index 6700b9d57a1b..2e0ecefa4bd3 100644
--- a/pkgs/desktops/lxqt-0.9/core/lxqt-panel.nix
+++ b/pkgs/desktops/lxqt-0.9/core/lxqt-panel.nix
@@ -18,7 +18,7 @@
 # additional optional dependencies
 , icu
 , alsaLib
-, pulseaudio
+, pulseaudioFull
 , lm_sensors
 , libstatgrab
 
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
     kguiaddons kwindowsystem
     libqtxdg liblxqt liblxqt-mount lxqt-globalkeys libsysstat
     menu-cache
-    icu alsaLib pulseaudio lm_sensors libstatgrab
+    icu alsaLib pulseaudioFull lm_sensors libstatgrab
   ];
 
   patchPhase = standardPatch;
