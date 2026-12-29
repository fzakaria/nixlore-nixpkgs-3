From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vkd3d-proton: fix header race in build
Date: Tue, 29 Dec 2026 03:43:50 +0000
Message-ID: <608793.patch.dc5f2401a905@nixpkgs.nixlore.dev>
In-Reply-To: <608793@nixpkgs.nixlore.dev>
References: <608793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608793/commits/dc5f2401a9051ba0a85889831e8b1144f62247a0
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../vk/vkd3d-proton/fix-header-race.patch     | 21 +++++++++++++++++++
 pkgs/by-name/vk/vkd3d-proton/package.nix      |  3 +++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/by-name/vk/vkd3d-proton/fix-header-race.patch

diff --git a/pkgs/by-name/vk/vkd3d-proton/fix-header-race.patch b/pkgs/by-name/vk/vkd3d-proton/fix-header-race.patch
new file mode 100644
index 000000000000..c876b6f191d7
--- /dev/null
+++ b/pkgs/by-name/vk/vkd3d-proton/fix-header-race.patch
@@ -0,0 +1,21 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Rafael Ieda <git@ieda.me>
+Date: Mon, 28 Dec 2026 23:57:58 -0300
+Subject: [PATCH] meson: Fix race between copying headers and compiling d3d12.
+
+Signed-off-by: Rafael Ieda <git@ieda.me>
+---
+ libs/vkd3d-common/meson.build | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/libs/vkd3d-common/meson.build b/libs/vkd3d-common/meson.build
+index c3c22abf..6939498d 100644
+--- a/libs/vkd3d-common/meson.build
++++ b/libs/vkd3d-common/meson.build
+@@ -13,5 +13,6 @@ vkd3d_common_lib = static_library('vkd3d_common', vkd3d_common_src, vkd3d_header
+   dependencies        : vkd3d_extra_libs)
+ 
+ vkd3d_common_dep = declare_dependency(
++  sources             : vkd3d_header_files,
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
