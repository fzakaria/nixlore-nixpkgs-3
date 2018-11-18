From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] pdfshuffler: remove
Date: Sun, 18 Nov 2018 18:26:44 +0000
Message-ID: <50614.patch.2c12a9223499@nixpkgs.nixlore.dev>
In-Reply-To: <50614@nixpkgs.nixlore.dev>
References: <50614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50614/commits/2c12a92234996e2b61ed597701bfbee54a99e413
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gna.org forge is closed
---
 .../applications/misc/pdfshuffler/default.nix | 41 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 2 files changed, 43 deletions(-)
 delete mode 100644 pkgs/applications/misc/pdfshuffler/default.nix

diff --git a/pkgs/applications/misc/pdfshuffler/default.nix b/pkgs/applications/misc/pdfshuffler/default.nix
deleted file mode 100644
index 35e52f7b977e..000000000000
--- a/pkgs/applications/misc/pdfshuffler/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{ stdenv, fetchsvn
-, wrapGAppsHook, makeWrapper, gettext
-, python3Packages, gtk3, poppler_gi
-, gnome3, gsettings-desktop-schemas, shared-mime-info,
-}:
-
-python3Packages.buildPythonApplication rec {
-  name = "pdfshuffler-unstable-2017-02-26"; # no official release in 5 years
-
-  src = fetchsvn {
-    url = "http://svn.gna.org/svn/pdfshuffler/trunk";
-    rev = "20";
-    sha256 = "1g20dy45xg5vda9y58d2b1gkczj44xgrfi59jx6hr62ynd3z0dfc";
-  };
-
-  nativeBuildInputs = [ wrapGAppsHook gettext makeWrapper ];
-
-  buildInputs = [
-    gtk3 gsettings-desktop-schemas poppler_gi gnome3.adwaita-icon-theme
-  ];
-
-  propagatedBuildInputs = with python3Packages; [
-    pygobject3
-    pycairo
-    pypdf2
-  ];
-
-  preFixup = ''
-    gappsWrapperArgs+=(--prefix XDG_DATA_DIRS : "${shared-mime-info}/share")
-  '';
-
-  doCheck = false; # no tests
-
-  meta = with stdenv.lib; {
-    homepage = https://sourceforge.net/p/pdfshuffler/wiki/Home;
-    description = "Merge or split pdf documents and rotate, crop and rearrange their pages";
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ mic92 ];
-    license = licenses.gpl3;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dc7477ba3e1f..e3f6f5f32253 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4760,8 +4760,6 @@ with pkgs;
     inherit (pythonPackages) pillow;
   };
 
-  pdfshuffler = callPackage ../applications/misc/pdfshuffler { };
-
   briss = callPackage ../tools/graphics/briss { };
 
   brickd = callPackage ../servers/brickd {
