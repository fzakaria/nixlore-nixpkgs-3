From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/68] rPackages.gridmicrotex: fix build
Date: Sat, 05 Dec 2026 20:28:35 +0000
Message-ID: <598093.patch.718f2bc2d41d@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/718f2bc2d41d00b0db6f9efd2037f7da86e3d416
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202835.WmA4Yak4EAAweyAj9FLA7S4ZY_ixZHcXL8tyjMqXm6g@z>

---
 pkgs/development/r-modules/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 76c600c35381..a33635b19011 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1563,7 +1563,10 @@ let
     gpg = [ pkgs.gpgme ];
     gpuMagic = [ pkgs.ocl-icd ];
     gridGraphics = [ pkgs.which ];
-    gridmicrotex = [ pkgs.freetype ];
+    gridmicrotex = with pkgs; [
+      freetype
+      fribidi
+    ];
     h5vc = with pkgs; [
       zlib
       bzip2
