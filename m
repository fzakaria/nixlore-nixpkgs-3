From: "Prasurjya Pran Borah" <96339995+iamppborah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antigravity-ide: keep darwin bundle signature
Date: Wed, 30 Dec 2026 20:32:19 +0000
Message-ID: <609563.patch.a7053c2b1879@nixpkgs.nixlore.dev>
In-Reply-To: <609563@nixpkgs.nixlore.dev>
References: <609563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609563/commits/a7053c2b187949596b78b5f9b66811ba5bae2e99
X-GitHub-Login: iamppborah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/an/antigravity-ide/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/an/antigravity-ide/package.nix b/pkgs/by-name/an/antigravity-ide/package.nix
index a220d9ca607a..57b147f3ac0a 100644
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
