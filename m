From: "Michael Raskin" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update default.nix
Date: Thu, 16 Mar 2017 23:04:00 +0000
Message-ID: <23967.patch.06db15a6cd6a@nixpkgs.nixlore.dev>
In-Reply-To: <23967@nixpkgs.nixlore.dev>
References: <23967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23967/commits/06db15a6cd6a663969887fca3a74211a70a99893
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/umockdev/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/libraries/umockdev/default.nix b/pkgs/development/libraries/umockdev/default.nix
index e4c22c1af5d0..fdf882ce817e 100644
--- a/pkgs/development/libraries/umockdev/default.nix
+++ b/pkgs/development/libraries/umockdev/default.nix
@@ -21,10 +21,6 @@ stdenv.mkDerivation rec {
    sed -i 's|+=|=|g' docs/reference/Makefile.am
    '';
 
-  preConfigure = ''
-    #  sed -i 's|gobject-2.0 >= 2.32.0 gio-2.0 >= 2.32.0 gio-unix-2.0 >= 2.32.0)|gobject-2.0 >= 2.32.0, gio-2.0 >= 2.32.0, gio-unix-2.0 >= 2.32.0)|g' configure
-    '';
-
   meta = with stdenv.lib; {
     description = "Mock hardware devices for creating unit tests";
     license = licenses.lgpl2;
