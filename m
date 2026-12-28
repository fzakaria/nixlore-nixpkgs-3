From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] obs-studio-plugins.obs-ptz: use GitHub releases in updateScript
Date: Mon, 28 Dec 2026 00:55:12 +0000
Message-ID: <608285.patch.93d3169e6f95@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/93d3169e6f95b0dee67af5206978c4f13550742d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../ob/obs-studio-plugin-set/plugins/obs-ptz/package.nix        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-ptz/package.nix b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-ptz/package.nix
index 9476614e256b..bab0058c3b9a 100644
--- a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-ptz/package.nix
+++ b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-ptz/package.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "ENABLE_JOYSTICK" true)
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
 
   meta = {
     description = "Plugin for OBS Studio to control pan, tilt and zoom cameras";
