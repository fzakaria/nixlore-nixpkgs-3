From: "Kirill Boltaev" <aske@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vbam: add wxWidgets GUI
Date: Sat, 28 Dec 2019 17:06:55 +0000
Message-ID: <76617.patch.ec36525c4ca1@nixpkgs.nixlore.dev>
In-Reply-To: <76617@nixpkgs.nixlore.dev>
References: <76617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76617/commits/ec36525c4ca179260a36bd237336bacd91794acb
X-GitHub-Login: aske
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With a working GBA link!
---
 pkgs/misc/emulators/vbam/default.nix              | 15 +++++++++++----
 .../misc/emulators/vbam/wx-cmake-fix-prefix.patch | 15 +++++++++++++++
 pkgs/top-level/all-packages.nix                   |  4 ++++
 3 files changed, 30 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/misc/emulators/vbam/wx-cmake-fix-prefix.patch

diff --git a/pkgs/misc/emulators/vbam/default.nix b/pkgs/misc/emulators/vbam/default.nix
index 64924895ab6d..32409be286ea 100644
--- a/pkgs/misc/emulators/vbam/default.nix
+++ b/pkgs/misc/emulators/vbam/default.nix
@@ -12,6 +12,9 @@
 , sfml
 , zip
 , zlib
+, enableWx ? false
+, gtk2
+, wxGTK
 }:
 
 stdenv.mkDerivation rec {
@@ -24,6 +27,8 @@ stdenv.mkDerivation rec {
     sha256 = "079cn76sif5jzdl5xpa4rv6iyx4z3xp9fv2nzdbxqgdwi8dh0dr8";
   };
 
+  patches = lib.optionals enableWx [ ./wx-cmake-fix-prefix.patch ];
+
   nativeBuildInputs = [ cmake pkgconfig ];
 
   buildInputs = [
@@ -36,16 +41,18 @@ stdenv.mkDerivation rec {
     sfml
     zip
     zlib
-  ];
+  ] ++ lib.optionals enableWx [ gtk2 wxGTK ];
 
   cmakeFlags = [
     "-DCMAKE_BUILD_TYPE='Release'"
     "-DENABLE_FFMPEG='true'"
     "-DENABLE_LINK='true'"
     "-DSYSCONFDIR=etc"
-    "-DENABLE_WX='false'"
-    "-DENABLE_SDL='true'"
-  ];
+  ] ++ (if !enableWx
+        then [ "-DENABLE_WX='false'"
+               "-DENABLE_SDL='true'"
+             ]
+        else [ "-DENABLE_WX='true'" ]);
 
   meta =  with lib; {
     description = "A merge of the original Visual Boy Advance forks";
diff --git a/pkgs/misc/emulators/vbam/wx-cmake-fix-prefix.patch b/pkgs/misc/emulators/vbam/wx-cmake-fix-prefix.patch
new file mode 100644
index 000000000000..724afacf5ac2
--- /dev/null
+++ b/pkgs/misc/emulators/vbam/wx-cmake-fix-prefix.patch
@@ -0,0 +1,15 @@
+diff --git a/src/wx/CMakeLists.txt b/src/wx/CMakeLists.txt
+index 82c7942..4997859 100644
+--- a/src/wx/CMakeLists.txt
++++ b/src/wx/CMakeLists.txt
+@@ -208,10 +208,6 @@ else()
+     #    set(CMAKE_CXX_LINK_EXECUTABLE "${CMAKE_CXX_LINK_EXECUTABLE} -luuid -lwinspool")
+     #endif()
+ 
+-    if(CMAKE_PREFIX_PATH)
+-        set(wxWidgets_CONFIG_OPTIONS "--prefix=${CMAKE_PREFIX_PATH}")
+-    endif()
+-
+     set(wxWidgets_USE_UNICODE ON)
+ 
+     # Check for gtk4 then gtk3 packages first, some dists like arch rename the
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cd59fa7bbd24..a03f2c6c336a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25272,6 +25272,10 @@ in
   vbam = callPackage ../misc/emulators/vbam {
     ffmpeg = ffmpeg_4;
   };
+  vbam-wx = vbam.override {
+    enableWx = true;
+    wxGTK = wxGTK31;
+  };
 
   vice = callPackage ../misc/emulators/vice {
     giflib = giflib_4_1;
