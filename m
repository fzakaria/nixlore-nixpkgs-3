From: "James Cook" <james.cook@utoronto.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] freetype: Re-enabled subpixel hinting; doesn't require infinality
Date: Tue, 06 May 2014 19:47:27 +0000
Message-ID: <2546.patch.4c9fcda81d6f@nixpkgs.nixlore.dev>
In-Reply-To: <2546@nixpkgs.nixlore.dev>
References: <2546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2546/commits/4c9fcda81d6f033d17ca65bae96a915b505f7715
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/freetype/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/freetype/default.nix b/pkgs/development/libraries/freetype/default.nix
index 1fd47ed13628..da0c4ec304fe 100644
--- a/pkgs/development/libraries/freetype/default.nix
+++ b/pkgs/development/libraries/freetype/default.nix
@@ -23,6 +23,7 @@ stdenv.mkDerivation rec {
 
   NIX_CFLAGS_COMPILE = with stdenv.lib;
     " -fno-strict-aliasing" # from Gentoo, see https://bugzilla.redhat.com/show_bug.cgi?id=506840
+    + " -DTT_CONFIG_OPTION_SUBPIXEL_HINTING=1"
     + optionalString useEncumberedCode " -DFT_CONFIG_OPTION_SUBPIXEL_RENDERING=1";
 
   patches = [ ./enable-validation.patch ]; # from Gentoo
