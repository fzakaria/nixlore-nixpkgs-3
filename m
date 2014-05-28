From: =?utf-8?q?=E5=AE=8B=E6=96=87=E6=AD=A6?= <iyzsong@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: link againest libudev for linux, fix #2731
Date: Wed, 28 May 2014 15:34:03 +0000
Message-ID: <2784.patch.8f280ba90146@nixpkgs.nixlore.dev>
In-Reply-To: <2784@nixpkgs.nixlore.dev>
References: <2784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2784/commits/8f280ba90146b4694c58255f418e469ee7cf89e5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  libudev is being dlopened now, link it explicitly.
---
 pkgs/development/libraries/mesa/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index f77dc4a3711a..1fde189a0caa 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -157,6 +157,8 @@ stdenv.mkDerivation {
 
   passthru = { inherit libdrm version driverLink; };
 
+  NIX_LDFLAGS = optional stdenv.isLinux "-L${udev}/lib -ludev";
+
   meta = {
     description = "An open source implementation of OpenGL";
     homepage = http://www.mesa3d.org/;
