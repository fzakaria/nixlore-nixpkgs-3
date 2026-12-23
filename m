From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] dprint-plugins.dprint-plugin-mago: unpin rustPackages_1_100
Date: Wed, 23 Dec 2026 22:49:47 +0000
Message-ID: <606683.patch.3704eeeff3d2@nixpkgs.nixlore.dev>
In-Reply-To: <606683@nixpkgs.nixlore.dev>
References: <606683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606683/commits/3704eeeff3d2113bc220b19595fe11033e1c0d4e
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dp/dprint/plugins/dprint-plugin-mago.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-mago.nix b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-mago.nix
index a93bf0247a96..1da6a11ab282 100644
--- a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-mago.nix
+++ b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-mago.nix
@@ -1,8 +1,7 @@
-{ mkDprintRustPlugin, rustPackages_1_100 }:
+{ mkDprintRustPlugin }:
 
 mkDprintRustPlugin {
   pname = "dprint-plugin-mago";
-  rustPlatform = rustPackages_1_100.rustPlatform;
   cargoBuildFlags = [
     "--features"
     "wasm"
