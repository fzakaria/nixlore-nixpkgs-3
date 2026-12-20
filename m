From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] papirus-icon-theme: don't propagate breeze-icons dev output
Date: Sun, 20 Dec 2026 18:00:19 +0000
Message-ID: <605144.patch.e74a6133eaf8@nixpkgs.nixlore.dev>
In-Reply-To: <605144@nixpkgs.nixlore.dev>
References: <605144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605144/commits/e74a6133eaf8ad65932918750d6ab298fc83250b
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/papirus-icon-theme/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/pa/papirus-icon-theme/package.nix b/pkgs/by-name/pa/papirus-icon-theme/package.nix
index 6b2dc4b07e44..e072005864e5 100644
--- a/pkgs/by-name/pa/papirus-icon-theme/package.nix
+++ b/pkgs/by-name/pa/papirus-icon-theme/package.nix
@@ -27,13 +27,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   ];
 
   propagatedBuildInputs = [
-    kdePackages.breeze-icons
+    kdePackages.breeze-icons.out
     hicolor-icon-theme
   ];
 
-  # breeze-icons propagates qtbase
-  dontWrapQtApps = true;
-
   dontDropIconThemeCache = true;
 
   installPhase = ''
