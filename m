From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kitty: use fetchGoModules
Date: Sun, 25 Oct 2026 06:12:36 +0000
Message-ID: <578640.patch.1142f9429336@nixpkgs.nixlore.dev>
In-Reply-To: <578640@nixpkgs.nixlore.dev>
References: <578640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578640/commits/1142f9429336fac6a4ba8d81ab8b2102deeb61c7
X-GitHub-Login: ethancedwards8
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
