From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] anbox: add kernel version constraint
Date: Fri, 15 Jun 2018 18:45:52 +0000
Message-ID: <42076.patch.71364284702b@nixpkgs.nixlore.dev>
In-Reply-To: <42076@nixpkgs.nixlore.dev>
References: <42076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42076/commits/71364284702b0e44271308a72f8921416128f08d
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/anbox/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/virtualization/anbox/default.nix b/pkgs/applications/virtualization/anbox/default.nix
index 3f0751520a81..6e749cdad3f1 100644
--- a/pkgs/applications/virtualization/anbox/default.nix
+++ b/pkgs/applications/virtualization/anbox/default.nix
@@ -2,6 +2,8 @@
 , lcov, SDL2, mesa_glu, protobuf, lxc, glm, xorg, linuxPackages, pythonPackages, bash, coreutils, python2, SDL2_image
 , makeWrapper, libglvnd, kernel ? null, systemd }:
 
+assert kernel != null -> stdenv.lib.versionAtLeast kernel.version "4.4";
+
 let
   properties-cpp = stdenv.mkDerivation rec {
     name = "properties-cpp-${rev}";
