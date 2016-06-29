From: "Rahul Gopinath" <rahul@gopinath.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xterm: Enable DEC Locator Mode
Date: Wed, 29 Jun 2016 18:02:58 +0000
Message-ID: <16604.patch.a98ae8e15260@nixpkgs.nixlore.dev>
In-Reply-To: <16604@nixpkgs.nixlore.dev>
References: <16604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16604/commits/a98ae8e1526055c347409540d3d5c9dd104b81cb
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dec locator mode is needed for sixel applications to get mouse locations
from xterm.
---
 pkgs/applications/misc/xterm/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/xterm/default.nix b/pkgs/applications/misc/xterm/default.nix
index 0d7816918081..9cd677f5d8d5 100644
--- a/pkgs/applications/misc/xterm/default.nix
+++ b/pkgs/applications/misc/xterm/default.nix
@@ -27,6 +27,7 @@ stdenv.mkDerivation rec {
     "--enable-doublechars"
     "--enable-luit"
     "--enable-mini-luit"
+    "--enable-dec-locator"
     "--with-tty-group=tty"
   ];
 
