From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kicad: move toPythonModule back to python-packages
Date: Tue, 26 May 2020 08:18:03 +0000
Message-ID: <88923.patch.21a4efd20d13@nixpkgs.nixlore.dev>
In-Reply-To: <88923@nixpkgs.nixlore.dev>
References: <88923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88923/commits/21a4efd20d131ee09b0d73b38247ca4efa048941
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/science/electronics/kicad/default.nix |  2 --
 pkgs/top-level/python-packages.nix                     | 10 +++++++---
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
index 921ba9e90860..0b3f0ea92fcd 100644
--- a/pkgs/applications/science/electronics/kicad/default.nix
+++ b/pkgs/applications/science/electronics/kicad/default.nix
@@ -39,8 +39,6 @@ in
 stdenv.mkDerivation rec {
 
   passthru.libraries = callPackages ./libraries.nix versionConfig.libVersion;
-  # a link to this exists as python3.pkgs.[kicad|kicad-unstable]
-  passthru.py = python.pkgs.toPythonModule base;
   base = callPackage ./base.nix {
     inherit versions stable baseName;
     inherit wxGTK python wxPython;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dd4526286345..f466f2ddaefb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3181,9 +3181,13 @@ in {
 
   jsonwatch = callPackage ../development/python-modules/jsonwatch { };
 
-  # kicad's built with python3 only
-  kicad = disabledIf isPy27 pkgs.kicad.py;
-  kicad-unstable = disabledIf isPy27 pkgs.kicad-unstable.py;
+  kicad = disabledIf isPy27 (toPythonModule (pkgs.kicad.override {
+    python3 = python;
+  }).src);
+  kicad-unstable = disabledIf isPy27
+    (toPythonModule (pkgs.kicad-unstable.override {
+      python3 = python;
+    }).src);
 
   latexcodec = callPackage ../development/python-modules/latexcodec {};
 
