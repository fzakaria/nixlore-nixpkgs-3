From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "xterm: Enable DEC Locator Mode"
Date: Sun, 24 Jul 2016 15:03:32 +0000
Message-ID: <17234.patch.21e21f12fb3c@nixpkgs.nixlore.dev>
In-Reply-To: <17234@nixpkgs.nixlore.dev>
References: <17234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17234/commits/21e21f12fb3cc9eda2405422aed9b5540a3b9779
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit a98ae8e1526055c347409540d3d5c9dd104b81cb.
---
 pkgs/applications/misc/xterm/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/misc/xterm/default.nix b/pkgs/applications/misc/xterm/default.nix
index 9cd677f5d8d5..0d7816918081 100644
--- a/pkgs/applications/misc/xterm/default.nix
+++ b/pkgs/applications/misc/xterm/default.nix
@@ -27,7 +27,6 @@ stdenv.mkDerivation rec {
     "--enable-doublechars"
     "--enable-luit"
     "--enable-mini-luit"
-    "--enable-dec-locator"
     "--with-tty-group=tty"
   ];
 
