From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Add user.packages to list packages to install in the profile.
Date: Sun, 19 Oct 2014 17:51:00 +0000
Message-ID: <4594.patch.1e50b2adebc9@nixpkgs.nixlore.dev>
In-Reply-To: <4594@nixpkgs.nixlore.dev>
References: <4594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4594/commits/1e50b2adebc998327fe9b8d1c18c7eeaa503d2c5
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixup/modules/module-list.nix   |  3 +-
 nixup/modules/user/packages.nix | 56 +++++++++++++++++++++++++++++++++
 2 files changed, 58 insertions(+), 1 deletion(-)
 create mode 100644 nixup/modules/user/packages.nix

diff --git a/nixup/modules/module-list.nix b/nixup/modules/module-list.nix
index e1ff51d9a629..b98d1b386f5a 100644
--- a/nixup/modules/module-list.nix
+++ b/nixup/modules/module-list.nix
@@ -1,5 +1,6 @@
 [ ./user/activation.nix
   ./user/build.nix
+  ./user/packages.nix
   ./user/resourceFiles.nix
   ./nixpkgs.nix
-]
\ No newline at end of file
+]
diff --git a/nixup/modules/user/packages.nix b/nixup/modules/user/packages.nix
new file mode 100644
index 000000000000..247f5b3ee85c
--- /dev/null
+++ b/nixup/modules/user/packages.nix
@@ -0,0 +1,56 @@
+{ config, lib, ... }:
+
+with lib;
+
+let
+  pkgs = config.nixpkgs.pkgs;
+
+  userPath = pkgs.buildEnv {
+    name = "user-path";
+    paths = config.user.packages;
+    pathsToLink = [ "/" ];
+    ignoreCollisions = true;
+    # !!! Hacky, should modularise.
+    postBuild =
+      ''
+        if [ -x $out/bin/update-mime-database -a -w $out/share/mime/packages ]; then
+            XDG_DATA_DIRS=$out/share $out/bin/update-mime-database -V $out/share/mime > /dev/null
+        fi
+
+        if [ -x $out/bin/gtk-update-icon-cache -a -f $out/share/icons/hicolor/index.theme ]; then
+            $out/bin/gtk-update-icon-cache $out/share/icons/hicolor
+        fi
+
+        if [ -x $out/bin/glib-compile-schemas -a -w $out/share/glib-2.0/schemas ]; then
+            $out/bin/glib-compile-schemas $out/share/glib-2.0/schemas
+        fi
+
+        if [ -x $out/bin/update-desktop-database -a -w $out/share/applications ]; then
+            $out/bin/update-desktop-database $out/share/applications
+        fi
+      '';
+  };
+
+in
+
+{
+  options = {
+    user.packages = mkOption {
+      default = [];
+      type = types.listOf types.path;
+      example = literalExample "with config.nixpkgs.pkgs; [ firefox thunderbird ]";
+      description = ''
+        The set of packages that appear in
+        <filename>$HOME/.nixup/profile/sw</filename>.  These packages are
+        are automatically updated every time you rebuild the user profile.
+      '';
+    };
+  };
+
+  config = {
+    user.build.userPath = userPath;
+    user.buildCommands = ''
+      ln -s ${userPath} $out/sw
+    '';
+  };
+}
