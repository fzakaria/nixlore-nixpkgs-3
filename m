From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] hyprlock: enable versionCheckHook
Date: Sun, 27 Dec 2026 19:36:43 +0000
Message-ID: <608186.patch.b97700d4281e@nixpkgs.nixlore.dev>
In-Reply-To: <608186@nixpkgs.nixlore.dev>
References: <608186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608186/commits/b97700d4281ec8f7c69a9626cf1235ee581c99b6
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/hy/hyprlock/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/hy/hyprlock/package.nix b/pkgs/by-name/hy/hyprlock/package.nix
index 23d70d4db783..e406db75c00a 100644
--- a/pkgs/by-name/hy/hyprlock/package.nix
+++ b/pkgs/by-name/hy/hyprlock/package.nix
@@ -13,6 +13,7 @@
   pam,
   pkg-config,
   sdbus-cpp_2,
+  versionCheckHook,
   wayland,
   wayland-protocols,
   wayland-scanner,
@@ -60,6 +61,9 @@ gcc16Stdenv.mkDerivation (finalAttrs: {
     ln -s $out/share/hypr/hyprlock.conf $out/etc/xdg/hypr/
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
