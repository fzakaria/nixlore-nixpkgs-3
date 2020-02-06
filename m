From: =?utf-8?q?Christian_L=C3=BCtke-Stetzkamp?= <christian@lkamp.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxkbcommon: fix build on darwin: patch is already in upstream
Date: Thu, 06 Feb 2020 22:11:06 +0000
Message-ID: <79393.patch.9503ca0734f7@nixpkgs.nixlore.dev>
In-Reply-To: <79393@nixpkgs.nixlore.dev>
References: <79393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79393/commits/9503ca0734f767afd23343734997f5b4f4d09b1d
X-GitHub-Login: clkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libxkbcommon/default.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/development/libraries/libxkbcommon/default.nix b/pkgs/development/libraries/libxkbcommon/default.nix
index a773ccdb2ade..db99107fe358 100644
--- a/pkgs/development/libraries/libxkbcommon/default.nix
+++ b/pkgs/development/libraries/libxkbcommon/default.nix
@@ -20,14 +20,6 @@ stdenv.mkDerivation rec {
     "-Dx-locale-root=${libX11.out}/share/X11/locale"
   ];
 
-  patches = stdenv.lib.optionals stdenv.isDarwin [
-    # Fix build on darwin
-    (fetchpatch {
-      url = "https://github.com/xkbcommon/libxkbcommon/commit/32d178b50fe0da05e51e4fe8903c84371d133331.patch";
-      sha256 = "1wqdjla8hmgdqr8xc2manw363sxrqqsn3s8bd397h3cd7fj3hh1v";
-    })
-  ];
-
   doCheck = false; # fails, needs unicode locale
 
   meta = with stdenv.lib; {
