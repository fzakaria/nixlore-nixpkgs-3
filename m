From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vkd3d-proton: fix header race in build
Date: Tue, 29 Dec 2026 03:43:50 +0000
Message-ID: <608793.patch.4804caabb037@nixpkgs.nixlore.dev>
In-Reply-To: <608793@nixpkgs.nixlore.dev>
References: <608793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608793/commits/4804caabb037fdb02efed02aba90ce9d198eca9b
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../vk/vkd3d-proton/fix-header-race.patch     | 48 +++++++++++++++++++
 pkgs/by-name/vk/vkd3d-proton/package.nix      |  3 ++
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/vk/vkd3d-proton/fix-header-race.patch

diff --git a/pkgs/by-name/vk/vkd3d-proton/fix-header-race.patch b/pkgs/by-name/vk/vkd3d-proton/fix-header-race.patch
new file mode 100644
index 000000000000..57c37565389d
--- /dev/null
+++ b/pkgs/by-name/vk/vkd3d-proton/fix-header-race.patch
@@ -0,0 +1,48 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Rafael Ieda <git@ieda.me>
+Date: Mon, 28 Dec 2026 23:57:58 -0300
+Subject: [PATCH] meson: Fix race between copying headers and compiling d3d12.
+
+Signed-off-by: Rafael Ieda <git@ieda.me>
+---
+ include/meson.build           | 3 ++-
+ libs/vkd3d-common/meson.build | 3 ++-
+ 2 files changed, 4 insertions(+), 2 deletions(-)
+
+diff --git a/include/meson.build b/include/meson.build
+index 811111df..0ad5d9c8 100644
+--- a/include/meson.build
++++ b/include/meson.build
+@@ -23,13 +23,14 @@ vkd3d_idl = [
+ # each idl file in a loop generating and installing
+ # them to avoid calling process() twice
+ vkd3d_header_files = []
++vkd3d_installed_header_files = []
+ foreach idl_file : vkd3d_idl
+   header_file = idl_generator.process(idl_file)
+   vkd3d_header_files += header_file
+ 
+   if vkd3d_platform == 'linux' or vkd3d_platform == 'android'
+     header_name = idl_file.split('.')[0] + '.h'
+-    custom_target('install_' + header_name,
++    vkd3d_installed_header_files += custom_target('install_' + header_name,
+         input : header_file,
+         output : header_name,
+         command : ['cp', '@INPUT@', '@OUTPUT@'],
+diff --git a/libs/vkd3d-common/meson.build b/libs/vkd3d-common/meson.build
+index c3c22abf..49ca1ec6 100644
+--- a/libs/vkd3d-common/meson.build
++++ b/libs/vkd3d-common/meson.build
+@@ -8,10 +8,11 @@ vkd3d_common_src = [
+   'platform.c',
+ ]
+ 
+-vkd3d_common_lib = static_library('vkd3d_common', vkd3d_common_src, vkd3d_header_files,
++vkd3d_common_lib = static_library('vkd3d_common', vkd3d_common_src, vkd3d_header_files, vkd3d_installed_header_files,
+   include_directories : vkd3d_private_includes,
+   dependencies        : vkd3d_extra_libs)
+ 
+ vkd3d_common_dep = declare_dependency(
++  sources             : vkd3d_installed_header_files,
+   link_with           : vkd3d_common_lib,
+   include_directories : [ vkd3d_public_includes, vkd3d_common_lib.private_dir_include() ])
diff --git a/pkgs/by-name/vk/vkd3d-proton/package.nix b/pkgs/by-name/vk/vkd3d-proton/package.nix
index 2fe778efb1c2..61d0745ee27b 100644
--- a/pkgs/by-name/vk/vkd3d-proton/package.nix
+++ b/pkgs/by-name/vk/vkd3d-proton/package.nix
@@ -40,6 +40,9 @@ let
 
       mesonBuildType = "release";
 
+      # Fix header race in build, https://github.com/HansKristian-Work/vkd3d-proton/pull/3605
+      patches = [ ./fix-header-race.patch ];
+
       postPatch = ''
         substituteInPlace meson.build \
           --replace-fail "vkd3d_build = vcs_tag(" \
