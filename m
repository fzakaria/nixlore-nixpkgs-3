From: "Ricardo M. Correia" <rcorreia@wizy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] wrapFirefox: Rename to wrapBrowser and split out Firefox-specific defaults
Date: Thu, 20 Feb 2014 14:46:41 +0000
Message-ID: <1798.patch.c4fbd8e60bbb@nixpkgs.nixlore.dev>
In-Reply-To: <1798@nixpkgs.nixlore.dev>
References: <1798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1798/commits/c4fbd8e60bbbfd5c02824cbd79a7c0495c0a88cc
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ricardo M. Correia <rcorreia@wizy.org>
---
 .../browsers/browser-wrapper/wrapper.nix      | 60 +++++++++++++++++++
 .../networking/browsers/firefox/wrapper.nix   | 60 -------------------
 pkgs/top-level/all-packages.nix               |  8 ++-
 3 files changed, 67 insertions(+), 61 deletions(-)
 create mode 100644 pkgs/applications/networking/browsers/browser-wrapper/wrapper.nix
 delete mode 100644 pkgs/applications/networking/browsers/firefox/wrapper.nix

diff --git a/pkgs/applications/networking/browsers/browser-wrapper/wrapper.nix b/pkgs/applications/networking/browsers/browser-wrapper/wrapper.nix
new file mode 100644
index 000000000000..6a00dfcd8c19
--- /dev/null
+++ b/pkgs/applications/networking/browsers/browser-wrapper/wrapper.nix
@@ -0,0 +1,60 @@
+{ stdenv, lib, browser, makeDesktopItem, makeWrapper, plugins, libs, gtk_modules
+, browserName, desktopName, nameSuffix, icon
+}:
+
+let p = builtins.parseDrvName browser.name; in
+
+stdenv.mkDerivation {
+  name = "${p.name}-with-plugins-${p.version}";
+
+  desktopItem = makeDesktopItem {
+    name = browserName;
+    exec = browserName + " %U";
+    icon = icon;
+    comment = "";
+    desktopName = desktopName;
+    genericName = "Web Browser";
+    categories = "Application;Network;WebBrowser;";
+  };
+
+  buildInputs = [makeWrapper];
+
+  buildCommand = ''
+    if [ ! -x "${browser}/bin/${browserName}" ]
+    then
+        echo "cannot find executable file \`${browser}/bin/${browserName}'"
+        exit 1
+    fi
+
+    makeWrapper "${browser}/bin/${browserName}" \
+        "$out/bin/${browserName}${nameSuffix}" \
+        --suffix-each MOZ_PLUGIN_PATH ':' "$plugins" \
+        --suffix-each LD_LIBRARY_PATH ':' "$libs" \
+        --suffix-each GTK_PATH ':' "$gtk_modules" \
+        --suffix-each LD_PRELOAD ':' "$(cat $(filterExisting $(addSuffix /extra-ld-preload $plugins)))" \
+        --prefix-contents PATH ':' "$(filterExisting $(addSuffix /extra-bin-path $plugins))"
+
+    mkdir -p $out/share/applications
+    cp $desktopItem/share/applications/* $out/share/applications
+
+    # For manpages, in case the program supplies them
+    mkdir -p $out/nix-support
+    echo ${browser} > $out/nix-support/propagated-user-env-packages
+  '';
+
+  preferLocalBuild = true;
+
+  # Let each plugin tell us (through its `mozillaPlugin') attribute
+  # where to find the plugin in its tree.
+  plugins = map (x: x + x.mozillaPlugin) plugins;
+  libs = map (x: x + "/lib") libs ++ map (x: x + "/lib64") libs;
+  gtk_modules = map (x: x + x.gtkModule) gtk_modules;
+
+  meta = {
+    description =
+      browser.meta.description
+      + " (with plugins: "
+      + lib.concatStrings (lib.intersperse ", " (map (x: x.name) plugins))
+      + ")";
+  };
+}
diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
deleted file mode 100644
index 6a00dfcd8c19..000000000000
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{ stdenv, lib, browser, makeDesktopItem, makeWrapper, plugins, libs, gtk_modules
-, browserName, desktopName, nameSuffix, icon
-}:
-
-let p = builtins.parseDrvName browser.name; in
-
-stdenv.mkDerivation {
-  name = "${p.name}-with-plugins-${p.version}";
-
-  desktopItem = makeDesktopItem {
-    name = browserName;
-    exec = browserName + " %U";
-    icon = icon;
-    comment = "";
-    desktopName = desktopName;
-    genericName = "Web Browser";
-    categories = "Application;Network;WebBrowser;";
-  };
-
-  buildInputs = [makeWrapper];
-
-  buildCommand = ''
-    if [ ! -x "${browser}/bin/${browserName}" ]
-    then
-        echo "cannot find executable file \`${browser}/bin/${browserName}'"
-        exit 1
-    fi
-
-    makeWrapper "${browser}/bin/${browserName}" \
-        "$out/bin/${browserName}${nameSuffix}" \
-        --suffix-each MOZ_PLUGIN_PATH ':' "$plugins" \
-        --suffix-each LD_LIBRARY_PATH ':' "$libs" \
-        --suffix-each GTK_PATH ':' "$gtk_modules" \
-        --suffix-each LD_PRELOAD ':' "$(cat $(filterExisting $(addSuffix /extra-ld-preload $plugins)))" \
-        --prefix-contents PATH ':' "$(filterExisting $(addSuffix /extra-bin-path $plugins))"
-
-    mkdir -p $out/share/applications
-    cp $desktopItem/share/applications/* $out/share/applications
-
-    # For manpages, in case the program supplies them
-    mkdir -p $out/nix-support
-    echo ${browser} > $out/nix-support/propagated-user-env-packages
-  '';
-
-  preferLocalBuild = true;
-
-  # Let each plugin tell us (through its `mozillaPlugin') attribute
-  # where to find the plugin in its tree.
-  plugins = map (x: x + x.mozillaPlugin) plugins;
-  libs = map (x: x + "/lib") libs ++ map (x: x + "/lib64") libs;
-  gtk_modules = map (x: x + x.gtkModule) gtk_modules;
-
-  meta = {
-    description =
-      browser.meta.description
-      + " (with plugins: "
-      + lib.concatStrings (lib.intersperse ", " (map (x: x.name) plugins))
-      + ")";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 987d94029d0c..b0acc0bf8b8c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9223,12 +9223,18 @@ let
   wrapFirefox =
     { browser, browserName ? "firefox", desktopName ? "Firefox", nameSuffix ? ""
     , icon ? "${browser}/lib/${browser.name}/icons/mozicon128.png" }:
+    wrapBrowser {
+      inherit browser browserName desktopName nameSuffix icon;
+    };
+
+  wrapBrowser =
+    { browser, browserName, desktopName, icon, nameSuffix ? "" }:
     let
       cfg = stdenv.lib.attrByPath [ browserName ] {} config;
       enableAdobeFlash = cfg.enableAdobeFlash or false;
       enableGnash = cfg.enableGnash or false;
     in
-    import ../applications/networking/browsers/firefox/wrapper.nix {
+    import ../applications/networking/browsers/browser-wrapper/wrapper.nix {
       inherit stdenv lib makeWrapper makeDesktopItem browser browserName desktopName nameSuffix icon;
       plugins =
          assert !(enableGnash && enableAdobeFlash);
