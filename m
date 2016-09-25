From: "Alexander Ried" <ried@mytum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] vanubi: use consistent gnome3 packages
Date: Sun, 25 Sep 2016 17:34:37 +0000
Message-ID: <18957.patch.2905ae1c1402@nixpkgs.nixlore.dev>
In-Reply-To: <18957@nixpkgs.nixlore.dev>
References: <18957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18957/commits/2905ae1c1402c8abefd9268dfaaf4258c6bdbc8a
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this package does not support a new vala version, so mark it broken
until it is fixed
---
 pkgs/applications/editors/vanubi/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/vanubi/default.nix b/pkgs/applications/editors/vanubi/default.nix
index 876bd145b725..deecda4eb793 100644
--- a/pkgs/applications/editors/vanubi/default.nix
+++ b/pkgs/applications/editors/vanubi/default.nix
@@ -1,5 +1,5 @@
-{ stdenv, fetchurl, pkgconfig, vala_0_26, which, autoconf, automake
-, libtool, glib, gtk3, gnome3, libwnck3, asciidoc, python3Packages }:
+{ stdenv, fetchurl, pkgconfig, which, autoconf, automake
+, libtool, gnome3, libwnck3, asciidoc, python3Packages }:
 
 stdenv.mkDerivation rec {
   name = "vanubi-${version}";
@@ -10,9 +10,9 @@ stdenv.mkDerivation rec {
     sha256 = "145zxgaky5bcq5bxm4z7h0pvviq7k1nrgnf40q6nax6ik616ybjq";
   };
 
-  buildInputs = [ pkgconfig vala_0_26 which autoconf automake
-                  libtool glib gtk3 libwnck3 asciidoc
-                  gnome3.gtksourceview gnome3.vte_290 python3Packages.pygments ];
+  buildInputs = [ pkgconfig which autoconf automake
+                  libtool libwnck3 asciidoc python3Packages.pygments
+                ] ++ (with gnome3; [ gtksourceview glib gtk3 vte_290 vala ]);
 
   configureScript = "./autogen.sh";
 
