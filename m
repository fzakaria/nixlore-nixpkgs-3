From: "Lengyel Balazs" <ikervagyok@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/76] xorg/listres: init at 1.0.4
Date: Tue, 16 Oct 2018 10:12:36 +0000
Message-ID: <48549.patch.5fe2575ebaef@nixpkgs.nixlore.dev>
In-Reply-To: <48549@nixpkgs.nixlore.dev>
References: <48549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48549/commits/5fe2575ebaeff1bad7322f5fb54887b797bfb0ae
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/x11/xorg/default.nix | 12 ++++++++++++
 pkgs/servers/x11/xorg/extra.list  |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
index 7c362a3bef5b..12c7455e7319 100644
--- a/pkgs/servers/x11/xorg/default.nix
+++ b/pkgs/servers/x11/xorg/default.nix
@@ -1183,6 +1183,18 @@ let
     meta.platforms = stdenv.lib.platforms.unix;
   }) // {inherit xproto ;};
 
+  listres = (mkDerivation "listres" {
+    name = "listres-1.0.4";
+    builder = ./builder.sh;
+    src = fetchurl {
+      url = mirror://xorg/individual/app/listres-1.0.4.tar.bz2;
+      sha256 = "041bxkvv6f92sm3hhm977c4gdqdv5r1jyxjqcqfi8vkrg3s2j4ka";
+    };
+    nativeBuildInputs = [ pkgconfig ];
+    buildInputs = [ libXaw libXmu xproto libXt ];
+    meta.platforms = stdenv.lib.platforms.unix;
+  }) // {inherit libXaw libXmu xproto libXt ;};
+
   lndir = (mkDerivation "lndir" {
     name = "lndir-1.0.3";
     builder = ./builder.sh;
diff --git a/pkgs/servers/x11/xorg/extra.list b/pkgs/servers/x11/xorg/extra.list
index da2f280cb37a..59eee5f96cbf 100644
--- a/pkgs/servers/x11/xorg/extra.list
+++ b/pkgs/servers/x11/xorg/extra.list
@@ -10,3 +10,4 @@ https://xcb.freedesktop.org/dist/xcb-util-wm-0.4.1.tar.bz2
 https://xcb.freedesktop.org/dist/xcb-util-errors-1.0.tar.bz2
 mirror://xorg/individual/app/appres-1.0.5.tar.bz2
 mirror://xorg/individual/app/editres-1.0.7.tar.bz2
+mirror://xorg/individual/app/listres-1.0.4.tar.bz2
