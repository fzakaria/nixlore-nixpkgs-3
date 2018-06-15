From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] anbox: also disable grsec kernels
Date: Fri, 15 Jun 2018 18:45:53 +0000
Message-ID: <42076.patch.04e19050e07c@nixpkgs.nixlore.dev>
In-Reply-To: <42076@nixpkgs.nixlore.dev>
References: <42076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42076/commits/04e19050e07c554b2952b16a818c80eb740e352b
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/anbox/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/anbox/default.nix b/pkgs/applications/virtualization/anbox/default.nix
index 6e749cdad3f1..788edc979112 100644
--- a/pkgs/applications/virtualization/anbox/default.nix
+++ b/pkgs/applications/virtualization/anbox/default.nix
@@ -2,7 +2,7 @@
 , lcov, SDL2, mesa_glu, protobuf, lxc, glm, xorg, linuxPackages, pythonPackages, bash, coreutils, python2, SDL2_image
 , makeWrapper, libglvnd, kernel ? null, systemd }:
 
-assert kernel != null -> stdenv.lib.versionAtLeast kernel.version "4.4";
+assert kernel != null -> (stdenv.lib.versionAtLeast kernel.version "4.4") && !(kernel.features.grsecurity or false);
 
 let
   properties-cpp = stdenv.mkDerivation rec {
