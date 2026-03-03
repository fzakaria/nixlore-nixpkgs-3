From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxconsoletools: rename from linuxConsoleTools, enable strictDeps & structuredAttrs
Date: Tue, 03 Mar 2026 19:06:19 +0000
Message-ID: <496300.patch.68d34925cfbb@nixpkgs.nixlore.dev>
In-Reply-To: <496300@nixpkgs.nixlore.dev>
References: <496300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496300/commits/68d34925cfbb1c41619ec2599bbf5521891ce15b
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rename to lowercase to fit package naming conventions
---
 pkgs/by-name/li/linuxConsoleTools/package.nix | 54 ------------------
 pkgs/by-name/li/linuxconsoletools/package.nix | 57 +++++++++++++++++++
 pkgs/by-name/ov/oversteer/package.nix         |  4 +-
 .../linux/hid-fanatecff/default.nix           |  4 +-
 pkgs/top-level/aliases.nix                    |  1 +
 5 files changed, 62 insertions(+), 58 deletions(-)
 delete mode 100644 pkgs/by-name/li/linuxConsoleTools/package.nix
 create mode 100644 pkgs/by-name/li/linuxconsoletools/package.nix

diff --git a/pkgs/by-name/li/linuxConsoleTools/package.nix b/pkgs/by-name/li/linuxConsoleTools/package.nix
deleted file mode 100644
index 4a88262a699a..000000000000
--- a/pkgs/by-name/li/linuxConsoleTools/package.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  SDL2,
-  udevCheckHook,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "linuxconsoletools";
-  version = "1.8.1";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/linuxconsole/linuxconsoletools-${finalAttrs.version}.tar.bz2";
-    sha256 = "sha256-TaKXRceCt9sY9fN8Sed78WMSHdN2Hi/HY2+gy/NcJFY=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    udevCheckHook
-  ];
-  buildInputs = [
-    SDL2
-  ];
-
-  makeFlags = [ "DESTDIR=$(out)" ];
-
-  installFlags = [ "PREFIX=\"\"" ];
-
-  doInstallCheck = true;
-
-  meta = {
-    homepage = "https://sourceforge.net/projects/linuxconsole/";
-    description = "Set of tools for joysticks and serial peripherals";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [
-      pSub
-    ];
-
-    longDescription = ''
-      The included tools are:
-
-      ffcfstress(1)  - force-feedback stress test
-      ffmvforce(1)   - force-feedback orientation test
-      ffset(1)       - force-feedback configuration tool
-      fftest(1)      - general force-feedback test
-      jstest(1)      - joystick test
-      jscal(1)       - joystick calibration tool
-      inputattach(1) - connects legacy serial devices to the input layer
-    '';
-  };
-})
diff --git a/pkgs/by-name/li/linuxconsoletools/package.nix b/pkgs/by-name/li/linuxconsoletools/package.nix
new file mode 100644
index 000000000000..e7752f1481aa
--- /dev/null
+++ b/pkgs/by-name/li/linuxconsoletools/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  SDL2,
+  udevCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "linuxconsoletools";
+  version = "1.8.1";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    url = "mirror://sourceforge/linuxconsole/linuxconsoletools-${finalAttrs.version}.tar.bz2";
+    sha256 = "sha256-TaKXRceCt9sY9fN8Sed78WMSHdN2Hi/HY2+gy/NcJFY=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    udevCheckHook
+  ];
+  buildInputs = [
+    SDL2
+  ];
+
+  makeFlags = [ "DESTDIR=$(out)" ];
+
+  installFlags = [ "PREFIX=\"\"" ];
+
+  doInstallCheck = true;
+
+  meta = {
+    homepage = "https://sourceforge.net/projects/linuxconsole/";
+    description = "Set of tools for joysticks and serial peripherals";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      pSub
+    ];
+
+    longDescription = ''
+      The included tools are:
+
+      ffcfstress(1)  - force-feedback stress test
+      ffmvforce(1)   - force-feedback orientation test
+      ffset(1)       - force-feedback configuration tool
+      fftest(1)      - general force-feedback test
+      jstest(1)      - joystick test
+      jscal(1)       - joystick calibration tool
+      inputattach(1) - connects legacy serial devices to the input layer
+    '';
+  };
+})
diff --git a/pkgs/by-name/ov/oversteer/package.nix b/pkgs/by-name/ov/oversteer/package.nix
index f2ba9d480d4d..c06d8b976d20 100644
--- a/pkgs/by-name/ov/oversteer/package.nix
+++ b/pkgs/by-name/ov/oversteer/package.nix
@@ -16,7 +16,7 @@
   wrapGAppsHook3,
   gobject-introspection,
   bash,
-  linuxConsoleTools,
+  linuxconsoletools,
   udevCheckHook,
 }:
 
@@ -91,7 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace $out/lib/udev/rules.d/* \
       --replace-fail /bin/sh ${bash}/bin/sh
     substituteInPlace $out/lib/udev/rules.d/99-fanatec-wheel-perms.rules \
-      --replace-fail /usr/bin/evdev-joystick ${linuxConsoleTools}/bin/evdev-joystick
+      --replace-fail /usr/bin/evdev-joystick ${linuxconsoletools}/bin/evdev-joystick
   '';
 
   doInstallCheck = true;
diff --git a/pkgs/os-specific/linux/hid-fanatecff/default.nix b/pkgs/os-specific/linux/hid-fanatecff/default.nix
index d368e6954102..46a8b3a1621e 100644
--- a/pkgs/os-specific/linux/hid-fanatecff/default.nix
+++ b/pkgs/os-specific/linux/hid-fanatecff/default.nix
@@ -5,7 +5,7 @@
   kernel,
   kernelModuleMakeFlags,
   bashNonInteractive,
-  linuxConsoleTools,
+  linuxconsoletools,
   nix-update-script,
 }:
 
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace fanatec.rules \
-      --replace-fail '/usr/bin/evdev-joystick' '${lib.getExe' linuxConsoleTools "evdev-joystick"}' \
+      --replace-fail '/usr/bin/evdev-joystick' '${lib.getExe' linuxconsoletools "evdev-joystick"}' \
       --replace-fail '/bin/sh' '${lib.getExe bashNonInteractive}'
   '';
 
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index bfc616f2fd8f..de35df622aa1 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1699,6 +1699,7 @@ mapAliases {
   linux_rpi02w = throw "linux-rpi series has been removed, please change to use nixos-hardware"; # Added 2026-09-18
   linux_rpi3 = throw "linux-rpi series has been removed, please change to use nixos-hardware"; # Added 2026-09-18
   linux_rpi4 = throw "linux-rpi series has been removed, please change to use nixos-hardware"; # Added 2026-09-18
+  linuxConsoleTools = linuxconsoletools; # Added 2026-12-17
   linuxPackages-libre = throw "linux_libre has been removed due to lack of maintenance"; # Added 2025-10-01
   linuxPackages-rt = throw "linuxPackages-rt has been removed due to lack of maintenance"; # Added 2026-03-24
   linuxPackages-rt_latest = throw "linuxPackages-rt_latest has been removed due to lack of maintenance"; # Added 2026-03-24
