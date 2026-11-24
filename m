From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] readest: drop libpulseaudio from LD_LIBRARY_PATH
Date: Tue, 24 Nov 2026 21:49:50 +0000
Message-ID: <592714.patch.bbbf536e5ebd@nixpkgs.nixlore.dev>
In-Reply-To: <592714@nixpkgs.nixlore.dev>
References: <592714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592714/commits/bbbf536e5ebdd79b92b937a4ac649413652c77ce
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cef-binary now has it on the runpath.
---
 pkgs/by-name/re/readest/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
index 1d762bd15355..0129aac9f188 100644
--- a/pkgs/by-name/re/readest/package.nix
+++ b/pkgs/by-name/re/readest/package.nix
@@ -7,7 +7,6 @@
   fetchPnpmDeps,
   gtk3,
   lib,
-  libpulseaudio,
   librsvg,
   libx11,
   libxcursor,
@@ -170,9 +169,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
       # The opener plugin uses xdg-open to launch the browser for OAuth.
       --prefix PATH : "${lib.makeBinPath [ xdg-utils ]}"
-
-      # CEF dlopens PulseAudio.
-      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libpulseaudio ]}"
     )
   '';
 
