From: "laMudri" <lamudri@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ibus-table-with-plugins: init at 1.9.11
Date: Wed, 13 Apr 2016 23:21:47 +0000
Message-ID: <14672.patch.ad0ad4c2ec12@nixpkgs.nixlore.dev>
In-Reply-To: <14672@nixpkgs.nixlore.dev>
References: <14672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14672/commits/ad0ad4c2ec12cf90f2a6b1d70708edf221df794b
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ibus-engines/ibus-table/wrapper.nix       | 33 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/tools/inputmethods/ibus-engines/ibus-table/wrapper.nix

diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-table/wrapper.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-table/wrapper.nix
new file mode 100644
index 000000000000..0effd9997464
--- /dev/null
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-table/wrapper.nix
@@ -0,0 +1,33 @@
+{ stdenv, buildEnv, ibus-table }:
+
+# Intended usage:
+# Add something like the following in /etc/nixos/configuration.nix:
+# i18n.inputMethod = {
+#   enabled = "ibus";
+#   ibus.engines = with pkgs.ibus-engines; [
+#     (table-with-plugins [ table-others ])
+#   ];
+# };
+
+plugins:
+
+stdenv.lib.overrideDerivation ibus-table (self: {
+  name = "ibus-table-with-plugins-" + self.version;
+
+  paths = plugins;
+
+  postInstall = ''
+    for plugin in $paths
+    do
+      for t in $plugin/share/ibus-table/tables/*
+      do
+        ln -s "$t" "$out/share/ibus-table/tables"
+      done
+
+      for i in $plugin/share/ibus-table/icons/*
+      do
+        ln -s "$i" "$out/share/ibus-table/icons"
+      done
+    done
+  '';
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b54fb2f892d0..9f86e0a21873 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1078,6 +1078,10 @@ in
       inherit (gnome3) dconf;
     };
 
+    table-with-plugins = callPackage ../tools/inputmethods/ibus-engines/ibus-table/wrapper.nix {
+      ibus-table = ibus-engines.table;
+    };
+
     table-others = callPackage ../tools/inputmethods/ibus-engines/ibus-table-others {
       ibus-table = ibus-engines.table;
     };
