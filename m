From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] papirus-icon-theme: don't propagate icon theme dev outputs
Date: Sun, 20 Dec 2026 18:00:19 +0000
Message-ID: <605144.patch.f759ee98e8a9@nixpkgs.nixlore.dev>
In-Reply-To: <605144@nixpkgs.nixlore.dev>
References: <605144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605144/commits/f759ee98e8a941f25cc751466a33ded7e7904602
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/papirus-icon-theme/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pa/papirus-icon-theme/package.nix b/pkgs/by-name/pa/papirus-icon-theme/package.nix
index 6b2dc4b07e44..7ed8be057c51 100644
--- a/pkgs/by-name/pa/papirus-icon-theme/package.nix
+++ b/pkgs/by-name/pa/papirus-icon-theme/package.nix
@@ -26,14 +26,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     papirus-folders
   ];
 
-  propagatedBuildInputs = [
-    kdePackages.breeze-icons
+  buildInputs = [
+    kdePackages.breeze-icons.out
     hicolor-icon-theme
   ];
 
-  # breeze-icons propagates qtbase
-  dontWrapQtApps = true;
-
   dontDropIconThemeCache = true;
 
   installPhase = ''
