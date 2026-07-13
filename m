From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] icingaweb2-ipl: use strictDeps and structuredAttrs, switch to finalAttrs
Date: Mon, 13 Jul 2026 21:36:33 +0000
Message-ID: <541605.patch.96c918fc97ad@nixpkgs.nixlore.dev>
In-Reply-To: <541605@nixpkgs.nixlore.dev>
References: <541605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541605/commits/96c918fc97adb8c04e6a636cb708720e9a269aca
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/icingaweb2-ipl/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ic/icingaweb2-ipl/package.nix b/pkgs/by-name/ic/icingaweb2-ipl/package.nix
index e9ce1708e08e..87a33cfaa4e4 100644
--- a/pkgs/by-name/ic/icingaweb2-ipl/package.nix
+++ b/pkgs/by-name/ic/icingaweb2-ipl/package.nix
@@ -5,17 +5,20 @@
   nixosTests,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "icingaweb2-ipl";
   version = "0.17.0";
 
   src = fetchFromGitHub {
     owner = "Icinga";
     repo = "icinga-php-library";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-rtaXcJGguVZrdH7y3Ex/hgb+5oC+rrkrhllYHMQr9ns=";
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
