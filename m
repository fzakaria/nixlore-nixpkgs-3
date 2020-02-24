From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mate.mate-themes: don't drop icon caches
Date: Mon, 24 Feb 2020 01:01:40 +0000
Message-ID: <80925.patch.de19630ba933@nixpkgs.nixlore.dev>
In-Reply-To: <80925@nixpkgs.nixlore.dev>
References: <80925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80925/commits/de19630ba933b512d0a9b2772ed424e63bba9504
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set dontDropIconThemeCache so the gtk setup hook doesn't remove the
icon cache.
---
 pkgs/desktops/mate/mate-themes/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/mate/mate-themes/default.nix b/pkgs/desktops/mate/mate-themes/default.nix
index 7c32656b9705..ffa902a28916 100644
--- a/pkgs/desktops/mate/mate-themes/default.nix
+++ b/pkgs/desktops/mate/mate-themes/default.nix
@@ -16,6 +16,8 @@ stdenv.mkDerivation rec {
 
   propagatedUserEnvPkgs = [ gtk-engine-murrine ];
 
+  dontDropIconThemeCache = true;
+
   postInstall = ''
     gtk-update-icon-cache "$out"/share/icons/ContrastHigh
   '';
