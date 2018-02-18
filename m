From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/31] xorg.xorgserver: don't use XORG_DRI_DRIVER_PATH
Date: Sun, 18 Feb 2018 14:14:38 +0000
Message-ID: <35115.patch.1b96af492cb8@nixpkgs.nixlore.dev>
In-Reply-To: <35115@nixpkgs.nixlore.dev>
References: <35115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35115/commits/1b96af492cb85c44556c377b30e718d2e7f391b1
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our patch which adds this envvar has been removed.
---
 pkgs/servers/x11/xorg/overrides.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index b0dd33bd25f6..55eb54622d51 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -515,8 +515,6 @@ in
         ];
         postInstall = ''
           rm -fr $out/share/X11/xkb/compiled # otherwise X will try to write in it
-          wrapProgram $out/bin/Xvfb \
-            --set XORG_DRI_DRIVER_PATH ${args.mesa}/lib/dri
           ( # assert() keeps runtime reference xorgserver-dev in xf86-video-intel and others
             cd "$dev"
             for f in include/xorg/*.h; do
