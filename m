From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] solidcraft: install the document icons for its file types
Date: Sun, 20 Dec 2026 08:36:31 +0000
Message-ID: <604980.patch.48a950e68fd7@nixpkgs.nixlore.dev>
In-Reply-To: <604980@nixpkgs.nixlore.dev>
References: <604980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604980/commits/48a950e68fd7bf847e6ea9263364c461dd0d06ba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream's flake.nix has installed them since v0.57.0, which the 0.52.0
-> 0.59.0 bump passed over.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/so/solidcraft/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/so/solidcraft/package.nix b/pkgs/by-name/so/solidcraft/package.nix
index d01eabc1f6c6..9984018edab8 100644
--- a/pkgs/by-name/so/solidcraft/package.nix
+++ b/pkgs/by-name/so/solidcraft/package.nix
@@ -90,6 +90,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
       icon=$out/share/icons/hicolor/''${size}x''${size}/apps/io.tangencylabs.solidcraft.png
       mkdir -p "$(dirname "$icon")"
       cp assets/icons/app/linux/exports/hicolor/''${size}x''${size}/apps/io.tangencylabs.solidcraft.png "$icon" >/dev/null
+      # The file types' document icons, named in the shared-mime-info file.
+      mkdir -p $out/share/icons/hicolor/''${size}x''${size}/mimetypes
+      cp assets/icons/documents/linux/exports/hicolor/''${size}x''${size}/mimetypes/*.png \
+        $out/share/icons/hicolor/''${size}x''${size}/mimetypes/
     done
   '';
 
