From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] router: fix build with system libraries
Date: Tue, 22 Dec 2026 10:59:43 +0000
Message-ID: <605948.patch.f3dea1c77bd0@nixpkgs.nixlore.dev>
In-Reply-To: <605948@nixpkgs.nixlore.dev>
References: <605948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605948/commits/f3dea1c77bd06e03771251541111d71f14577910
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/router/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ro/router/package.nix b/pkgs/by-name/ro/router/package.nix
index 346923a2412f..e87e3f65080a 100644
--- a/pkgs/by-name/ro/router/package.nix
+++ b/pkgs/by-name/ro/router/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   callPackage,
   fetchFromGitHub,
   rustPlatform,
@@ -7,6 +8,8 @@
   pkg-config,
   protobuf,
   elfutils,
+  rust-jemalloc-sys,
+  zstd,
   nix-update-script,
   testers,
   router,
@@ -33,6 +36,10 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = [
     elfutils
+    zstd
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    rust-jemalloc-sys
   ];
 
   # The v8 package will try to download a `librusty_v8.a` release at build time to our read-only filesystem
