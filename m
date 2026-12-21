From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lilypond: drop dead code
Date: Mon, 21 Dec 2026 22:52:57 +0000
Message-ID: <605748.patch.485071856264@nixpkgs.nixlore.dev>
In-Reply-To: <605748@nixpkgs.nixlore.dev>
References: <605748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605748/commits/4850718562640c21c74d590f634557417e01632b
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lilypond/package.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/by-name/li/lilypond/package.nix b/pkgs/by-name/li/lilypond/package.nix
index 1bf87b76cbb5..d29428a4ea37 100644
--- a/pkgs/by-name/li/lilypond/package.nix
+++ b/pkgs/by-name/li/lilypond/package.nix
@@ -148,12 +148,4 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     platforms = lib.platforms.all;
   };
-
-  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
-    FONTCONFIG_FILE = (
-      makeFontsConf {
-        fontDirectories = [ freefont_ttf ];
-      }
-    );
-  };
 })
