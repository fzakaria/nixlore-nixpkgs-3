From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eureka-editor: fix build with clang 23
Date: Fri, 25 Dec 2026 15:33:08 +0000
Message-ID: <607258.patch.0e3f3fc5cabb@nixpkgs.nixlore.dev>
In-Reply-To: <607258@nixpkgs.nixlore.dev>
References: <607258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607258/commits/0e3f3fc5cabb0559cc286b6b85bb97aef789835c
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eu/eureka-editor/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/eu/eureka-editor/package.nix b/pkgs/by-name/eu/eureka-editor/package.nix
index abb3680b29f3..d7d16dbe8832 100644
--- a/pkgs/by-name/eu/eureka-editor/package.nix
+++ b/pkgs/by-name/eu/eureka-editor/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   cairo,
   cmake,
   fltk_1_4,
@@ -33,6 +34,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-MwFa/AKFj+jV3W9YUuao4gqQbBuuyeS9dkS1IoPb0+4=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      name = "no-werror.patch";
+      url = "https://github.com/ioan-chera/eureka-editor/commit/a0baa8541b3f11c36642634fd3031218e4c06176.patch?full_index=1";
+      hash = "sha256-YkF6DHsbUBGD3PFpYuvwfR5VuC7b11o7M+BQOqzCz2Y=";
+    })
+  ];
+
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace src/CMakeLists.txt \
       --replace-fail "fltk_jpeg fltk_png fltk_z" "jpeg png z"
