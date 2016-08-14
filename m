From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx-engines.table-other: fix build for cmake 3.6
Date: Sun, 14 Aug 2016 12:11:26 +0000
Message-ID: <17729.patch.b2dc2f697802@nixpkgs.nixlore.dev>
In-Reply-To: <17729@nixpkgs.nixlore.dev>
References: <17729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17729/commits/b2dc2f6978025f62decd212f8abe713f418b15c9
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fcitx-engines/fcitx-table-other/default.nix  |  5 ++++-
 .../fcitx-table-other/make-dir.patch             | 16 ++++++++++++++++
 2 files changed, 20 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/tools/inputmethods/fcitx-engines/fcitx-table-other/make-dir.patch

diff --git a/pkgs/tools/inputmethods/fcitx-engines/fcitx-table-other/default.nix b/pkgs/tools/inputmethods/fcitx-engines/fcitx-table-other/default.nix
index 40ef0b33aea4..bfdaa61fb4d8 100644
--- a/pkgs/tools/inputmethods/fcitx-engines/fcitx-table-other/default.nix
+++ b/pkgs/tools/inputmethods/fcitx-engines/fcitx-table-other/default.nix
@@ -5,12 +5,15 @@ stdenv.mkDerivation rec {
   version = "0.2.3";
 
   src = fetchurl {
-    url = "http://download.fcitx-im.org/fcitx-table-other/${name}.tar.xz";
+    url    = "http://download.fcitx-im.org/fcitx-table-other/${name}.tar.xz";
     sha256 = "12fqbsjrpx5pndx2jf7fksrlp01a4yxz62h2vpxrbkpk73ljly4v";
   };
 
   buildInputs = [ cmake fcitx gettext ];
 
+  # https://github.com/fcitx/fcitx-table-other/pull/2
+  patches = [ ./make-dir.patch ];
+
   preInstall = ''
    substituteInPlace tables/cmake_install.cmake \
       --replace ${fcitx} $out
diff --git a/pkgs/tools/inputmethods/fcitx-engines/fcitx-table-other/make-dir.patch b/pkgs/tools/inputmethods/fcitx-engines/fcitx-table-other/make-dir.patch
new file mode 100644
index 000000000000..c4d790470c78
--- /dev/null
+++ b/pkgs/tools/inputmethods/fcitx-engines/fcitx-table-other/make-dir.patch
@@ -0,0 +1,16 @@
+diff --git a/tables/CMakeLists.txt b/tables/CMakeLists.txt
+index 1f501ba..68d8c51 100644
+--- a/tables/CMakeLists.txt
++++ b/tables/CMakeLists.txt
+@@ -50,8 +50,11 @@ set(CONF_FILE)
+ foreach(table ${TABLE_NAMES})
+   fcitx_translate_add_apply_source("${table}.conf.in"
+     "${CMAKE_CURRENT_BINARY_DIR}/${table}.conf")
++  get_filename_component(out_dir
++    "${CMAKE_CURRENT_BINARY_DIR}/${table}.mb" PATH)
+   add_custom_command(OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/${table}.mb"
+     DEPENDS "${table}.txt" "${TXT2MB}"
++    COMMAND "${CMAKE_COMMAND}" -E make_directory "${out_dir}"
+     COMMAND "${TXT2MB}" ARGS "${CMAKE_CURRENT_SOURCE_DIR}/${table}.txt"
+     "${CMAKE_CURRENT_BINARY_DIR}/${table}.mb")
+   set(MB_FILE ${MB_FILE} "${CMAKE_CURRENT_BINARY_DIR}/${table}.mb")
