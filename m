From: "xeji" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qemu: add optional virglrenderer and opengl support
Date: Sun, 25 Feb 2018 17:40:56 +0000
Message-ID: <35564.patch.2c107a2a94df@nixpkgs.nixlore.dev>
In-Reply-To: <35564@nixpkgs.nixlore.dev>
References: <35564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35564/commits/2c107a2a94df0f6935ce3ddf572bd14d1c7c0b0b
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

options: virglrendererSupport and openglSupport
(both disabled by default)
---
 pkgs/applications/virtualization/qemu/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
index 00303be12da2..63d112f39c46 100644
--- a/pkgs/applications/virtualization/qemu/default.nix
+++ b/pkgs/applications/virtualization/qemu/default.nix
@@ -10,6 +10,8 @@
 , sdlSupport ? !stdenv.isDarwin, SDL
 , vncSupport ? true, libjpeg, libpng
 , spiceSupport ? !stdenv.isDarwin, spice, spice-protocol
+, virglrendererSupport ? false, virglrenderer
+, openglSupport ? virglrendererSupport, mesa_noglu, libdrm, epoxy
 , usbredirSupport ? spiceSupport, usbredir
 , xenSupport ? false, xen
 , hostCpuOnly ? false
@@ -55,6 +57,8 @@ stdenv.mkDerivation rec {
     ++ optionals sdlSupport [ SDL ]
     ++ optionals vncSupport [ libjpeg libpng ]
     ++ optionals spiceSupport [ spice-protocol spice ]
+    ++ optionals virglrendererSupport [ virglrenderer ]
+    ++ optionals openglSupport [ mesa_noglu libdrm epoxy ]
     ++ optionals usbredirSupport [ usbredir ]
     ++ optionals stdenv.isLinux [ alsaLib libaio libcap_ng libcap attr ]
     ++ optionals xenSupport [ xen ];
@@ -80,6 +84,8 @@ stdenv.mkDerivation rec {
     ++ optional numaSupport "--enable-numa"
     ++ optional seccompSupport "--enable-seccomp"
     ++ optional spiceSupport "--enable-spice"
+    ++ optional virglrendererSupport "--enable-virglrenderer"
+    ++ optional openglSupport "--enable-opengl"
     ++ optional usbredirSupport "--enable-usb-redir"
     ++ optional hostCpuOnly "--target-list=${hostCpuTargets}"
     ++ optional stdenv.isDarwin "--enable-cocoa"
