From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/31] qemu: add virgl renderer support
Date: Sun, 18 Feb 2018 14:14:33 +0000
Message-ID: <35115.patch.28883fd31f5f@nixpkgs.nixlore.dev>
In-Reply-To: <35115@nixpkgs.nixlore.dev>
References: <35115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35115/commits/28883fd31f5fde4ecd45f20df4a8284acb536cf7
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/qemu/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
index 13cbaec21db7..f82091e12aea 100644
--- a/pkgs/applications/virtualization/qemu/default.nix
+++ b/pkgs/applications/virtualization/qemu/default.nix
@@ -13,6 +13,7 @@
 , usbredirSupport ? spiceSupport, usbredir
 , xenSupport ? false, xen
 , openGLSupport ? true, mesa_noglu, epoxy, libdrm
+, virglSupport ? true, virglrenderer
 , hostCpuOnly ? false
 , nixosTestRunner ? false
 }:
@@ -59,7 +60,8 @@ stdenv.mkDerivation rec {
     ++ optionals usbredirSupport [ usbredir ]
     ++ optionals stdenv.isLinux [ alsaLib libaio libcap_ng libcap attr ]
     ++ optionals xenSupport [ xen ]
-    ++ optionals openGLSupport [ mesa_noglu epoxy libdrm ];
+    ++ optionals openGLSupport [ mesa_noglu epoxy libdrm ]
+    ++ optionals virglSupport [ virglrenderer ];
 
   enableParallelBuilding = true;
 
@@ -91,7 +93,8 @@ stdenv.mkDerivation rec {
     ++ optional stdenv.isDarwin "--enable-cocoa"
     ++ optional stdenv.isLinux "--enable-linux-aio"
     ++ optional xenSupport "--enable-xen"
-    ++ optional openGLSupport "--enable-opengl";
+    ++ optional openGLSupport "--enable-opengl"
+    ++ optional virglSupport "--enable-virglrenderer";
 
   postFixup =
     ''
