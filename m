From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] atlauncher: add updateScript
Date: Thu, 31 Dec 2026 13:01:16 +0000
Message-ID: <609807.patch.88fb107b7b4f@nixpkgs.nixlore.dev>
In-Reply-To: <609807@nixpkgs.nixlore.dev>
References: <609807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609807/commits/88fb107b7b4f279e8768a670bdf8f0034f10e66b
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/at/atlauncher/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
index fae4f984ea73..7a3b222bcf5e 100644
--- a/pkgs/by-name/at/atlauncher/package.nix
+++ b/pkgs/by-name/at/atlauncher/package.nix
@@ -6,7 +6,9 @@
   jre,
   lib,
   makeWrapper,
+  nix-update,
   stdenvNoCC,
+  writeShellScript,
 
   gamemodeSupport ? stdenvNoCC.hostPlatform.isLinux,
   textToSpeechSupport ? stdenvNoCC.hostPlatform.isLinux,
@@ -121,6 +123,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       install -D -m444 ${packagingDir}/atlauncher.svg -t $out/share/icons/hicolor/scalable/apps
     '';
 
+  passthru.updateScript = writeShellScript "update-atlauncher" ''
+    ${lib.getExe nix-update} atlauncher
+    $(nix-build -A atlauncher.mitmCache.updateScript --no-out-link)
+  '';
+
   meta = {
     changelog = "https://github.com/ATLauncher/ATLauncher/blob/v${finalAttrs.version}/CHANGELOG.md";
     description = "Simple and easy to use Minecraft launcher which contains many different modpacks for you to choose from and play";
