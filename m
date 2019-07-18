From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: build iris
Date: Thu, 18 Jul 2019 08:30:13 +0000
Message-ID: <65017.patch.e66408a25b51@nixpkgs.nixlore.dev>
In-Reply-To: <65017@nixpkgs.nixlore.dev>
References: <65017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65017/commits/e66408a25b511f02c05210774eb7f1dc9493854d
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...ivers-support-auto-with-additional-d.patch | 31 +++++++++++++++++++
 pkgs/development/libraries/mesa/default.nix   |  3 +-
 2 files changed, 33 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/libraries/mesa/0001-meson-gallium_drivers-support-auto-with-additional-d.patch

diff --git a/pkgs/development/libraries/mesa/0001-meson-gallium_drivers-support-auto-with-additional-d.patch b/pkgs/development/libraries/mesa/0001-meson-gallium_drivers-support-auto-with-additional-d.patch
new file mode 100644
index 000000000000..d34dd8155e34
--- /dev/null
+++ b/pkgs/development/libraries/mesa/0001-meson-gallium_drivers-support-auto-with-additional-d.patch
@@ -0,0 +1,31 @@
+From 1c3bd25af4e2a092e6cb57024fde2ea90971681e Mon Sep 17 00:00:00 2001
+From: Cole Mickens <cole.mickens@gmail.com>
+Date: Thu, 18 Jul 2019 08:42:27 +0000
+Subject: [PATCH] meson: gallium_drivers support auto with additional drivers
+ added
+
+---
+ meson.build | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/meson.build b/meson.build
+index 13b561f99de..3d2172b4afa 100644
+--- a/meson.build
++++ b/meson.build
+@@ -143,11 +143,11 @@ if gallium_drivers.contains('auto')
+   if system_has_kms_drm
+     # TODO: PPC, Sparc
+     if ['x86', 'x86_64'].contains(host_machine.cpu_family())
+-      gallium_drivers = [
++      gallium_drivers += [
+         'r300', 'r600', 'radeonsi', 'nouveau', 'virgl', 'svga', 'swrast'
+       ]
+     elif ['arm', 'aarch64'].contains(host_machine.cpu_family())
+-      gallium_drivers = [
++      gallium_drivers += [
+         'kmsro', 'v3d', 'vc4', 'freedreno', 'etnaviv', 'nouveau',
+         'tegra', 'virgl', 'lima', 'swrast'
+       ]
+-- 
+2.19.2
+
diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index 2c5e4a8e034e..26575cdc7798 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -5,7 +5,7 @@
 , libelf, libvdpau, python3Packages
 , libglvnd
 , enableRadv ? true
-, galliumDrivers ? ["auto"]
+, galliumDrivers ? ["auto" "iris" ]
 , driDrivers ? ["auto"]
 , vulkanDrivers ? ["auto"]
 , eglPlatforms ? [ "x11" ] ++ lib.optionals stdenv.isLinux [ "wayland" "drm" ]
@@ -51,6 +51,7 @@ stdenv.mkDerivation rec {
   #  revive ./dricore-gallium.patch when it gets ported (from Ubuntu), as it saved
   #  ~35 MB in $drivers; watch https://launchpad.net/ubuntu/+source/mesa/+changelog
   patches = [
+    ./0001-meson-gallium_drivers-support-auto-with-additional-d.patch
     ./missing-includes.patch # dev_t needs sys/stat.h, time_t needs time.h, etc.-- fixes build w/musl
     ./opencl-install-dir.patch
     ./disk_cache-include-dri-driver-path-in-cache-key.patch
