From: "David Guibert" <david.guibert@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos-option: require boehmgc
Date: Mon, 23 Mar 2020 17:13:19 +0000
Message-ID: <83229.patch.d55b0db6ef13@nixpkgs.nixlore.dev>
In-Reply-To: <83229@nixpkgs.nixlore.dev>
References: <83229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83229/commits/d55b0db6ef13dab3048d08329b77d05f8ca2c7b6
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/tools/nixos-option/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/installer/tools/nixos-option/default.nix b/nixos/modules/installer/tools/nixos-option/default.nix
index 753fd92c7bbf..05ff08c4c7d4 100644
--- a/nixos/modules/installer/tools/nixos-option/default.nix
+++ b/nixos/modules/installer/tools/nixos-option/default.nix
@@ -1,9 +1,9 @@
-{lib, stdenv, boost, cmake, pkgconfig, nix, ... }:
+{lib, stdenv, boost, cmake, pkgconfig, nix, boehmgc, ... }:
 stdenv.mkDerivation rec {
   name = "nixos-option";
   src = ./.;
   nativeBuildInputs = [ cmake pkgconfig ];
-  buildInputs = [ boost nix ];
+  buildInputs = [ boost nix boehmgc ];
   meta = {
     license = stdenv.lib.licenses.lgpl2Plus;
     maintainers = with lib.maintainers; [ chkno ];
