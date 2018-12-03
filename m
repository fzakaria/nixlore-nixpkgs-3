From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glib-networking: build .so on macOS
Date: Mon, 03 Dec 2018 05:29:29 +0000
Message-ID: <51429.patch.006f13d93193@nixpkgs.nixlore.dev>
In-Reply-To: <51429@nixpkgs.nixlore.dev>
References: <51429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51429/commits/006f13d93193266c90fe5d903fe4fb3c45ed0cdb
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GIO needs modules to be named .so. This patch does that for us. Should
be included in the next release.

Fixes #41071
---
 pkgs/development/libraries/glib-networking/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/glib-networking/default.nix b/pkgs/development/libraries/glib-networking/default.nix
index 87d26b100270..eb3fe07a28b5 100644
--- a/pkgs/development/libraries/glib-networking/default.nix
+++ b/pkgs/development/libraries/glib-networking/default.nix
@@ -21,7 +21,10 @@ stdenv.mkDerivation rec {
       url = https://gitlab.gnome.org/GNOME/glib-networking/commit/f1c8feee014007cc913b71357acb609f8d1200df.patch;
       sha256 = "1rbxqsrcb5if3xs2d18pqzd9xnjysdj715ijc41n5w326fsawg7i";
     })
-  ];
+  ] ++ stdenv.lib.optional stdenv.isDarwin (fetchpatch {
+    url = https://gitlab.gnome.org/GNOME/glib-networking/commit/8d3367c2c500a8c9f67f0447c4f711ca89625ae4.patch;
+    sha256 = "0nnvsnh022vydn4a7z8d3dbj86y72lvzx0a7vmziq2vaxjfm2slv";
+  });
 
   PKG_CONFIG_GIO_2_0_GIOMODULEDIR = "${placeholder "out"}/lib/gio/modules";
 
