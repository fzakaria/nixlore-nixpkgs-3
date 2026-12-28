From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-gpu-tools: add missing libnl and zstd inputs
Date: Mon, 28 Dec 2026 23:11:16 +0000
Message-ID: <608711.patch.7027a8776e90@nixpkgs.nixlore.dev>
In-Reply-To: <608711@nixpkgs.nixlore.dev>
References: <608711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608711/commits/7027a8776e90e38e850602034d77d6841583c278
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version 2.7 uses both libraries. Without libnl, the build silently skips
the xe_err_injection test. zstd is required, but was found only because
curl propagates it.
---
 pkgs/by-name/in/intel-gpu-tools/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/in/intel-gpu-tools/package.nix b/pkgs/by-name/in/intel-gpu-tools/package.nix
index cb2ab9750fca..924fc4b4de6a 100644
--- a/pkgs/by-name/in/intel-gpu-tools/package.nix
+++ b/pkgs/by-name/in/intel-gpu-tools/package.nix
@@ -25,6 +25,7 @@
   json_c,
   kmod,
   libdrm,
+  libnl,
   liboping,
   libpciaccess,
   libunwind,
@@ -41,6 +42,7 @@
   valgrind,
   xmlrpc_c,
   xorgproto,
+  zstd,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -78,6 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
     json_c
     kmod
     libdrm
+    libnl
     liboping
     libpciaccess
     libunwind
@@ -94,6 +97,7 @@ stdenv.mkDerivation (finalAttrs: {
     valgrind
     xmlrpc_c
     xorgproto
+    zstd
   ];
 
   preConfigure = ''
