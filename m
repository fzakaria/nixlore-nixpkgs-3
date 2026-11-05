From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] yams: disable python metadata check
Date: Thu, 05 Nov 2026 21:30:50 +0000
Message-ID: <583792.patch.15595aac04f1@nixpkgs.nixlore.dev>
In-Reply-To: <583792@nixpkgs.nixlore.dev>
References: <583792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583792/commits/15595aac04f1dced69996cf2ae357b256b2469cb
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

its pyproject name is YAMScrobbler, but it's called yams elsewhere
---
 pkgs/by-name/ya/yams/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ya/yams/package.nix b/pkgs/by-name/ya/yams/package.nix
index 4f53eb13eada..236feeda5dab 100644
--- a/pkgs/by-name/ya/yams/package.nix
+++ b/pkgs/by-name/ya/yams/package.nix
@@ -28,6 +28,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonImportsCheck = [ "yams.scrobble" ];
 
+  dontCheckPythonMetadata = true;
+
   meta = {
     homepage = "https://github.com/Berulacks/yams";
     description = "Last.FM scrobbler for MPD";
