From: "xeji" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] make virglrenderer default to null
Date: Sun, 25 Feb 2018 17:40:57 +0000
Message-ID: <35564.patch.5685f2161053@nixpkgs.nixlore.dev>
In-Reply-To: <35564@nixpkgs.nixlore.dev>
References: <35564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35564/commits/5685f216105353a398d9374f37aaa1893b439e15
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/qemu/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
index 63d112f39c46..12bdad669937 100644
--- a/pkgs/applications/virtualization/qemu/default.nix
+++ b/pkgs/applications/virtualization/qemu/default.nix
@@ -10,7 +10,7 @@
 , sdlSupport ? !stdenv.isDarwin, SDL
 , vncSupport ? true, libjpeg, libpng
 , spiceSupport ? !stdenv.isDarwin, spice, spice-protocol
-, virglrendererSupport ? false, virglrenderer
+, virglrendererSupport ? false, virglrenderer ? null
 , openglSupport ? virglrendererSupport, mesa_noglu, libdrm, epoxy
 , usbredirSupport ? spiceSupport, usbredir
 , xenSupport ? false, xen
