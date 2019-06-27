From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gtk3: add sassc
Date: Thu, 27 Jun 2019 20:44:24 +0000
Message-ID: <63874.patch.df3aa9db1abd@nixpkgs.nixlore.dev>
In-Reply-To: <63874@nixpkgs.nixlore.dev>
References: <63874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63874/commits/df3aa9db1abd856f3b745364fe1df7c4426e26ca
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes us generate the .css instead of
using the pregenerated ones.
---
 pkgs/development/libraries/gtk+/3.x.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/gtk+/3.x.nix b/pkgs/development/libraries/gtk+/3.x.nix
index d2e6a6bb15e4..7db4037e476c 100644
--- a/pkgs/development/libraries/gtk+/3.x.nix
+++ b/pkgs/development/libraries/gtk+/3.x.nix
@@ -26,6 +26,7 @@
 , gnome3
 , hicolor-icon-theme
 , gsettings-desktop-schemas
+, sassc
 , x11Support ? stdenv.isLinux
 , waylandSupport ? stdenv.isLinux
 , mesa
@@ -99,6 +100,7 @@ stdenv.mkDerivation rec {
     ninja
     pkgconfig
     python3
+    sassc
     setupHook
   ];
 
