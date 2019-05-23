From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/80] Cross compile support for fribidi
Date: Thu, 23 May 2019 20:54:47 +0000
Message-ID: <61972.patch.d244da728dfc@nixpkgs.nixlore.dev>
In-Reply-To: <61972@nixpkgs.nixlore.dev>
References: <61972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61972/commits/d244da728dfc9f3a7cc3235389f7c51617c6e94a
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fribidi/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/fribidi/default.nix b/pkgs/development/libraries/fribidi/default.nix
index 08b0a87e3e20..1603f5f0bd27 100644
--- a/pkgs/development/libraries/fribidi/default.nix
+++ b/pkgs/development/libraries/fribidi/default.nix
@@ -2,6 +2,7 @@
 , fetchurl
 
 , meson
+, mesonBuilder
 , ninja
 , pkgconfig
 , fixDarwinDylibNames
@@ -26,7 +27,7 @@ stdenv.mkDerivation rec {
   '';
 
   nativeBuildInputs = [ meson ninja pkgconfig ];
-  buildInputs = stdenv.lib.optional stdenv.isDarwin fixDarwinDylibNames;
+  buildInputs = [ mesonBuilder ] ++ stdenv.lib.optional stdenv.isDarwin fixDarwinDylibNames;
 
   checkInptus = [ python3 ];
 
