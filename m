From: "jeaye" <contact@jeaye.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] color_coded: init at 2017-10-30
Date: Tue, 26 Dec 2017 00:10:32 +0000
Message-ID: <33060.patch.2819db452f93@nixpkgs.nixlore.dev>
In-Reply-To: <33060@nixpkgs.nixlore.dev>
References: <33060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33060/commits/2819db452f93ada6dee0cbbeb9a8137113ad14d8
X-GitHub-Login: jeaye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/default.nix             | 29 +++++++++++++++++++
 pkgs/misc/vim-plugins/vim-plugin-names        |  1 +
 .../vim2nix/additional-nix-code/color_coded   | 18 ++++++++++++
 3 files changed, 48 insertions(+)
 create mode 100644 pkgs/misc/vim-plugins/vim2nix/additional-nix-code/color_coded

diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
index 163a1a986760..87f648d27a04 100644
--- a/pkgs/misc/vim-plugins/default.nix
+++ b/pkgs/misc/vim-plugins/default.nix
@@ -4,6 +4,7 @@
 , xkb_switch, rustracerd, fzf, skim
 , python3, boost, icu, ncurses
 , ycmd, makeWrapper, rake
+, lua51Packages, zlib, llvm_39
 , pythonPackages, python3Packages
 , substituteAll
 , languagetool
@@ -1427,6 +1428,34 @@ rec {
 
   };
 
+  color_coded = buildVimPluginFrom2Nix { # created by nix#NixDerivation
+    name = "color_coded-2017-10-30";
+    src = fetchgit {
+      url = "https://github.com/jeaye/color_coded";
+      rev = "b450a19bdaaced760ad4c78558043d77bf3ed902";
+      sha256 = "1sq68c2hx4q95ibdxkywbdksc6lcmmb206acy0704957m8sc8n1f";
+    };
+    dependencies = [];
+    nativeBuildInputs = [ cmake ];
+    buildInputs = [
+      lua51Packages.lua
+      ncurses
+      zlib
+      llvm_39
+    ];
+    buildPhase = ''
+      patchShebangs .
+      sed -i "s/add_dependencies(\S\+ \S\+_track_api)//" CMakeLists.txt
+
+      cmake -DDOWNLOAD_CLANG=0 \
+            -DLLVM_CONFIG=${llvm_39}/bin/llvm-config -DLLVM_ROOT_DIR=${llvm_39}\
+            -DCLANG_LIBRARY_DIRS=${llvmPackages.clang.cc}/lib \
+            -DCLANG_INCLUDE_DIRS=${llvmPackages.clang.cc}/include \
+            .
+      make
+    '';
+  };
+
   vim-buffergator = buildVimPluginFrom2Nix { # created by nix#NixDerivation
     name = "vim-buffergator-2017-02-05";
     src = fetchgit {
diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
index fcc4fcaa76f4..a20f5a23286e 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -79,6 +79,7 @@
 "github:JazzCore/ctrlp-cmatcher"
 "github:jceb/vim-hier"
 "github:jceb/vim-orgmode"
+"github:jeaye/color_coded"
 "github:jeetsukumaran/vim-buffergator"
 "github:jgdavey/tslime.vim"
 "github:jhradilek/vim-docbk"
diff --git a/pkgs/misc/vim-plugins/vim2nix/additional-nix-code/color_coded b/pkgs/misc/vim-plugins/vim2nix/additional-nix-code/color_coded
new file mode 100644
index 000000000000..ff51f8058e5f
--- /dev/null
+++ b/pkgs/misc/vim-plugins/vim2nix/additional-nix-code/color_coded
@@ -0,0 +1,18 @@
+    buildInputs = [
+      lua51Packages.lua
+      ncurses
+      zlib
+      llvm_39
+    ];
+    nativeBuildInputs = [ cmake ];
+    buildPhase = ''
+      patchShebangs .
+      sed -i "s/add_dependencies(\S\+ \S\+_track_api)//" CMakeLists.txt
+
+      cmake -DDOWNLOAD_CLANG=0 \
+            -DLLVM_CONFIG=${llvm_39}/bin/llvm-config -DLLVM_ROOT_DIR=${llvm_39}\
+            -DCLANG_LIBRARY_DIRS=${llvmPackages.clang.cc}/lib \
+            -DCLANG_INCLUDE_DIRS=${llvmPackages.clang.cc}/include \
+            .
+      make
+    '';
