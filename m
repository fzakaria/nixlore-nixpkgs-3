From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qalculate-gtk: add icon theme
Date: Sun, 10 Nov 2019 18:51:45 +0000
Message-ID: <73171.patch.195c23711a31@nixpkgs.nixlore.dev>
In-Reply-To: <73171@nixpkgs.nixlore.dev>
References: <73171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73171/commits/195c23711a31a9f45082cb8a5471d94530fda4b7
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/qalculate-gtk/default.nix | 5 +++--
 pkgs/top-level/all-packages.nix                          | 4 +++-
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/math/qalculate-gtk/default.nix b/pkgs/applications/science/math/qalculate-gtk/default.nix
index fccd83aa86fa..8f647fb9a216 100644
--- a/pkgs/applications/science/math/qalculate-gtk/default.nix
+++ b/pkgs/applications/science/math/qalculate-gtk/default.nix
@@ -1,4 +1,5 @@
-{ stdenv, fetchFromGitHub, intltool, autoreconfHook, pkgconfig, libqalculate, gtk3, wrapGAppsHook }:
+{ stdenv, fetchFromGitHub, intltool, autoreconfHook, pkgconfig, libqalculate, gtk3, wrapGAppsHook
+, adwaita-icon-theme }:
 
 stdenv.mkDerivation rec {
   pname = "qalculate-gtk";
@@ -18,7 +19,7 @@ stdenv.mkDerivation rec {
   hardeningDisable = [ "format" ];
 
   nativeBuildInputs = [ intltool pkgconfig autoreconfHook wrapGAppsHook ];
-  buildInputs = [ libqalculate gtk3 ];
+  buildInputs = [ libqalculate gtk3 adwaita-icon-theme ];
   enableParallelBuilding = true;
 
   meta = with stdenv.lib; {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e8a205aafd36..6ef441d1b050 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5843,7 +5843,9 @@ in
 
   q-text-as-data = callPackage ../tools/misc/q-text-as-data { };
 
-  qalculate-gtk = callPackage ../applications/science/math/qalculate-gtk { };
+  qalculate-gtk = callPackage ../applications/science/math/qalculate-gtk {
+    inherit (gnome3) adwaita-icon-theme;
+   };
 
   qastools = libsForQt5.callPackage ../tools/audio/qastools { };
 
