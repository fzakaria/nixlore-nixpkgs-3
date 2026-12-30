From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libjpeg_turbo: fix updateScript
Date: Wed, 30 Dec 2026 06:43:52 +0000
Message-ID: <609320.patch.fc3921625026@nixpkgs.nixlore.dev>
In-Reply-To: <609320@nixpkgs.nixlore.dev>
References: <609320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609320/commits/fc3921625026b36d9b45217c65c5d96d3eb88a65
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/li/libjpeg_turbo/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libjpeg_turbo/package.nix b/pkgs/by-name/li/libjpeg_turbo/package.nix
index a360c5f1dc67..35d678ac11a7 100644
--- a/pkgs/by-name/li/libjpeg_turbo/package.nix
+++ b/pkgs/by-name/li/libjpeg_turbo/package.nix
@@ -87,7 +87,10 @@ stdenv.mkDerivation (finalAttrs: {
   installCheckTarget = "test";
 
   passthru = {
-    updateScript = nix-update-script { };
+    # Skip the jpeg-* tags: they are releases of the IJG libjpeg, not of libjpeg-turbo.
+    updateScript = nix-update-script {
+      extraArgs = [ "--version-regex=^([0-9.]+)$" ];
+    };
     dev_private = throw "not supported anymore";
     tests = {
       inherit
