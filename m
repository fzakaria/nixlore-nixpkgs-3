From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] macdylibbundler: limit platforms to darwin
Date: Tue, 15 Dec 2026 20:08:10 +0000
Message-ID: <602932.patch.13d2c4c551b2@nixpkgs.nixlore.dev>
In-Reply-To: <602932@nixpkgs.nixlore.dev>
References: <602932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602932/commits/13d2c4c551b24a092341df9a86c598c6d9f516cb
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215200810.-kNHpb4s9POj2khoZcCIUjZhm3NMAn8GcZ0qfRESyFQ@z>

It wraps dylibbundler with cctools, which is darwin-only, so it doesn't
evaluate on Linux (and bundles macOS .dylib files, only useful there).

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ma/macdylibbundler/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/macdylibbundler/package.nix b/pkgs/by-name/ma/macdylibbundler/package.nix
index aac41b58af10..803e13504c08 100644
--- a/pkgs/by-name/ma/macdylibbundler/package.nix
+++ b/pkgs/by-name/ma/macdylibbundler/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://github.com/auriamg/macdylibbundler";
     license = lib.licenses.mit;
-    platforms = lib.platforms.all;
+    platforms = lib.platforms.darwin;
     maintainers = [ lib.maintainers.nomeata ];
 
   };
