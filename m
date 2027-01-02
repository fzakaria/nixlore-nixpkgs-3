From: "Mariappan Ramasamy" <1221719+nappairam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] veila: 0.4.4 -> 0.6.0
Date: Sat, 02 Jan 2027 04:53:13 +0000
Message-ID: <610437.patch.3a41d6fc7a88@nixpkgs.nixlore.dev>
In-Reply-To: <610437@nixpkgs.nixlore.dev>
References: <610437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610437/commits/3a41d6fc7a88084ad41eb023bd66a994a91ec79f
X-GitHub-Login: nappairam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream merged the separate veila-curtain and veilad executables into
the main multi-call veila binary, so the wrappers for them are removed.
VEILA_ASSET_DIR remains the only runtime env var needed and is inherited
by all child processes spawned via /proc/self/exe.

Co-Authored-By: Claude Code <noreply@anthropic.com>
---
 pkgs/by-name/ve/veila/package.nix | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ve/veila/package.nix b/pkgs/by-name/ve/veila/package.nix
index 32fae70e28fb..be2b2e52ecc7 100644
--- a/pkgs/by-name/ve/veila/package.nix
+++ b/pkgs/by-name/ve/veila/package.nix
@@ -12,17 +12,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "veila";
-  version = "0.4.4";
+  version = "0.6.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "naurissteins";
     repo = "Veila";
     tag = finalAttrs.version;
-    hash = "sha256-IhFuC+TAYO+OfKhzyZVQTucrMm+uzf5ZSCBWKnPRUXo=";
+    hash = "sha256-4DOxOEv8jS2VSjD7/FAzV9cutJDQxyAId2eEhTJJwIs=";
   };
 
-  cargoHash = "sha256-Nfyi4cglWpyIxD1YtaaXbYdXGA8JvTczunNFolLJnOU=";
+  cargoHash = "sha256-l5lD5GLBMhptuV+sxC+KlnhTvVDWaVQC/MWB4M8mb2A=";
 
   nativeBuildInputs = [
     makeWrapper
@@ -47,13 +47,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
     wrapProgram "$out/bin/veila" \
       --set VEILA_ASSET_DIR "$out/share/veila"
-
-    wrapProgram "$out/bin/veila-curtain" \
-      --set VEILA_ASSET_DIR "$out/share/veila"
-
-    wrapProgram "$out/bin/veilad" \
-      --set VEILA_ASSET_DIR "$out/share/veila" \
-      --set VEILA_CURTAIN_BIN "$out/bin/veila-curtain"
   '';
 
   passthru.updateScript = nix-update-script { };
