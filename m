From: =?utf-8?q?Benno_F=C3=BCnfst=C3=BCck?= <benno.fuenfstueck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/release-combined.nix: fix tested for aarch64
Date: Wed, 18 Mar 2020 21:50:20 +0000
Message-ID: <82886.patch.c5a9ee84cbe7@nixpkgs.nixlore.dev>
In-Reply-To: <82886@nixpkgs.nixlore.dev>
References: <82886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82886/commits/c5a9ee84cbe713bca8923058891f0ab9cd010042
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This removes tests from the tested aggregate on aarch64 which are not
available for that platform.
---
 nixos/release-combined.nix | 38 +++++++++++++++++++-------------------
 1 file changed, 19 insertions(+), 19 deletions(-)

diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index adb04d487760..6cd7d0d87181 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -54,18 +54,18 @@ in rec {
         [ "nixos.channel" ]
         (onFullSupported "nixos.dummy")
         (onAllSupported "nixos.iso_minimal")
-        (onFullSupported "nixos.iso_plasma5")
+        (onSystems ["x86_64-linux"] "nixos.iso_plasma5")
         (onFullSupported "nixos.manual")
-        (onFullSupported "nixos.ova")
+        (onSystems ["x86_64-linux"] "nixos.ova")
         (onSystems ["aarch64-linux"] "nixos.sd_image")
-        (onFullSupported "nixos.tests.boot.biosCdrom")
+        (onSystems ["x86_64-linux"] "nixos.tests.boot.biosCdrom")
         (onFullSupported "nixos.tests.boot-stage1")
-        (onFullSupported "nixos.tests.boot.uefiCdrom")
-        (onFullSupported "nixos.tests.boot.uefiUsb")
-        (onFullSupported "nixos.tests.chromium")
+        (onSystems ["x86_64-linux"] "nixos.tests.boot.uefiCdrom")
+        (onSystems ["x86_64-linux"] "nixos.tests.boot.uefiUsb")
+        (onSystems ["x86_64-linux"] "nixos.tests.chromium")
         (onFullSupported "nixos.tests.containers-imperative")
         (onFullSupported "nixos.tests.containers-ip")
-        (onFullSupported "nixos.tests.docker")
+        (onSystems ["x86_64-linux"] "nixos.tests.docker")
         (onFullSupported "nixos.tests.ecryptfs")
         (onFullSupported "nixos.tests.env")
         (onFullSupported "nixos.tests.firefox")
@@ -75,18 +75,18 @@ in rec {
         (onFullSupported "nixos.tests.gnome3-xorg")
         (onFullSupported "nixos.tests.hibernate")
         (onFullSupported "nixos.tests.i3wm")
-        (onFullSupported "nixos.tests.installer.btrfsSimple")
-        (onFullSupported "nixos.tests.installer.btrfsSubvolDefault")
-        (onFullSupported "nixos.tests.installer.btrfsSubvols")
-        (onFullSupported "nixos.tests.installer.luksroot")
-        (onFullSupported "nixos.tests.installer.lvm")
-        (onFullSupported "nixos.tests.installer.separateBootFat")
-        (onFullSupported "nixos.tests.installer.separateBoot")
-        (onFullSupported "nixos.tests.installer.simpleLabels")
-        (onFullSupported "nixos.tests.installer.simpleProvided")
-        (onFullSupported "nixos.tests.installer.simpleUefiSystemdBoot")
-        (onFullSupported "nixos.tests.installer.simple")
-        (onFullSupported "nixos.tests.installer.swraid")
+        (onSystems ["x86_64-linux"] "nixos.tests.installer.btrfsSimple")
+        (onSystems ["x86_64-linux"] "nixos.tests.installer.btrfsSubvolDefault")
+        (onSystems ["x86_64-linux"] "nixos.tests.installer.btrfsSubvols")
+        (onSystems ["x86_64-linux"] "nixos.tests.installer.luksroot")
+        (onSystems ["x86_64-linux"] "nixos.tests.installer.lvm")
+        (onSystems ["x86_64-linux"] "nixos.tests.installer.separateBootFat")
+        (onSystems ["x86_64-linux"] "nixos.tests.installer.separateBoot")
+        (onSystems ["x86_64-linux"] "nixos.tests.installer.simpleLabels")
+        (onSystems ["x86_64-linux"] "nixos.tests.installer.simpleProvided")
+        (onSystems ["x86_64-linux"] "nixos.tests.installer.simpleUefiSystemdBoot")
+        (onSystems ["x86_64-linux"] "nixos.tests.installer.simple")
+        (onSystems ["x86_64-linux"] "nixos.tests.installer.swraid")
         (onFullSupported "nixos.tests.ipv6")
         (onFullSupported "nixos.tests.keymap.azerty")
         (onFullSupported "nixos.tests.keymap.colemak")
