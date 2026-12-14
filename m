From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/19] phosh: expose plugin icon path as pkg-config variable
Date: Mon, 14 Dec 2026 21:29:05 +0000
Message-ID: <602501.patch.00418b077515@nixpkgs.nixlore.dev>
In-Reply-To: <602501@nixpkgs.nixlore.dev>
References: <602501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602501/commits/00418b0775152a5b9cdf61137d3646561b0ac75d
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/ph/phosh/package.nix                 |  4 ++++
 pkgs/by-name/ph/phosh/phosh-plugin-icon-dir.patch | 12 ++++++++++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/by-name/ph/phosh/phosh-plugin-icon-dir.patch

diff --git a/pkgs/by-name/ph/phosh/package.nix b/pkgs/by-name/ph/phosh/package.nix
index 3124b4679f0a..ab4e3bfd2c76 100644
--- a/pkgs/by-name/ph/phosh/package.nix
+++ b/pkgs/by-name/ph/phosh/package.nix
@@ -85,6 +85,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-C2vnZYaR7i3z+IRRuYD8XK9D0i2oEQF9P/gU+pJJ4/c=";
   };
 
+  patches = [
+    ./phosh-plugin-icon-dir.patch
+  ];
+
   outputs = [
     "out"
     "dev"
diff --git a/pkgs/by-name/ph/phosh/phosh-plugin-icon-dir.patch b/pkgs/by-name/ph/phosh/phosh-plugin-icon-dir.patch
new file mode 100644
index 000000000000..2e3534fe4ed8
--- /dev/null
+++ b/pkgs/by-name/ph/phosh/phosh-plugin-icon-dir.patch
@@ -0,0 +1,12 @@
+diff --git a/plugins/meson.build b/plugins/meson.build
+index afec5e99..f2800660 100644
+--- a/plugins/meson.build
++++ b/plugins/meson.build
+@@ -49,6 +49,7 @@ pkgconfig.generate(
+     'quick_setting_plugins_dir=@0@'.format(plugins_dir),
+     'quick_setting_prefs_dir=@0@'.format(plugin_prefs_dir),
+     'status_icons_plugins_dir=@0@'.format(plugins_dir),
++    'phosh_plugin_icon_dir=@0@'.format(phosh_plugin_icon_dir),
+   ],
+   subdirs: phosh_plugin_header_subdir,
+   version: meson.project_version(),
