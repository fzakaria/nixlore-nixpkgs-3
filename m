From: =?utf-8?q?Aleksandar_Topuzovi=C4=87?= <aleksandar.topuzovic@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Bump teamviewer version to 14
Date: Mon, 31 Dec 2018 11:58:38 +0000
Message-ID: <53117.patch.aedef387980c@nixpkgs.nixlore.dev>
In-Reply-To: <53117@nixpkgs.nixlore.dev>
References: <53117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53117/commits/aedef387980c10a17b6d610250e713c12524fa01
X-GitHub-Login: atopuzov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/remote/teamviewer/default.nix         | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/remote/teamviewer/default.nix b/pkgs/applications/networking/remote/teamviewer/default.nix
index e4715cce8e18..e553ab5a6921 100644
--- a/pkgs/applications/networking/remote/teamviewer/default.nix
+++ b/pkgs/applications/networking/remote/teamviewer/default.nix
@@ -1,13 +1,13 @@
-{ stdenv, fetchurl, autoPatchelfHook, makeWrapper, xdg_utils, dbus, qtbase, qtwebkit, qtx11extras, qtquickcontrols, glibc, libXrandr, libX11 }:
+{ stdenv, fetchurl, autoPatchelfHook, makeWrapper, xdg_utils, dbus, qt56, glibc, libXrandr, libX11 }:
 
 
 stdenv.mkDerivation rec {
   name = "teamviewer-${version}";
-  version = "13.1.3026";
+  version = "14.1.3399";
 
   src = fetchurl {
-    url = "https://dl.tvcdn.de/download/linux/version_13x/teamviewer_${version}_amd64.deb";
-    sha256 = "14zaa1xjdfmgbbq40is5mllqcd9zan03sblkzajswd5gps7crsik";
+    url = "https://dl.tvcdn.de/download/linux/version_14x/teamviewer_${version}_amd64.deb";
+    sha256 = "45f341f07240e2f84e054d5a56f818db140d5bb6da1a3abe53230a1d656cd698";
   };
 
   unpackPhase = ''
@@ -16,8 +16,8 @@ stdenv.mkDerivation rec {
   '';
 
   nativeBuildInputs = [ autoPatchelfHook makeWrapper ];
-  buildInputs = [ dbus qtbase qtwebkit qtx11extras libX11 ];
-  propagatedBuildInputs = [ qtquickcontrols ];
+  buildInputs = [ dbus qt56.qtbase qt56.qtwebkit qt56.qtx11extras libX11 ];
+  propagatedBuildInputs = [ qt56.qtquickcontrols ];
 
   installPhase = ''
     mkdir -p $out/share/teamviewer $out/bin $out/share/applications
