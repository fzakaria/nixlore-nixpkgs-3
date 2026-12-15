From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shadow: 4.20.4 -> 4.20.5
Date: Tue, 15 Dec 2026 19:44:47 +0000
Message-ID: <602921.patch.97b5455393dc@nixpkgs.nixlore.dev>
In-Reply-To: <602921@nixpkgs.nixlore.dev>
References: <602921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602921/commits/97b5455393dcf4dd9351b99b05ad15f41fe29a4e
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/shadow-maint/shadow/releases/tag/4.20.5

fixes CVE-2026-150246
---
 pkgs/by-name/sh/shadow/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shadow/package.nix b/pkgs/by-name/sh/shadow/package.nix
index a8fba8b7e63a..0847d9cd52ed 100644
--- a/pkgs/by-name/sh/shadow/package.nix
+++ b/pkgs/by-name/sh/shadow/package.nix
@@ -34,13 +34,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "shadow";
-  version = "4.20.4";
+  version = "4.20.5";
 
   src = fetchFromGitHub {
     owner = "shadow-maint";
     repo = "shadow";
     tag = finalAttrs.version;
-    hash = "sha256-GQEKnH3un4TYhmyDBdBKTw2gry62tmG/M6l4j8N6PR0=";
+    hash = "sha256-MzIxRtb3RnTCq81e3gmAjGirTrTQE+kOEDKNv3O5bik=";
   };
 
   outputs = [
