From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] kicad: replace with3DPackages option with an override
Date: Mon, 11 Mar 2019 21:22:07 +0000
Message-ID: <57452.patch.9ba406ff1c5f@nixpkgs.nixlore.dev>
In-Reply-To: <57452@nixpkgs.nixlore.dev>
References: <57452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57452/commits/9ba406ff1c5f2621f3baf44e2bad32c1e251412f
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/electronics/kicad/default.nix | 6 ++----
 pkgs/top-level/all-packages.nix                         | 2 +-
 2 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
index de47589aef80..fa4fce267345 100644
--- a/pkgs/applications/science/electronics/kicad/default.nix
+++ b/pkgs/applications/science/electronics/kicad/default.nix
@@ -5,7 +5,7 @@
 , oceSupport ? true, opencascade
 , ngspiceSupport ? true, libngspice
 , swig, python, pythonPackages
-, lndir, with3DPackages ? false
+, lndir
 }:
 
 assert ngspiceSupport -> libngspice != null;
@@ -93,9 +93,7 @@ in stdenv.mkDerivation rec {
     };
   };
 
-  modules = with passthru;
-    [ i18n symbols footprints templates ]
-    ++ optional with3DPackages packages3d;
+  modules = with passthru; [ i18n symbols footprints templates ];
 
   postInstall = ''
     mkdir -p $out/share
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6dc2f333519a..363717aa411a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22031,7 +22031,7 @@ in
     wxGTK = wxGTK30;
     boost = boost160;
   };
-  kicad-with-packages3d = kicad.override { with3DPackages = true; };
+  kicad-with-packages3d = kicad.overrideAttrs (old: { modules = old.modules ++ [ old.passthru.packages3d ]; });
 
   kicad-unstable = python.pkgs.callPackage ../applications/science/electronics/kicad/unstable.nix {
     wxGTK = wxGTK30;
