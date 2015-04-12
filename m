From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/24] gtk+: Don't compile with cups on cross-wingw.
Date: Sun, 12 Apr 2015 06:45:26 +0000
Message-ID: <7334.patch.1ea25573ab89@nixpkgs.nixlore.dev>
In-Reply-To: <7334@nixpkgs.nixlore.dev>
References: <7334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7334/commits/1ea25573ab89da28b87b3768466cea82ad3e8354
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Windows, we *usually* don't have CUPS, and I'd imagine that GTK+ uses
the Windows internal printing backend.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/development/libraries/gtk+/2.x.nix | 7 +++++--
 pkgs/development/libraries/gtk+/3.x.nix | 5 ++++-
 2 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/gtk+/2.x.nix b/pkgs/development/libraries/gtk+/2.x.nix
index 774193cc06c8..b3e40d2b336f 100644
--- a/pkgs/development/libraries/gtk+/2.x.nix
+++ b/pkgs/development/libraries/gtk+/2.x.nix
@@ -7,7 +7,10 @@
 assert xineramaSupport -> xlibs.libXinerama != null;
 assert cupsSupport -> cups != null;
 
-stdenv.mkDerivation rec {
+let
+  isCrossWin = stdenv ? cross && stdenv.cross.libc == "msvcrt";
+
+in stdenv.mkDerivation rec {
   name = "gtk+-2.24.27";
 
   src = fetchurl {
@@ -29,7 +32,7 @@ stdenv.mkDerivation rec {
     ++ optionals stdenv.isDarwin [ x11 libXdamage ]
     ++ libintlOrEmpty
     ++ optional xineramaSupport libXinerama
-    ++ optionals cupsSupport [ cups ];
+    ++ optional (cupsSupport && !isCrossWin) cups;
 
   configureFlags = if stdenv.isDarwin
     then "--disable-glibtest --disable-introspection --disable-visibility"
diff --git a/pkgs/development/libraries/gtk+/3.x.nix b/pkgs/development/libraries/gtk+/3.x.nix
index 35b40a507a83..70ffc1f773b6 100644
--- a/pkgs/development/libraries/gtk+/3.x.nix
+++ b/pkgs/development/libraries/gtk+/3.x.nix
@@ -12,6 +12,9 @@ let
   ver_maj = "3.12";
   ver_min = "2";
   version = "${ver_maj}.${ver_min}";
+
+  isCrossWin = stdenv ? cross && stdenv.cross.libc == "msvcrt";
+
 in
 stdenv.mkDerivation rec {
   name = "gtk+3-${version}";
@@ -31,7 +34,7 @@ stdenv.mkDerivation rec {
     ++ optionals stdenv.isLinux [ wayland ]
     ++ optional stdenv.isDarwin x11
     ++ optional xineramaSupport libXinerama
-    ++ optional cupsSupport cups;
+    ++ optional (cupsSupport && !isCrossWin) cups;
 
   # demos fail to install, no idea where's the problem
   preConfigure = "sed '/^SRC_SUBDIRS /s/demos//' -i Makefile.in";
