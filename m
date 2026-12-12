From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] viking: pin nettle_3
Date: Sat, 12 Dec 2026 15:19:38 +0000
Message-ID: <601400.patch.445fc95584f9@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/445fc95584f914fc9cb2a353a8ec8a73117439c5
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151938.9gCWaLF4y9qsjMjArgB9QY5-U1_F6-EscmD_XaTvqB8@z>

---
 pkgs/by-name/vi/viking/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/viking/package.nix b/pkgs/by-name/vi/viking/package.nix
index fc726f7b40ae..60d4c4a7b42e 100644
--- a/pkgs/by-name/vi/viking/package.nix
+++ b/pkgs/by-name/vi/viking/package.nix
@@ -30,7 +30,7 @@
   withMBTiles ? true,
   sqlite,
   withMd5Hash ? true,
-  nettle,
+  nettle_3,
   withOAuth ? true,
   liboauth,
   withRealtimeGPSTracking ? (!stdenv.hostPlatform.isDarwin),
@@ -74,7 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional withMagic file
   ++ lib.optional withMapnik mapnik
   ++ lib.optional withMBTiles sqlite
-  ++ lib.optional withMd5Hash nettle
+  ++ lib.optional withMd5Hash nettle_3
   ++ lib.optional withOAuth liboauth
   ++ lib.optional withRealtimeGPSTracking gpsd;
 
