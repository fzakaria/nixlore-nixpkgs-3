From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] redshift: drop and rename service to gammastep
Date: Sat, 03 Oct 2026 02:57:42 +0000
Message-ID: <569651.patch.9b8d59155ccd@nixpkgs.nixlore.dev>
In-Reply-To: <569651@nixpkgs.nixlore.dev>
References: <569651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569651/commits/9b8d59155ccd7faf3e0c38c3f62851869934969b
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Redshift’s GitHub repository was archived 2026-04-01, the last commit
  was 2020-06-14
- Redshift has been unmaintained in Nixpkgs since 2025-06-10
- Gammastep is an already-packaged fork, and the service is compatible
- Rename the module to gammastep now that redshift is gone
- Move module from x11 to desktops since it is X11 & Wayland.
- Migrate gammastep pkg to pkgs/by-name
- Verified that Gammastep derivation is unchanged by this migration
- Modernize rec to finalAttrs

Would have preferred to do separate commits, but redshift and gammastep
were quite coupled so it’s all done as one.

Assisted-by: Pi (Deepseek V4.1 Flash)
---
 doc/release-notes/rl-2705.section.md          |   2 +
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/module-list.nix                 |   2 +-
 nixos/modules/services/desktops/gammastep.nix | 169 ++++++++++++++++
 nixos/modules/services/x11/redshift.nix       | 150 --------------
 pkgs/applications/misc/redshift/default.nix   | 183 ------------------
 pkgs/by-name/ga/gammastep/package.nix         | 128 ++++++++++++
 pkgs/top-level/aliases.nix                    |   1 +
 pkgs/top-level/all-packages.nix               |  14 --
 9 files changed, 303 insertions(+), 348 deletions(-)
 create mode 100644 nixos/modules/services/desktops/gammastep.nix
 delete mode 100644 nixos/modules/services/x11/redshift.nix
 delete mode 100644 pkgs/applications/misc/redshift/default.nix
 create mode 100644 pkgs/by-name/ga/gammastep/package.nix

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 2f1cfcc0217f..17227d6b8b3c 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -92,6 +92,8 @@
 
 - `navidrome-unwrapped` 0.66.0 comes with a new database format that is incompatible with older versions of Navidrome. A full libary scan is required to get all fixes. See the [upstream release notes](https://github.com/navidrome/navidrome/releases/tag/v0.66.0) for more details.
 
+- `redshift` has been removed as it is unmaintained and archived upstream.
+
 - `python3Packages.icalendar` 7.3.2 parses strings passed to `Component.from_ical()` as calendar data. To read a file, pass a `pathlib.Path` object.
   See the [upstream changelog](https://github.com/PyCalendar/icalendar/blob/v7.3.2/CHANGES.rst#731-2026-11-20).
 
diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 5dc08d90c017..42ffe6d026bf 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -58,6 +58,8 @@
 
 - `webdav` has updated to v6 with breaking configuration changes. Please view the [release notes](https://github.com/hacdias/webdav/releases/tag/v6.0.0).
 
+- `services.redshift` has been renamed to `services.gammastep`; `services.redshift` remains as an alias but will use `pkgs.gammastep` instead.
+
 - `services.prosody.muc.*.roomDefaultPublic` now defaults to `false` instead of `true` to match the upstream Prosody default (`muc_room_default_public`).
   Newly created MUC rooms will no longer be publicly listed by default unless explicitly configured.
   Set `roomDefaultPublic = true;` on your MUC component(s) to restore the previous behavior.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index ad63f112bda1..54b7958a3f45 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -610,6 +610,7 @@
   ./services/desktops/dunst.nix
   ./services/desktops/espanso.nix
   ./services/desktops/flatpak.nix
+  ./services/desktops/gammastep.nix
   ./services/desktops/geoclue2.nix
   ./services/desktops/gnome/at-spi2-core.nix
   ./services/desktops/gnome/evolution-data-server.nix
@@ -1978,7 +1979,6 @@
   ./services/x11/hardware/wacom.nix
   ./services/x11/imwheel.nix
   ./services/x11/picom.nix
-  ./services/x11/redshift.nix
   ./services/x11/touchegg.nix
   ./services/x11/unclutter-xfixes.nix
   ./services/x11/unclutter.nix
diff --git a/nixos/modules/services/desktops/gammastep.nix b/nixos/modules/services/desktops/gammastep.nix
new file mode 100644
index 000000000000..5e3b5b1c446d
--- /dev/null
+++ b/nixos/modules/services/desktops/gammastep.nix
@@ -0,0 +1,169 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+with lib;
+
+let
+
+  cfg = config.services.gammastep;
+  lcfg = config.location;
+
+in
+{
+
+  imports = [
+    (mkRenamedOptionModule [ "services" "redshift" "enable" ] [ "services" "gammastep" "enable" ])
+    (mkRenamedOptionModule
+      [ "services" "redshift" "temperature" ]
+      [ "services" "gammastep" "temperature" ]
+    )
+    (mkRenamedOptionModule
+      [ "services" "redshift" "brightness" ]
+      [ "services" "gammastep" "brightness" ]
+    )
+    (mkRenamedOptionModule [ "services" "redshift" "package" ] [ "services" "gammastep" "package" ])
+    (mkRenamedOptionModule
+      [ "services" "redshift" "executable" ]
+      [ "services" "gammastep" "executable" ]
+    )
+    (mkRenamedOptionModule
+      [ "services" "redshift" "extraOptions" ]
+      [ "services" "gammastep" "extraOptions" ]
+    )
+    (mkChangedOptionModule [ "services" "redshift" "latitude" ] [ "location" "latitude" ] (
+      config:
+      let
+        value = getAttrFromPath [ "services" "redshift" "latitude" ] config;
+      in
+      if value == null then
+        throw "services.redshift.latitude is set to null, you can remove this"
+      else
+        builtins.fromJSON value
+    ))
+    (mkChangedOptionModule [ "services" "redshift" "longitude" ] [ "location" "longitude" ] (
+      config:
+      let
+        value = getAttrFromPath [ "services" "redshift" "longitude" ] config;
+      in
+      if value == null then
+        throw "services.redshift.longitude is set to null, you can remove this"
+      else
+        builtins.fromJSON value
+    ))
+    (mkRenamedOptionModule [ "services" "redshift" "provider" ] [ "location" "provider" ])
+  ];
+
+  options.services.gammastep = {
+    enable = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Enable Gammastep to change your screen's colour temperature depending on
+        the time of day.
+      '';
+    };
+
+    temperature = {
+      day = mkOption {
+        type = types.ints.between 1000 25000;
+        default = 6500;
+        description = ''
+          Colour temperature to use during the day, between
+          `1000` and `25000` K.
+        '';
+      };
+      night = mkOption {
+        type = types.ints.between 1000 25000;
+        default = 4500;
+        description = ''
+          Colour temperature to use at night, between
+          `1000` and `25000` K.
+        '';
+      };
+    };
+
+    brightness = {
+      day = mkOption {
+        type = types.str;
+        default = "1";
+        description = ''
+          Screen brightness to apply during the day,
+          between `0.1` and `1.0`.
+        '';
+      };
+      night = mkOption {
+        type = types.str;
+        default = "1";
+        description = ''
+          Screen brightness to apply during the night,
+          between `0.1` and `1.0`.
+        '';
+      };
+    };
+
+    package = mkPackageOption pkgs "gammastep" { };
+
+    executable = mkOption {
+      type = types.str;
+      default = "/bin/${cfg.package.meta.mainProgram}";
+      defaultText = lib.literalExpression "\"/bin/\${cfg.package.meta.mainProgram}\"";
+      example = "/bin/gammastep-indicator";
+      description = ''
+        Gammastep executable to use within the package.
+      '';
+    };
+
+    extraOptions = mkOption {
+      type = types.listOf types.str;
+      default = [ ];
+      example = [
+        "-v"
+        "-m randr"
+      ];
+      description = ''
+        Additional command-line arguments to pass to
+        {command}`gammastep`.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    # needed so that .desktop files are installed, which geoclue cares about
+    environment.systemPackages = [ cfg.package ];
+
+    services.geoclue2.appConfig.gammastep = {
+      isAllowed = true;
+      isSystem = true;
+    };
+
+    systemd.user.services.gammastep =
+      let
+        providerString =
+          if lcfg.provider == "manual" then
+            "${toString lcfg.latitude}:${toString lcfg.longitude}"
+          else
+            lcfg.provider;
+      in
+      {
+        description = "Gammastep colour temperature adjuster";
+        wantedBy = [ "graphical-session.target" ];
+        partOf = [ "graphical-session.target" ];
+        serviceConfig = {
+          ExecStart = ''
+            ${cfg.package}${cfg.executable} \
+              -l ${providerString} \
+              -t ${toString cfg.temperature.day}:${toString cfg.temperature.night} \
+              -b ${toString cfg.brightness.day}:${toString cfg.brightness.night} \
+              ${lib.strings.concatStringsSep " " cfg.extraOptions}
+          '';
+          RestartSec = 3;
+          Restart = "always";
+        };
+      };
+  };
+
+}
diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
deleted file mode 100644
index 7baedf1ad50e..000000000000
--- a/nixos/modules/services/x11/redshift.nix
+++ /dev/null
@@ -1,150 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-
-with lib;
-
-let
-
-  cfg = config.services.redshift;
-  lcfg = config.location;
-
-in
-{
-
-  imports = [
-    (mkChangedOptionModule [ "services" "redshift" "latitude" ] [ "location" "latitude" ] (
-      config:
-      let
-        value = getAttrFromPath [ "services" "redshift" "latitude" ] config;
-      in
-      if value == null then
-        throw "services.redshift.latitude is set to null, you can remove this"
-      else
-        builtins.fromJSON value
-    ))
-    (mkChangedOptionModule [ "services" "redshift" "longitude" ] [ "location" "longitude" ] (
-      config:
-      let
-        value = getAttrFromPath [ "services" "redshift" "longitude" ] config;
-      in
-      if value == null then
-        throw "services.redshift.longitude is set to null, you can remove this"
-      else
-        builtins.fromJSON value
-    ))
-    (mkRenamedOptionModule [ "services" "redshift" "provider" ] [ "location" "provider" ])
-  ];
-
-  options.services.redshift = {
-    enable = mkOption {
-      type = types.bool;
-      default = false;
-      description = ''
-        Enable Redshift to change your screen's colour temperature depending on
-        the time of day.
-      '';
-    };
-
-    temperature = {
-      day = mkOption {
-        type = types.ints.between 1000 25000;
-        default = 6500;
-        description = ''
-          Colour temperature to use during the day, between
-          `1000` and `25000` K.
-        '';
-      };
-      night = mkOption {
-        type = types.ints.between 1000 25000;
-        default = 4500;
-        description = ''
-          Colour temperature to use at night, between
-          `1000` and `25000` K.
-        '';
-      };
-    };
-
-    brightness = {
-      day = mkOption {
-        type = types.str;
-        default = "1";
-        description = ''
-          Screen brightness to apply during the day,
-          between `0.1` and `1.0`.
-        '';
-      };
-      night = mkOption {
-        type = types.str;
-        default = "1";
-        description = ''
-          Screen brightness to apply during the night,
-          between `0.1` and `1.0`.
-        '';
-      };
-    };
-
-    package = mkPackageOption pkgs "redshift" { };
-
-    executable = mkOption {
-      type = types.str;
-      default = "/bin/redshift";
-      example = "/bin/redshift-gtk";
-      description = ''
-        Redshift executable to use within the package.
-      '';
-    };
-
-    extraOptions = mkOption {
-      type = types.listOf types.str;
-      default = [ ];
-      example = [
-        "-v"
-        "-m randr"
-      ];
-      description = ''
-        Additional command-line arguments to pass to
-        {command}`redshift`.
-      '';
-    };
-  };
-
-  config = mkIf cfg.enable {
-    # needed so that .desktop files are installed, which geoclue cares about
-    environment.systemPackages = [ cfg.package ];
-
-    services.geoclue2.appConfig.redshift = {
-      isAllowed = true;
-      isSystem = true;
-    };
-
-    systemd.user.services.redshift =
-      let
-        providerString =
-          if lcfg.provider == "manual" then
-            "${toString lcfg.latitude}:${toString lcfg.longitude}"
-          else
-            lcfg.provider;
-      in
-      {
-        description = "Redshift colour temperature adjuster";
-        wantedBy = [ "graphical-session.target" ];
-        partOf = [ "graphical-session.target" ];
-        serviceConfig = {
-          ExecStart = ''
-            ${cfg.package}${cfg.executable} \
-              -l ${providerString} \
-              -t ${toString cfg.temperature.day}:${toString cfg.temperature.night} \
-              -b ${toString cfg.brightness.day}:${toString cfg.brightness.night} \
-              ${lib.strings.concatStringsSep " " cfg.extraOptions}
-          '';
-          RestartSec = 3;
-          Restart = "always";
-        };
-      };
-  };
-
-}
diff --git a/pkgs/applications/misc/redshift/default.nix b/pkgs/applications/misc/redshift/default.nix
deleted file mode 100644
index 470d375a1698..000000000000
--- a/pkgs/applications/misc/redshift/default.nix
+++ /dev/null
@@ -1,183 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchFromGitLab,
-  autoconf,
-  automake,
-  gettext,
-  intltool,
-  libtool,
-  pkg-config,
-  wrapGAppsHook3,
-  wrapPython,
-  gobject-introspection,
-  wayland-scanner,
-  gtk3,
-  python,
-  pygobject3,
-  pyxdg,
-
-  withQuartz ? stdenv.hostPlatform.isDarwin,
-  withRandr ? stdenv.hostPlatform.isLinux,
-  libxcb,
-  withDrm ? stdenv.hostPlatform.isLinux,
-  libdrm,
-  withVidmode ? stdenv.hostPlatform.isLinux,
-  libxxf86vm,
-
-  withGeolocation ? true,
-  withCoreLocation ? withGeolocation && stdenv.hostPlatform.isDarwin,
-  withGeoclue ? withGeolocation && stdenv.hostPlatform.isLinux,
-  geoclue,
-  withAppIndicator ? stdenv.hostPlatform.isLinux,
-  libappindicator,
-  libayatana-appindicator,
-}:
-
-let
-  mkRedshift =
-    {
-      pname,
-      version,
-      src,
-      meta,
-    }:
-    stdenv.mkDerivation rec {
-      inherit
-        pname
-        version
-        src
-        meta
-        ;
-
-      strictDeps = true;
-
-      depsBuildBuild = [ pkg-config ];
-
-      nativeBuildInputs = [
-        autoconf
-        automake
-        gettext
-        intltool
-        libtool
-        pkg-config
-        wrapGAppsHook3
-        wrapPython
-        gobject-introspection
-        python
-      ]
-      ++ lib.optionals (pname == "gammastep") [ wayland-scanner ];
-
-      configureFlags = [
-        "--enable-randr=${lib.boolToYesNo withRandr}"
-        "--enable-geoclue2=${lib.boolToYesNo withGeoclue}"
-        "--enable-drm=${lib.boolToYesNo withDrm}"
-        "--enable-vidmode=${lib.boolToYesNo withVidmode}"
-        "--enable-quartz=${lib.boolToYesNo withQuartz}"
-        "--enable-corelocation=${lib.boolToYesNo withCoreLocation}"
-      ]
-      ++ lib.optionals (pname == "gammastep") [
-        "--with-systemduserunitdir=${placeholder "out"}/lib/systemd/user/"
-        "--enable-apparmor"
-      ];
-
-      buildInputs = [
-        gtk3
-      ]
-      ++ lib.optional withRandr libxcb
-      ++ lib.optional withGeoclue geoclue
-      ++ lib.optional withDrm libdrm
-      ++ lib.optional withVidmode libxxf86vm
-      ++ lib.optional withAppIndicator (
-        if (pname != "gammastep") then libappindicator else libayatana-appindicator
-      );
-
-      pythonPath = [
-        pygobject3
-        pyxdg
-      ];
-
-      preConfigure = "./bootstrap";
-
-      dontWrapGApps = true;
-
-      preFixup = ''
-        makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
-      '';
-
-      postFixup = ''
-        wrapPythonPrograms
-        wrapGApp $out/bin/${pname}
-      '';
-
-      # the geoclue agent may inspect these paths and expect them to be
-      # valid without having the correct $PATH set
-      postInstall =
-        if (pname == "gammastep") then
-          ''
-            substituteInPlace $out/share/applications/gammastep.desktop \
-              --replace 'Exec=gammastep' "Exec=$out/bin/gammastep"
-            substituteInPlace $out/share/applications/gammastep-indicator.desktop \
-              --replace 'Exec=gammastep-indicator' "Exec=$out/bin/gammastep-indicator"
-          ''
-        else
-          ''
-            substituteInPlace $out/share/applications/redshift.desktop \
-              --replace 'Exec=redshift' "Exec=$out/bin/redshift"
-            substituteInPlace $out/share/applications/redshift-gtk.desktop \
-              --replace 'Exec=redshift-gtk' "Exec=$out/bin/redshift-gtk"
-          '';
-
-      enableParallelBuilding = true;
-    };
-in
-rec {
-  redshift = mkRedshift rec {
-    pname = "redshift";
-    version = "1.12";
-
-    src = fetchFromGitHub {
-      owner = "sharpbracket";
-      repo = "redshift";
-      rev = "v${version}";
-      sha256 = "12cb4gaqkybp4bkkns8pam378izr2mwhr2iy04wkprs2v92j7bz6";
-    };
-
-    meta = {
-      description = "Screen color temperature manager";
-      longDescription = ''
-        Redshift adjusts the color temperature according to the position
-        of the sun. A different color temperature is set during night and
-        daytime. During twilight and early morning, the color temperature
-        transitions smoothly from night to daytime temperature to allow
-        your eyes to slowly adapt. At night the color temperature should
-        be set to match the lamps in your room.
-      '';
-      license = lib.licenses.gpl3Plus;
-      homepage = "http://jonls.dk/redshift";
-      platforms = lib.platforms.unix;
-      mainProgram = "redshift";
-      maintainers = [ lib.maintainers.kamadorueda ];
-    };
-  };
-
-  gammastep = mkRedshift rec {
-    pname = "gammastep";
-    version = "2.0.11";
-
-    src = fetchFromGitLab {
-      owner = "chinstrap";
-      repo = "gammastep";
-      rev = "v${version}";
-      hash = "sha256-c8JpQLHHLYuzSC9bdymzRTF6dNqOLwYqgwUOpKcgAEU=";
-    };
-
-    meta = redshift.meta // {
-      longDescription = "Gammastep" + lib.removePrefix "Redshift" redshift.meta.longDescription;
-      homepage = "https://gitlab.com/chinstrap/gammastep";
-      mainProgram = "gammastep";
-      maintainers = with lib.maintainers; [ acidbong ];
-    };
-  };
-}
diff --git a/pkgs/by-name/ga/gammastep/package.nix b/pkgs/by-name/ga/gammastep/package.nix
new file mode 100644
index 000000000000..3cd5094c256e
--- /dev/null
+++ b/pkgs/by-name/ga/gammastep/package.nix
@@ -0,0 +1,128 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  autoconf,
+  automake,
+  gettext,
+  intltool,
+  libtool,
+  pkg-config,
+  wrapGAppsHook3,
+  gobject-introspection,
+  wayland-scanner,
+  gtk3,
+  python3Packages,
+
+  withQuartz ? stdenv.hostPlatform.isDarwin,
+  withRandr ? stdenv.hostPlatform.isLinux,
+  libxcb,
+  withDrm ? stdenv.hostPlatform.isLinux,
+  libdrm,
+  withVidmode ? stdenv.hostPlatform.isLinux,
+  libxxf86vm,
+
+  withGeolocation ? true,
+  withCoreLocation ? withGeolocation && stdenv.hostPlatform.isDarwin,
+  withGeoclue ? withGeolocation && stdenv.hostPlatform.isLinux,
+  geoclue2,
+  geoclue ? geoclue2,
+  withAppIndicator ? stdenv.hostPlatform.isLinux,
+  libayatana-appindicator,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gammastep";
+  version = "2.0.11";
+
+  src = fetchFromGitLab {
+    owner = "chinstrap";
+    repo = "gammastep";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-c8JpQLHHLYuzSC9bdymzRTF6dNqOLwYqgwUOpKcgAEU=";
+  };
+
+  strictDeps = true;
+
+  depsBuildBuild = [ pkg-config ];
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+    gettext
+    intltool
+    libtool
+    pkg-config
+    wrapGAppsHook3
+    python3Packages.wrapPython
+    gobject-introspection
+    python3Packages.python
+    wayland-scanner
+  ];
+
+  configureFlags = [
+    "--enable-randr=${lib.boolToYesNo withRandr}"
+    "--enable-geoclue2=${lib.boolToYesNo withGeoclue}"
+    "--enable-drm=${lib.boolToYesNo withDrm}"
+    "--enable-vidmode=${lib.boolToYesNo withVidmode}"
+    "--enable-quartz=${lib.boolToYesNo withQuartz}"
+    "--enable-corelocation=${lib.boolToYesNo withCoreLocation}"
+    "--with-systemduserunitdir=${placeholder "out"}/lib/systemd/user/"
+    "--enable-apparmor"
+  ];
+
+  buildInputs = [
+    gtk3
+  ]
+  ++ lib.optional withRandr libxcb
+  ++ lib.optional withGeoclue geoclue
+  ++ lib.optional withDrm libdrm
+  ++ lib.optional withVidmode libxxf86vm
+  ++ lib.optional withAppIndicator libayatana-appindicator;
+
+  pythonPath = [
+    python3Packages.pygobject3
+    python3Packages.pyxdg
+  ];
+
+  preConfigure = "./bootstrap";
+
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  postFixup = ''
+    wrapPythonPrograms
+    wrapGApp $out/bin/gammastep
+  '';
+
+  # the geoclue agent may inspect these paths and expect them to be
+  # valid without having the correct $PATH set
+  postInstall = ''
+    substituteInPlace $out/share/applications/gammastep.desktop \
+      --replace 'Exec=gammastep' "Exec=$out/bin/gammastep"
+    substituteInPlace $out/share/applications/gammastep-indicator.desktop \
+      --replace 'Exec=gammastep-indicator' "Exec=$out/bin/gammastep-indicator"
+  '';
+
+  enableParallelBuilding = true;
+
+  meta = {
+    description = "Screen color temperature manager";
+    longDescription = ''
+      Gammastep adjusts the color temperature according to the position
+      of the sun. A different color temperature is set during night and
+      daytime. During twilight and early morning, the color temperature
+      transitions smoothly from night to daytime temperature to allow
+      your eyes to slowly adapt. At night the color temperature should
+      be set to match the lamps in your room.
+    '';
+    license = lib.licenses.gpl3Plus;
+    homepage = "https://gitlab.com/chinstrap/gammastep";
+    platforms = lib.platforms.unix;
+    mainProgram = "gammastep";
+    maintainers = with lib.maintainers; [ acidbong ];
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8085559ba629..dd0586d42c3f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2518,6 +2518,7 @@ mapAliases {
   redocly-cli = throw "'redocly-cli' has been renamed to/replaced by 'redocly'"; # Converted to throw 2025-10-27
   redpanda = throw "'redpanda' has been renamed to/replaced by 'redpanda-client'"; # Converted to throw 2025-10-27
   redprl = throw "'redprl' has been removed because upstream archived it after development stopped in November 2019. Consider using 'ocamlPackages.cooltt' instead."; # Added 2026-09-02
+  redshift = throw "'redshift' has been removed as it is unmaintained and archived upstream, use 'gammastep' instead."; # Added 2026-10-02
   redshift-plasma-applet = throw "'redshift-plasma-applet' has been removed as it is obsolete and lacks maintenance upstream."; # Added 2025-11-09
   reiserfsprogs = throw "'reiserfsprogs' has been removed as ReiserFS has not been actively maintained for many years."; # Added 2025-11-13
   remarshal_0_17 = throw "'remarshal_0_17' has been removed because 'remarshal' supports YAML 1.1 with the `--to yaml-1.1` flag."; # added 2026-07-30
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f7aed8e3c32c..42d87cafa444 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9024,20 +9024,6 @@ with pkgs;
 
   xfce = recurseIntoAttrs (callPackage ../desktops/xfce { });
 
-  inherit
-    (callPackages ../applications/misc/redshift {
-      inherit (python3Packages)
-        python
-        pygobject3
-        pyxdg
-        wrapPython
-        ;
-      geoclue = geoclue2;
-    })
-    redshift
-    gammastep
-    ;
-
   ### SCIENCE/CHEMISTY
 
   pdb2pqr = with python3Packages; toPythonApplication pdb2pqr;
