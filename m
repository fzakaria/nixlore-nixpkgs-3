From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] stage: add headless config
Date: Thu, 26 Apr 2018 22:58:21 +0000
Message-ID: <39580.patch.69a2a5e1b817@nixpkgs.nixlore.dev>
In-Reply-To: <39580@nixpkgs.nixlore.dev>
References: <39580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39580/commits/69a2a5e1b81750afd14be7ad19d4e7e8f2db9d81
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be solved by something like the module system, but for now
I am just implementing this as an example.
---
 pkgs/top-level/options.nix   | 128 +++++++++++++++++++++++++++++++++++
 pkgs/top-level/stage.nix     |  13 ++--
 pkgs/top-level/use-flags.nix | 128 -----------------------------------
 3 files changed, 137 insertions(+), 132 deletions(-)
 create mode 100644 pkgs/top-level/options.nix
 delete mode 100644 pkgs/top-level/use-flags.nix

diff --git a/pkgs/top-level/options.nix b/pkgs/top-level/options.nix
new file mode 100644
index 000000000000..3edca63c30be
--- /dev/null
+++ b/pkgs/top-level/options.nix
@@ -0,0 +1,128 @@
+{lib, stdenv}:
+
+with lib;
+
+# Define some user flags. Note that none of these should be mutually
+# exclusive. For instance enabling X11 should not imply that Wayland
+# is disabled.
+
+{
+
+  lang = mkOption {
+    default = "en";
+    type = types.string;
+    description = ''
+
+      The target language to compile packages with support for.
+
+    '';
+  };
+
+  withX11 = mkOption {
+    default = stdenv.isLinux; # also BSDs?
+    type = types.bool;
+    description = ''
+
+      Whether to compile packages with support for the X Window System.
+
+    '';
+  };
+
+  withWayland = mkOption {
+    default = stdenv.isLinux; # also BSDs?
+    type = types.bool;
+    description = ''
+
+      Whether to compile packages with support for the Wayland window system.
+
+    '';
+  };
+
+  withAlsa = mkOption {
+    default = stdenv.isLinux;
+    type = types.bool;
+    description = ''
+
+      Whether to compile packages with support for the ALSA sound system.
+
+    '';
+  };
+
+  withPulseAudio = mkOption {
+    default = stdenv.isLinux;
+    type = types.bool;
+    description = ''
+
+      Whether to compile packages with support for the PulseAudio sound system.
+
+    '';
+  };
+
+  withJack = mkOption {
+    default = false;
+    type = types.bool;
+    description = ''
+
+      Whether to compile packages with support for the JACK sound system
+
+    '';
+  };
+
+  withQt = mkOption {
+    default = true;
+    type = types.bool;
+    description = ''
+
+      Whether to compile packages with support for the Qt graphical toolkit
+
+    '';
+  };
+
+  withGTK = mkOption {
+    default = false;
+    type = types.bool;
+    description = ''
+
+      Whether to compile packages with support for the GTK graphical toolkit
+
+    '';
+  };
+
+  withApple = mkOption {
+    default = stdenv.isDarwin;
+    type = types.bool;
+    description = ''
+
+      Whether to compile packages with Apple's proprietary frameworks.
+
+      Note that this only supports macOS currently.
+
+    '';
+  };
+
+  withSystemd = mkOption {
+    default = stdenv.isLinux;
+    type = types.bool;
+    description = ''
+
+      Whether to compile packages with support for the Systemd init system.
+
+      Note that this specifically means compiling packages with the
+      /Systemd/ libraries. Unit files should always be included in
+      packages.
+
+    '';
+  };
+
+  allowUnfree = mkOption {
+    default = false;
+    type = types.bool;
+    description = ''
+
+      Whether to support unfree software. This includes everything not
+      considered free software by the Free Software Foundation.
+
+    '';
+  };
+
+}
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index cb83473b0b6b..b84fbaa7ab5f 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -118,9 +118,14 @@ let
 
   # Allow users to specify global use flags that are applied in all
   # packages.
-  useFlags = self: super:
-    lib.mapAttrs (name: option: config.${name} or option.default)
-                 (import ./use-flags.nix { inherit (self) lib stdenv; });
+  options = self: super:
+    let config' = (config // (if (config.headless or false)
+                              then { withGTK = false; withX11 = false;
+                                     withAlsa = false; withPulseAudio = false;
+                                     withJack = false; withWayland = false; }
+                              else {}));
+    in lib.mapAttrs (name: option: config'.${name} or option.default)
+              (import ./options.nix { inherit (self) lib stdenv; });
 
   # The complete chain of package set builders, applied from top to bottom.
   # stdenvOverlays must be last as it brings package forward from the
@@ -131,7 +136,7 @@ let
     stdenvAdapters
     trivialBuilders
     splice
-    useFlags
+    options
     allPackages
     aliases
     configOverrides
diff --git a/pkgs/top-level/use-flags.nix b/pkgs/top-level/use-flags.nix
deleted file mode 100644
index 985df654b607..000000000000
--- a/pkgs/top-level/use-flags.nix
+++ /dev/null
@@ -1,128 +0,0 @@
-{lib, stdenv}:
-
-with lib;
-
-# Define some user flags. Note that none of these should be mutually
-# exclusive. For instance enabling X11 should not imply that Wayland
-# is disabled.
-
-{
-
-  lang = mkOption {
-    default = "en";
-    type = types.string;
-    description = ''
-
-      The target language to compile packages with support for.
-
-    '';
-  };
-
-  withX11 = mkOption {
-    default = stdenv.isLinux || stdenv.isBSD;
-    type = types.bool;
-    description = ''
-
-      Whether to compile packages with support for the X Window System.
-
-    '';
-  };
-
-  withWayland = mkOption {
-    default = stdenv.isLinux || stdenv.isBSD;
-    type = types.bool;
-    description = ''
-
-      Whether to compile packages with support for the Wayland window system.
-
-    '';
-  };
-
-  withAlsa = mkOption {
-    default = stdenv.isLinux;
-    type = types.bool;
-    description = ''
-
-      Whether to compile packages with support for the ALSA sound system.
-
-    '';
-  };
-
-  withPulseAudio = mkOption {
-    default = stdenv.isLinux;
-    type = types.bool;
-    description = ''
-
-      Whether to compile packages with support for the PulseAudio sound system.
-
-    '';
-  };
-
-  withJack = mkOption {
-    default = false;
-    type = types.bool;
-    description = ''
-
-      Whether to compile packages with support for the JACK sound system
-
-    '';
-  };
-
-  withQt = mkOption {
-    default = true;
-    type = types.bool;
-    description = ''
-
-      Whether to compile packages with support for the Qt graphical toolkit
-
-    '';
-  };
-
-  withGTK = mkOption {
-    default = false;
-    type = types.bool;
-    description = ''
-
-      Whether to compile packages with support for the GTK graphical toolkit
-
-    '';
-  };
-
-  withApple = mkOption {
-    default = stdenv.isDarwin;
-    type = types.bool;
-    description = ''
-
-      Whether to compile packages with Apple's proprietary frameworks.
-
-      Note that this only supports macOS currently.
-
-    '';
-  };
-
-  withSystemd = mkOption {
-    default = stdenv.isLinux;
-    type = types.bool;
-    description = ''
-
-      Whether to compile packages with support for the Systemd init system.
-
-      Note that this specifically means compiling packages with the
-      /Systemd/ libraries. Unit files should always be included in
-      packages.
-
-    '';
-  };
-
-  allowUnfree = mkOption {
-    default = false;
-    type = types.bool;
-    description = ''
-
-      Whether to support unfree software. This includes everything not
-      considered free software by the Free Software Foundation.
-
-    '';
-  };
-
-}
