From: "Konstantin Heil" <konst.heil@arcor.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] LiE: include forgotten file INFO.a by installation
Date: Thu, 14 Jul 2016 12:30:50 +0000
Message-ID: <16951.patch.c0656fe0c124@nixpkgs.nixlore.dev>
In-Reply-To: <16951@nixpkgs.nixlore.dev>
References: <16951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16951/commits/c0656fe0c124326ea6f014d8b49fb9b0cebdffe3
X-GitHub-Login: heilkn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/LiE/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/math/LiE/default.nix b/pkgs/applications/science/math/LiE/default.nix
index 233f44b44cc8..b448b5114212 100644
--- a/pkgs/applications/science/math/LiE/default.nix
+++ b/pkgs/applications/science/math/LiE/default.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
     cp -v Lie.exe $out
     cp -v lie $out/bin
 
-    cp -v LEARN LEARN.ind $out
-    cp -v INFO.ind INFO.[0-4] $out
+    cp -v LEARN* $out
+    cp -v INFO* $out
   '';
 }
