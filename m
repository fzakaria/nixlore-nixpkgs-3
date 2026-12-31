From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tt2020: use installFonts, finalAttrs
Date: Thu, 31 Dec 2026 00:29:29 +0000
Message-ID: <609637.patch.54dd045cae9c@nixpkgs.nixlore.dev>
In-Reply-To: <609637@nixpkgs.nixlore.dev>
References: <609637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609637/commits/54dd045cae9c69644995912352f826d9211d5423
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/tt2020/package.nix | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/tt/tt2020/package.nix b/pkgs/by-name/tt/tt2020/package.nix
index 3115e225b49e..de7fc16ea15d 100644
--- a/pkgs/by-name/tt/tt2020/package.nix
+++ b/pkgs/by-name/tt/tt2020/package.nix
@@ -2,27 +2,26 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  installFonts,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "TT2020";
   version = "0.2.1";
 
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
   src = fetchFromGitHub {
     owner = "ctrlcctrlv";
     repo = "TT2020";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-eAJzaookHcQ/7QNq/HUKA/O2liyKynJNdo6QuZ1Bv6k=";
   };
 
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm644 -t $out/share/fonts/truetype dist/*.ttf
-    install -Dm644 -t $out/share/fonts/woff2 dist/*.woff2
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     description = "Advanced, open source, hyperrealistic, multilingual typewriter font for a new decade";
@@ -31,4 +30,4 @@ stdenvNoCC.mkDerivation rec {
     maintainers = with lib.maintainers; [ sikmir ];
     platforms = lib.platforms.all;
   };
-}
+})
