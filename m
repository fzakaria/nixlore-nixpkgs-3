From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] xvfb: set meta.mainProgram to Xvfb
Date: Thu, 24 Dec 2026 18:40:27 +0000
Message-ID: <606994.patch.0620514c2c60@nixpkgs.nixlore.dev>
In-Reply-To: <606994@nixpkgs.nixlore.dev>
References: <606994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606994/commits/0620514c2c60c210216477f87414e9580e911888
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inherited mainProgram=X is wrong since we only include Xvfb in the
output.
---
 pkgs/by-name/xv/xvfb/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/xv/xvfb/package.nix b/pkgs/by-name/xv/xvfb/package.nix
index 5c75dba7846f..a36bc81dcb4c 100644
--- a/pkgs/by-name/xv/xvfb/package.nix
+++ b/pkgs/by-name/xv/xvfb/package.nix
@@ -116,11 +116,8 @@ stdenv.mkDerivation (finalAttrs: {
       computer it is running on to have any kind of graphics adapter, a screen or any input device.
       It is primarily used for testing.
     '';
-    inherit (xorg-server.meta)
-      homepage
-      license
-      mainProgram
-      ;
+    inherit (xorg-server.meta) homepage license;
+    mainProgram = "Xvfb";
     platforms = lib.platforms.unix;
   };
 })
