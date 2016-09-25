From: "Alexander Ried" <ried@mytum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] vanubi: use old vala
Date: Sun, 25 Sep 2016 17:34:38 +0000
Message-ID: <18957.patch.c82b9738fbc7@nixpkgs.nixlore.dev>
In-Reply-To: <18957@nixpkgs.nixlore.dev>
References: <18957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18957/commits/c82b9738fbc747d55445b369177042f21918b472
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this commit should be reverted once vanubi is updated to compile with current vala
---
 pkgs/applications/editors/vanubi/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vanubi/default.nix b/pkgs/applications/editors/vanubi/default.nix
index deecda4eb793..2e78e849bb1a 100644
--- a/pkgs/applications/editors/vanubi/default.nix
+++ b/pkgs/applications/editors/vanubi/default.nix
@@ -1,5 +1,7 @@
 { stdenv, fetchurl, pkgconfig, which, autoconf, automake
-, libtool, gnome3, libwnck3, asciidoc, python3Packages }:
+, libtool, gnome3, libwnck3, asciidoc, python3Packages
+, vala_0_28 # until vanubi is updated, then use vala from gnome package set
+}:
 
 stdenv.mkDerivation rec {
   name = "vanubi-${version}";
@@ -10,9 +12,9 @@ stdenv.mkDerivation rec {
     sha256 = "145zxgaky5bcq5bxm4z7h0pvviq7k1nrgnf40q6nax6ik616ybjq";
   };
 
-  buildInputs = [ pkgconfig which autoconf automake
+  buildInputs = [ pkgconfig which autoconf automake vala_0_28
                   libtool libwnck3 asciidoc python3Packages.pygments
-                ] ++ (with gnome3; [ gtksourceview glib gtk3 vte_290 vala ]);
+                ] ++ (with gnome3; [ gtksourceview glib gtk3 vte_290 ]);
 
   configureScript = "./autogen.sh";
 
