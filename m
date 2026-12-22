From: "Myzel394" <50424412+Myzel394@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deck-app: 1.4.8 -> 1.4.9
Date: Tue, 22 Dec 2026 15:29:36 +0000
Message-ID: <606007.patch.d9bf4b7be99e@nixpkgs.nixlore.dev>
In-Reply-To: <606007@nixpkgs.nixlore.dev>
References: <606007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606007/commits/d9bf4b7be99ea8174008b14b1e2ea2b0c54a9e41
X-GitHub-Login: Myzel394
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deck-app/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/de/deck-app/package.nix b/pkgs/by-name/de/deck-app/package.nix
index 524a73b9c89e..1a8c5a5ae8b0 100644
--- a/pkgs/by-name/de/deck-app/package.nix
+++ b/pkgs/by-name/de/deck-app/package.nix
@@ -2,22 +2,22 @@
   lib,
   stdenvNoCC,
   fetchurl,
-  undmg,
+  _7zz,
   nix-update-script,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "deck-app";
-  version = "1.4.8";
+  version = "1.4.9";
 
   src = fetchurl {
     url = "https://github.com/yuzeguitarist/Deck/releases/download/v${finalAttrs.version}/Deck.dmg";
-    hash = "sha256-WD8kiFPw48lALybw7VJreqF9D2AE33yi7W+SPXm/DLo=";
+    hash = "sha256-WIClGGUtdQtXeZYsyfeBfp1ARGipjrhh0iotAiBjp6Q=";
   };
 
-  nativeBuildInputs = [ undmg ];
+  nativeBuildInputs = [ _7zz ];
 
-  sourceRoot = ".";
+  sourceRoot = "Deck Installer";
 
   installPhase = ''
     runHook preInstall
