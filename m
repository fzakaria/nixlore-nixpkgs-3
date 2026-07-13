From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] icinga2web-thirdparty: use strictDeps and structuredAttrs, use finalAttrs
Date: Mon, 13 Jul 2026 21:36:34 +0000
Message-ID: <541605.patch.adb447ab435a@nixpkgs.nixlore.dev>
In-Reply-To: <541605@nixpkgs.nixlore.dev>
References: <541605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541605/commits/adb447ab435ae8fee37a7597438a614577411ea2
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/icingaweb2-thirdparty/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ic/icingaweb2-thirdparty/package.nix b/pkgs/by-name/ic/icingaweb2-thirdparty/package.nix
index d0edf98497a7..289a6d26c176 100644
--- a/pkgs/by-name/ic/icingaweb2-thirdparty/package.nix
+++ b/pkgs/by-name/ic/icingaweb2-thirdparty/package.nix
@@ -5,17 +5,20 @@
   nixosTests,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "icingaweb2-thirdparty";
   version = "0.13.1";
 
   src = fetchFromGitHub {
     owner = "Icinga";
     repo = "icinga-php-thirdparty";
-    rev = "v${version}";
-    sha256 = "sha256-vPr6rh/X5G///rqmgIdCYKDLeZMQVNK7FoINONO7Cw8=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vPr6rh/X5G///rqmgIdCYKDLeZMQVNK7FoINONO7Cw8=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   installPhase = ''
     mkdir -p "$out"
     cp -r * "$out"
@@ -30,4 +33,4 @@ stdenvNoCC.mkDerivation rec {
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ helsinki-Jo ];
   };
-}
+})
