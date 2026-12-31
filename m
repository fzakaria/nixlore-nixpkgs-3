From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] atlauncher: add updateScript
Date: Thu, 31 Dec 2026 13:01:16 +0000
Message-ID: <609807.patch.c6d4381856b3@nixpkgs.nixlore.dev>
In-Reply-To: <609807@nixpkgs.nixlore.dev>
References: <609807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609807/commits/c6d4381856b30290b4a806aece691e1878fa0157
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/at/atlauncher/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
index fae4f984ea73..3ed558fe811d 100644
--- a/pkgs/by-name/at/atlauncher/package.nix
+++ b/pkgs/by-name/at/atlauncher/package.nix
@@ -6,6 +6,7 @@
   jre,
   lib,
   makeWrapper,
+  nix-update-script,
   stdenvNoCC,
 
   gamemodeSupport ? stdenvNoCC.hostPlatform.isLinux,
@@ -121,6 +122,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       install -D -m444 ${packagingDir}/atlauncher.svg -t $out/share/icons/hicolor/scalable/apps
     '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     changelog = "https://github.com/ATLauncher/ATLauncher/blob/v${finalAttrs.version}/CHANGELOG.md";
     description = "Simple and easy to use Minecraft launcher which contains many different modpacks for you to choose from and play";
