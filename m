From: "cmfwyp" <cmfwyp@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] freetype: remove -fno-strict-aliasing
Date: Tue, 16 Aug 2016 06:24:37 +0000
Message-ID: <17770.patch.259a19bcc23f@nixpkgs.nixlore.dev>
In-Reply-To: <17770@nixpkgs.nixlore.dev>
References: <17770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17770/commits/259a19bcc23f3523d18c95c7891bbd7759b9f738
X-GitHub-Login: cmfwyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The strict aliasing violations this was meant to fix were already
fixed in FreeType.
---
 pkgs/development/libraries/freetype/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/freetype/default.nix b/pkgs/development/libraries/freetype/default.nix
index 0548d1433b75..39a71aea3194 100644
--- a/pkgs/development/libraries/freetype/default.nix
+++ b/pkgs/development/libraries/freetype/default.nix
@@ -46,8 +46,6 @@ stdenv.mkDerivation rec {
 
   configureFlags = "--disable-static --bindir=$(dev)/bin";
 
-  # from Gentoo, see https://bugzilla.redhat.com/show_bug.cgi?id=506840
-  NIX_CFLAGS_COMPILE = "-fno-strict-aliasing";
   # The asm for armel is written with the 'asm' keyword.
   CFLAGS = optionalString stdenv.isArm "-std=gnu99";
 
