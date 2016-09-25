From: "Alexander Ried" <ried@mytum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] valauncher: use gtk3 and vala from gnome package set
Date: Sun, 25 Sep 2016 17:34:36 +0000
Message-ID: <18957.patch.28dc37d7edf9@nixpkgs.nixlore.dev>
In-Reply-To: <18957@nixpkgs.nixlore.dev>
References: <18957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18957/commits/28dc37d7edf9ff20640f3663255cb91cf85024e4
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/valauncher/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/valauncher/default.nix b/pkgs/applications/misc/valauncher/default.nix
index 7d35f1f64a8e..bda387064a15 100644
--- a/pkgs/applications/misc/valauncher/default.nix
+++ b/pkgs/applications/misc/valauncher/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, cmake, gtk3, vala_0_26, pkgconfig, gnome3 }:
+{ stdenv, fetchFromGitHub, cmake, pkgconfig, gnome3 }:
 
 stdenv.mkDerivation rec {
   version = "1.2";
@@ -11,7 +11,8 @@ stdenv.mkDerivation rec {
     sha256 = "1d1gfmzmr5ra2rnjc6rbz31mf3hk7q04lh4i1hljgk7fh90dacb6";
   };
 
-  buildInputs = [ cmake gtk3 vala_0_26 pkgconfig gnome3.libgee ];
+  buildInputs = [ cmake pkgconfig ]
+                ++ (with gnome3; [ gtk3 vala libgee ]);
 
   meta = with stdenv.lib; {
       description = "A fast dmenu-like gtk3 application launcher";
