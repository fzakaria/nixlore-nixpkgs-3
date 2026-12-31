From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxPackages.xone: 0.6.0 -> 0.6.2, add changelog link
Date: Thu, 31 Dec 2026 00:35:01 +0000
Message-ID: <609642.patch.31ca6419cb78@nixpkgs.nixlore.dev>
In-Reply-To: <609642@nixpkgs.nixlore.dev>
References: <609642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609642/commits/31ca6419cb7872eb28fa33c29a54e42c7d09f8e5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/dlundqvist/xone/releases/tag/v0.6.1
https://github.com/dlundqvist/xone/releases/tag/v0.6.2

Changelog link allows r-ryantm to auto-link changelogs when updating

Patch prevents build failures specifically on kernel 6.6

(cherry picked from commit 2bcc7c5db7f288a7cef90900cbd4b399cfb37fc7)
---
 pkgs/os-specific/linux/xone/default.nix     | 12 ++++++++++--
 pkgs/os-specific/linux/xone/linux-6.6.patch | 13 +++++++++++++
 2 files changed, 23 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/os-specific/linux/xone/linux-6.6.patch

diff --git a/pkgs/os-specific/linux/xone/default.nix b/pkgs/os-specific/linux/xone/default.nix
index e56a1b86d8f7..163516390003 100644
--- a/pkgs/os-specific/linux/xone/default.nix
+++ b/pkgs/os-specific/linux/xone/default.nix
@@ -7,15 +7,22 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xone";
-  version = "0.6.0";
+  version = "0.6.2";
 
   src = fetchFromGitHub {
     owner = "dlundqvist";
     repo = "xone";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-arvxHaUL+yWB49eBUOlB4JUhpAFCTSdx5QsLqLl7VkY=";
+    hash = "sha256-rBGXDXx3PkuN+qSsl/oWJrqsdaUtoxowxe4OB6w3hFw=";
   };
 
+  # The existing version guard catches our kernel 6.6 builds, and this fixes it
+  # The error:
+  # /build/source/transport/dongle.c:2288:10: error: 'struct usb_driver' has no member named 'drvwrap'
+  patches = lib.optionals (lib.versionOlder kernel.version "6.8") [
+    ./linux-6.6.patch
+  ];
+
   setSourceRoot = ''
     export sourceRoot=$(pwd)/${finalAttrs.src.name}
   '';
@@ -35,6 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
   installTargets = [ "modules_install" ];
 
   meta = {
+    changelog = "https://github.com/dlundqvist/xone/releases/tag/${finalAttrs.src.tag}";
     description = "Linux kernel driver for Xbox One and Xbox Series X|S accessories";
     homepage = "https://github.com/dlundqvist/xone";
     license = lib.licenses.gpl2Plus;
diff --git a/pkgs/os-specific/linux/xone/linux-6.6.patch b/pkgs/os-specific/linux/xone/linux-6.6.patch
new file mode 100644
index 000000000000..8bf9f85feefb
--- /dev/null
+++ b/pkgs/os-specific/linux/xone/linux-6.6.patch
@@ -0,0 +1,13 @@
+diff --git i/transport/dongle.c w/transport/dongle.c
+index 156dec2..93682d7 100644
+--- i/transport/dongle.c
++++ w/transport/dongle.c
+@@ -2284,7 +2284,7 @@ static struct usb_driver xone_dongle_driver = {
+ 	.resume = xone_dongle_resume,
+ 	.reset_resume = xone_dongle_reset_resume,
+ 
+-#if LINUX_VERSION_CODE < KERNEL_VERSION(6, 8, 0)
++#if LINUX_VERSION_CODE < KERNEL_VERSION(6, 6, 0)
+ 	.drvwrap.driver.shutdown = xone_dongle_shutdown,
+ #elif LINUX_VERSION_CODE < KERNEL_VERSION(6, 11, 0)
+ 	.driver.shutdown = xone_dongle_shutdown,
