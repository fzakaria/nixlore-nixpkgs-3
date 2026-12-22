From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] atkinson-monolegible: use installFonts
Date: Tue, 22 Dec 2026 18:45:25 +0000
Message-ID: <606057.patch.3b6947f912d2@nixpkgs.nixlore.dev>
In-Reply-To: <606057@nixpkgs.nixlore.dev>
References: <606057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606057/commits/3b6947f912d2c582967f2e360e07730f8ede4f10
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atkinson-monolegible/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/at/atkinson-monolegible/package.nix b/pkgs/by-name/at/atkinson-monolegible/package.nix
index 0673152d2aba..c06ecff021bb 100644
--- a/pkgs/by-name/at/atkinson-monolegible/package.nix
+++ b/pkgs/by-name/at/atkinson-monolegible/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation {
@@ -15,11 +16,7 @@ stdenvNoCC.mkDerivation {
     hash = "sha256-U09ysphpDjXG/OwPxQDUiLHAYHGfiY+lL4+QIQLPj74=";
   };
 
-  installPhase = ''
-    runHook preInstall
-    install -Dm644 AtkinsonMonolegible.ttf -t $out/share/fonts/truetype
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     homepage = "https://github.com/Hylian/atkinson-monolegible";
