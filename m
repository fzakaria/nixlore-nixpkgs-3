From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] kitty: use fetchGoModules
Date: Sat, 21 Nov 2026 12:32:58 +0000
Message-ID: <591265.patch.5ada9f48dc97@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/5ada9f48dc97bfcb91851954a43ffde666333f15
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ki/kitty/package.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ki/kitty/package.nix b/pkgs/by-name/ki/kitty/package.nix
index 4a4bcbce4037..8fbf44736296 100644
--- a/pkgs/by-name/ki/kitty/package.nix
+++ b/pkgs/by-name/ki/kitty/package.nix
@@ -41,7 +41,7 @@
   fish,
   nixosTests,
   go_1_26,
-  buildGo126Module,
+  fetchGoModules,
   nix-update,
   writeShellApplication,
   makeBinaryWrapper,
@@ -63,12 +63,11 @@ buildPythonApplication rec {
     hash = "sha256-ioQlffhcAJUI78Y+wMfd5q9Uwn19ZeAq8V0qpzo4glA=";
   };
 
-  goModules =
-    (buildGo126Module {
-      pname = "kitty-go-modules";
-      inherit src version;
-      vendorHash = "sha256-fur8v4/MaorI7oPgzAUOD3TLIu2dNi3zZY60dL1gUoY=";
-    }).goModules;
+  goModules = fetchGoModules {
+    pname = "kitty-go-modules";
+    inherit src version;
+    hash = "sha256-fur8v4/MaorI7oPgzAUOD3TLIu2dNi3zZY60dL1gUoY=";
+  };
 
   buildInputs = [
     harfbuzz
