From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uhd: apply upstream patch to fix build w/boost 1.66
Date: Sun, 07 Jan 2018 04:17:35 +0000
Message-ID: <33552.patch.c2d17dd6facb@nixpkgs.nixlore.dev>
In-Reply-To: <33552@nixpkgs.nixlore.dev>
References: <33552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33552/commits/c2d17dd6facba76ddac713e029eaf13239abe2b6
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #33549.
---
 pkgs/development/tools/misc/uhd/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/uhd/default.nix b/pkgs/development/tools/misc/uhd/default.nix
index 8212eccc6d13..a3048a0ecd1b 100644
--- a/pkgs/development/tools/misc/uhd/default.nix
+++ b/pkgs/development/tools/misc/uhd/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, fetchFromGitHub, cmake, pkgconfig
+{ stdenv, fetchurl, fetchFromGitHub, fetchpatch, cmake, pkgconfig
 , python, pythonPackages, orc, libusb1, boost }:
 
 # You need these udev rules to not have to run as root (copied from
@@ -28,6 +28,14 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake pkgconfig ];
   buildInputs = [ python pythonPackages.pyramid_mako orc libusb1 boost ];
 
+  patches = [
+    # Boost 1.66 compat
+    (fetchpatch {
+      url = "https://github.com/EttusResearch/uhd/commit/d9d9d0a8a2e61b1b82e9799585cb7376f581f276.patch";
+      sha256 = "0bb7xyq85q591wsjipf1f3rm06zz4pl87xrcmm08xl21hw9avnb5";
+    })
+  ];
+
   # Build only the host software
   preConfigure = "cd host";
 
