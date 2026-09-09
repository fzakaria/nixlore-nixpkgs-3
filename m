From: "Shiphan" <140245703+Shiphan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] fontc: add missing MIT license
Date: Wed, 09 Sep 2026 07:56:15 +0000
Message-ID: <561525.patch.7a677f792a4c@nixpkgs.nixlore.dev>
In-Reply-To: <561525@nixpkgs.nixlore.dev>
References: <561525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561525/commits/7a677f792a4c2a11a26440b1ab758348d1668a51
X-GitHub-Login: Shiphan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260909075615.7wgj3pJJ-s5OPfHd5Iyova_hEc-DcNl0JK-NHH7C77c@z>

---
 pkgs/by-name/fo/fontc/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fo/fontc/package.nix b/pkgs/by-name/fo/fontc/package.nix
index 1e2cfc5851b9..1a696a3feedb 100644
--- a/pkgs/by-name/fo/fontc/package.nix
+++ b/pkgs/by-name/fo/fontc/package.nix
@@ -31,7 +31,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Wherein we pursue oxidizing fontmake";
     homepage = "https://github.com/googlefonts/fontc";
     changelog = "https://github.com/googlefonts/fontc/releases/tag/fontc-v${finalAttrs.version}";
-    license = lib.licenses.asl20;
+    license = lib.licenses.OR [
+      lib.licenses.mit
+      lib.licenses.asl20
+    ];
     maintainers = with lib.maintainers; [ shiphan ];
     mainProgram = "fontc";
   };
