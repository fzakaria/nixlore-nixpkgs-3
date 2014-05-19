From: "Luca Bruno" <lethalman88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 70/73] gfbgraph: 0.2 -> 0.2.2
Date: Mon, 19 May 2014 20:25:02 +0000
Message-ID: <2694.patch.c334a850731f@nixpkgs.nixlore.dev>
In-Reply-To: <2694@nixpkgs.nixlore.dev>
References: <2694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2694/commits/c334a850731f8aee02284c02ef157a5ecc4a8d12
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/3.12/misc/gfbgraph/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/gnome-3/3.12/misc/gfbgraph/default.nix b/pkgs/desktops/gnome-3/3.12/misc/gfbgraph/default.nix
index ee8259af8d61..d36534f0d32f 100644
--- a/pkgs/desktops/gnome-3/3.12/misc/gfbgraph/default.nix
+++ b/pkgs/desktops/gnome-3/3.12/misc/gfbgraph/default.nix
@@ -2,15 +2,15 @@
 , gnome3, libsoup, json_glib }:
 
 stdenv.mkDerivation rec {
-  name = "gfbgraph-0.2";
+  name = "gfbgraph-0.2.2";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gfbgraph/0.2/${name}.tar.xz";
-    sha256 = "534ca84920445b9d89e2480348eedde3ce950db3628ae0a79703e8f2d52fa724";
+    sha256 = "66c7b1c951863565c179d0b4b5207f27b3b36f80afed9f6a9acfc5fc3ae775d4";
   };
 
-  buildInputs = [ pkgconfig glib libsoup gnome3.gnome_online_accounts
-                  json_glib gnome3.rest ];
+  buildInputs = [ pkgconfig glib gnome3.gnome_online_accounts ];
+  propagatedBuildInputs = [ libsoup json_glib gnome3.rest ];
 
   enableParallelBuilding = true;
 
