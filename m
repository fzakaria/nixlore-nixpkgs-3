From: "Alexandre Alapetite" <alexandre.alapetite@alexandra.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freshrss: simplify package
Date: Mon, 28 Dec 2026 22:58:32 +0000
Message-ID: <608703.patch.981263ffe0ad@nixpkgs.nixlore.dev>
In-Reply-To: <608703@nixpkgs.nixlore.dev>
References: <608703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608703/commits/981263ffe0adb9e6a80d16d042f2257c722ae05a
X-GitHub-Login: Alkarex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simplify the definition of THIRDPARTY_EXTENSIONS_PATH by taking advantage of
FreshRSS 1.31.1 dedicated feature: https://github.com/FreshRSS/FreshRSS/pull/9741
---
 nixos/modules/services/web-apps/freshrss.nix |  2 +-
 pkgs/servers/web-apps/freshrss/default.nix   | 11 -----------
 2 files changed, 1 insertion(+), 12 deletions(-)

diff --git a/nixos/modules/services/web-apps/freshrss.nix b/nixos/modules/services/web-apps/freshrss.nix
index dee163f95a8e..751d69e4402a 100644
--- a/nixos/modules/services/web-apps/freshrss.nix
+++ b/nixos/modules/services/web-apps/freshrss.nix
@@ -18,7 +18,7 @@ let
     DATA_PATH = cfg.dataDir;
   }
   // lib.optionalAttrs (cfg.extensions != [ ]) {
-    THIRDPARTY_EXTENSIONS_PATH = "${extension-env}/share/freshrss";
+    THIRDPARTY_EXTENSIONS_PATH = "${extension-env}/share/freshrss/extensions";
   }
   // lib.optionalAttrs (cfg.internalHostAllowlist != [ ]) {
     INTERNAL_HOST_ALLOWLIST = concatStringsSep " " cfg.internalHostAllowlist;
diff --git a/pkgs/servers/web-apps/freshrss/default.nix b/pkgs/servers/web-apps/freshrss/default.nix
index 8f68a571c990..d936538c5c64 100644
--- a/pkgs/servers/web-apps/freshrss/default.nix
+++ b/pkgs/servers/web-apps/freshrss/default.nix
@@ -5,7 +5,6 @@
   nixosTests,
   nix-update-script,
   php,
-  writeText,
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -23,15 +22,6 @@ stdenvNoCC.mkDerivation rec {
     patchShebangs cli/*.php app/actualize_script.php
   '';
 
-  # THIRDPARTY_EXTENSIONS_PATH can only be set by config, but should be read from an env-var.
-  overrideConfig = writeText "constants.local.php" ''
-    <?php
-      $thirdpartyExtensionsPath = getenv('THIRDPARTY_EXTENSIONS_PATH');
-      if (is_string($thirdpartyExtensionsPath) && $thirdpartyExtensionsPath !== "") {
-        define('THIRDPARTY_EXTENSIONS_PATH', $thirdpartyExtensionsPath . '/extensions');
-      }
-  '';
-
   buildInputs = [ php ];
 
   # There's nothing to build.
@@ -41,7 +31,6 @@ stdenvNoCC.mkDerivation rec {
     runHook preInstall
     mkdir -p $out
     cp -vr * $out/
-    cp $overrideConfig $out/constants.local.php
     runHook postInstall
   '';
 
