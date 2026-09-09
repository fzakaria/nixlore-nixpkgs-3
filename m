From: "Shiphan" <140245703+Shiphan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] fontc: filter tag in update script
Date: Wed, 09 Sep 2026 07:56:14 +0000
Message-ID: <561525.patch.8dcd5ae556da@nixpkgs.nixlore.dev>
In-Reply-To: <561525@nixpkgs.nixlore.dev>
References: <561525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561525/commits/8dcd5ae556dad5ac3bc25108dd353358d804bfd1
X-GitHub-Login: Shiphan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260909075614.fBJ9XSQBK2zPR7c0QmvsQ4DHMoI8UcvcXdeE4xDbUtI@z>

---
 pkgs/by-name/fo/fontc/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fo/fontc/package.nix b/pkgs/by-name/fo/fontc/package.nix
index 9b9728b06dca..1e2cfc5851b9 100644
--- a/pkgs/by-name/fo/fontc/package.nix
+++ b/pkgs/by-name/fo/fontc/package.nix
@@ -19,7 +19,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-xC+uQmVR9sDhmQXOX7DMFCif7KjSFpKGpXq/koTOHvw=";
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--use-github-releases"
+      "--version-regex"
+      "fontc-v(.*)"
+    ];
+  };
 
   meta = {
     description = "Wherein we pursue oxidizing fontmake";
