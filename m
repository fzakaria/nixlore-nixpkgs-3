From: "Kenji Berthold" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-ext-applet-workspace-icons: add --no-deps to justFlags
Date: Mon, 14 Dec 2026 19:19:04 +0000
Message-ID: <602433.patch.ecd0b18ded2d@nixpkgs.nixlore.dev>
In-Reply-To: <602433@nixpkgs.nixlore.dev>
References: <602433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602433/commits/ecd0b18ded2de10bdc315b39a9580dc74a3b6de7
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `--no-deps` to `justFlags`, otherwise the `install` steps will also run the dependent `build` step. We prefer to use our build.
---
 pkgs/by-name/co/cosmic-ext-applet-workspace-icons/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/co/cosmic-ext-applet-workspace-icons/package.nix b/pkgs/by-name/co/cosmic-ext-applet-workspace-icons/package.nix
index c2ecbc183fd5..1c1f170fb4f9 100644
--- a/pkgs/by-name/co/cosmic-ext-applet-workspace-icons/package.nix
+++ b/pkgs/by-name/co/cosmic-ext-applet-workspace-icons/package.nix
@@ -30,6 +30,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   dontUseJustCheck = true;
 
   justFlags = [
+    "--no-deps"
     "--set"
     "prefix"
     (placeholder "out")
