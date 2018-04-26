From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] stage.nix: implement "use flags"
Date: Thu, 26 Apr 2018 22:58:20 +0000
Message-ID: <39580.patch.555d0c60949b@nixpkgs.nixlore.dev>
In-Reply-To: <39580@nixpkgs.nixlore.dev>
References: <39580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39580/commits/555d0c60949bc702bf37b41f137c827c4690a74d
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This uses overlays to implement "user flags" for Nixpkgs. Note that
this just allows packages to use these flags. No packages flags are
renamed but that is planned (with backward compatibility). Eventually
I want to generate some manual from the mkOptions but no time right now.

Fixes #12877.
---
 pkgs/top-level/stage.nix     |   7 ++
 pkgs/top-level/use-flags.nix | 128 +++++++++++++++++++++++++++++++++++
 2 files changed, 135 insertions(+)
 create mode 100644 pkgs/top-level/use-flags.nix

diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index de676c5a4210..cb83473b0b6b 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -116,6 +116,12 @@ let
     lib.optionalAttrs allowCustomOverrides
       ((config.packageOverrides or (super: {})) super);
 
+  # Allow users to specify global use flags that are applied in all
+  # packages.
+  useFlags = self: super:
+    lib.mapAttrs (name: option: config.${name} or option.default)
+                 (import ./use-flags.nix { inherit (self) lib stdenv; });
+
   # The complete chain of package set builders, applied from top to bottom.
   # stdenvOverlays must be last as it brings package forward from the
   # previous bootstrapping phases which have already been overlayed.
@@ -125,6 +131,7 @@ let
     stdenvAdapters
     trivialBuilders
     splice
+    useFlags
     allPackages
     aliases
     configOverrides
diff --git a/pkgs/top-level/use-flags.nix b/pkgs/top-level/use-flags.nix
new file mode 100644
index 000000000000..985df654b607
--- /dev/null
+++ b/pkgs/top-level/use-flags.nix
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
+    default = stdenv.isLinux || stdenv.isBSD;
+    type = types.bool;
+    description = ''
+
+      Whether to compile packages with support for the X Window System.
+
+    '';
+  };
+
+  withWayland = mkOption {
+    default = stdenv.isLinux || stdenv.isBSD;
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
