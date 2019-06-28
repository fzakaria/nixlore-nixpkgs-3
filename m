From: "Ambroz Bizjak" <abizjak.pro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/opengl: Don't set XDG_DATA_DIRS.
Date: Fri, 28 Jun 2019 12:42:54 +0000
Message-ID: <63894.patch.c07fb9cebdf0@nixpkgs.nixlore.dev>
In-Reply-To: <63894@nixpkgs.nixlore.dev>
References: <63894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63894/commits/c07fb9cebdf0efc2d3d85f68801b72f45df25d49
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was added in #19936 so that vulkan-loader finds the ICD config files. It is
not needed any more after #62869 where it was ensured that the loader looks in
/run/opengl-driver(-32)/share.
---
 nixos/modules/hardware/opengl.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/modules/hardware/opengl.nix b/nixos/modules/hardware/opengl.nix
index 2defab51bc3a..fcd995f5f424 100644
--- a/nixos/modules/hardware/opengl.nix
+++ b/nixos/modules/hardware/opengl.nix
@@ -148,9 +148,6 @@ in
     environment.sessionVariables.LD_LIBRARY_PATH =
       [ "/run/opengl-driver/lib" ] ++ optional cfg.driSupport32Bit "/run/opengl-driver-32/lib";
 
-    environment.variables.XDG_DATA_DIRS =
-      [ "/run/opengl-driver/share" ] ++ optional cfg.driSupport32Bit "/run/opengl-driver-32/share";
-
     hardware.opengl.package = mkDefault (makePackage pkgs);
     hardware.opengl.package32 = mkDefault (makePackage pkgs.pkgsi686Linux);
 
