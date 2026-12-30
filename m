From: "Prasurjya Pran Borah" <96339995+iamppborah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] antigravity-ide: keep darwin bundle signature, add iamppborah
Date: Wed, 30 Dec 2026 20:32:20 +0000
Message-ID: <609563.patch.cd2f0b8fe4cd@nixpkgs.nixlore.dev>
In-Reply-To: <609563@nixpkgs.nixlore.dev>
References: <609563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609563/commits/cd2f0b8fe4cd5bf712f85691670e8365f58ddf48
X-GitHub-Login: iamppborah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/an/antigravity-ide/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/an/antigravity-ide/package.nix b/pkgs/by-name/an/antigravity-ide/package.nix
index a220d9ca607a..ec1c2d11772b 100644
--- a/pkgs/by-name/an/antigravity-ide/package.nix
+++ b/pkgs/by-name/an/antigravity-ide/package.nix
@@ -34,6 +34,9 @@ buildVscode {
   tests = { };
   updateScript = ./update.js;
 
+  # Stripping or patching files inside the app bundle would invalidate its code signature.
+  dontFixup = hostPlatform.isDarwin;
+
   # When running inside an FHS environment, try linking Google Chrome or Chromium
   # to the hardcoded Playwright search path: /opt/google/chrome/chrome
   customizeFHSEnv =
@@ -72,6 +75,7 @@ buildVscode {
       xiaoxiangmoe
       Zaczero
       schembriaiden
+      iamppborah
     ];
   };
 }
