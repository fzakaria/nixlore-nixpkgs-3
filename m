From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-support/meson: Drop properties.bindgen_clang_arguments
Date: Tue, 29 Dec 2026 15:26:11 +0000
Message-ID: <608973.patch.76ffd4b7befa@nixpkgs.nixlore.dev>
In-Reply-To: <608973@nixpkgs.nixlore.dev>
References: <608973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608973/commits/76ffd4b7befaf73269b3734b4fa1861c559bafd0
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(-)-target already gets set in the bindgen wrapper, and the code there uses the new
stdenv.*Platform.clang attrset. No need to reimplementing the same arguments here.

Gets pkgsCross.ppc64-elfv1.mesa much further into the build, instead of failing on the
first bindgen usage.
---
 pkgs/build-support/lib/meson.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/build-support/lib/meson.nix b/pkgs/build-support/lib/meson.nix
index 8d6bde448916..e3306f9a1cdd 100644
--- a/pkgs/build-support/lib/meson.nix
+++ b/pkgs/build-support/lib/meson.nix
@@ -22,7 +22,6 @@ let
 
   crossFile = builtins.toFile "cross-file.conf" ''
     [properties]
-    bindgen_clang_arguments = ['-target', '${stdenv.targetPlatform.config}']
     needs_exe_wrapper = ${boolToString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform)}
 
     [host_machine]
