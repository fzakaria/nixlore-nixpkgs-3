From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fuse3: use /etc/fuse.conf for configuration (#59043)
Date: Mon, 08 Apr 2019 09:38:37 +0000
Message-ID: <59166.patch.a738e68c96e1@nixpkgs.nixlore.dev>
In-Reply-To: <59166@nixpkgs.nixlore.dev>
References: <59166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59166/commits/a738e68c96e1abe64215810dcffb9a276aadddcb
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don’t want the config file to be read only and in the Nix store.

(cherry picked from commit 55415596357697958d3cc79931b3ebbb334e9266)
Reason: Backport a trivial fix for #59021.
---
 pkgs/os-specific/linux/fuse/fuse3-install.patch | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/os-specific/linux/fuse/fuse3-install.patch b/pkgs/os-specific/linux/fuse/fuse3-install.patch
index 320c328cbd92..6f938536974a 100644
--- a/pkgs/os-specific/linux/fuse/fuse3-install.patch
+++ b/pkgs/os-specific/linux/fuse/fuse3-install.patch
@@ -32,3 +32,13 @@
 -fi
 -
 -
+diff --git a/util/meson.build b/util/meson.build
+index aa0e734..06d4378 100644
+--- a/util/meson.build
++++ b/util/meson.build
+@@ -1,4 +1,4 @@
+-fuseconf_path = join_paths(get_option('prefix'), get_option('sysconfdir'), 'fuse.conf')
++fuseconf_path = join_paths('/', get_option('sysconfdir'), 'fuse.conf')
+ 
+ executable('fusermount3', ['fusermount.c', '../lib/mount_util.c'],
+            include_directories: include_dirs,
