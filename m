From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] neatvnc: fix for nettle_4
Date: Sat, 12 Dec 2026 15:20:00 +0000
Message-ID: <601400.patch.d86481bdd130@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/d86481bdd130ea9d2b38d6a4ec26624c1ec404d9
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152000.J8P8mO2x3HQLFWP47Dlany5581nyAfpXjcdq_FQatL0@z>

---
 pkgs/by-name/ne/neatvnc/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/neatvnc/package.nix b/pkgs/by-name/ne/neatvnc/package.nix
index 0fd0347df8ae..d7d7264268a1 100644
--- a/pkgs/by-name/ne/neatvnc/package.nix
+++ b/pkgs/by-name/ne/neatvnc/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   meson,
   ninja,
   pkg-config,
@@ -11,7 +12,7 @@
   libdrm,
   libjpeg_turbo,
   libgbm,
-  nettle,
+  nettle_4,
   pixman,
   zlib,
   python3,
@@ -29,6 +30,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-705anCyw/hta7pLNPPCGj0D706OqkiebBU1i5oYMFjs=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://src.fedoraproject.org/rpms/neatvnc/raw/b77378779ca6833f9d5723e79ce3cf627bdf015a/f/0001-Use-nettle-hogweed-version-4.patch";
+      hash = "sha256-X6n2hjUOhT8ChVVPwvx+AVlwFdfcqWR7gmcnhRcwlfo=";
+    })
+  ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
@@ -44,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     libdrm
     libjpeg_turbo
     libgbm
-    nettle
+    nettle_4
     pixman
     zlib
   ];
