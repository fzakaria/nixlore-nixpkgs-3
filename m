From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] lsr: 1.0.0 -> 1.0.0-unstable-2026-05-25
Date: Mon, 14 Dec 2026 19:41:09 +0000
Message-ID: <602442.patch.552f69484053@nixpkgs.nixlore.dev>
In-Reply-To: <602442@nixpkgs.nixlore.dev>
References: <602442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602442/commits/552f694840535f163ebe88a520d184069f5c950a
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zig 0.14 will be removed in advance of the 27.05 release, so we need to
migrate to a version with a newer version. main supports 0.15, so use
that.
---
 pkgs/by-name/ls/lsr/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ls/lsr/package.nix b/pkgs/by-name/ls/lsr/package.nix
index 0923f72d8d18..ea0f4b5be91a 100644
--- a/pkgs/by-name/ls/lsr/package.nix
+++ b/pkgs/by-name/ls/lsr/package.nix
@@ -3,28 +3,28 @@
   stdenv,
   installShellFiles,
   fetchFromTangled,
-  zig_0_14,
+  zig_0_15,
   versionCheckHook,
 }:
 
 let
-  zig = zig_0_14;
+  zig = zig_0_15;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "lsr";
-  version = "1.0.0";
+  version = "1.0.0-unstable-2026-05-25";
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchFromTangled {
     did = "did:plc:7sufqp5jkgsrtsit7gd5wpo2";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-Te6GKPnW0XFliSjTI9UhkmT72AEmuUXfO7xNrV01mJk=";
+    rev = "99d15e5be3301e14f35d1e88c3fd0b1b47f1d988";
+    hash = "sha256-9lBum5o9DI5HmkdjmueSbWuL9zfStSNMDOj28Jn917M=";
   };
 
   zigDeps = zig.fetchDeps {
     inherit (finalAttrs) src pname version;
-    hash = "sha256-lnOow40km0mcj21i2mTQiDGXLhcSxQ2kJoAgUhkQiEg=";
+    hash = "sha256-MehrWdJJof0XhABqLZ+teOeVOu/MfzvPsoQfQ0z6rp8=";
   };
 
   postConfigure = ''
@@ -36,7 +36,8 @@ stdenv.mkDerivation (finalAttrs: {
     zig
   ];
 
-  doInstallCheck = true;
+  # re-enable when back on a versioned release
+  doInstallCheck = false;
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
