From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gammastep: move to pkgs/by-name
Date: Thu, 17 Dec 2026 02:07:05 +0000
Message-ID: <603480.patch.93d7db56a565@nixpkgs.nixlore.dev>
In-Reply-To: <603480@nixpkgs.nixlore.dev>
References: <603480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603480/commits/93d7db56a565a2e286c1365e8d08043e967a0a5b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Split out from pkgs/applications/misc/redshift/default.nix into a
standalone package.nix and remove the old shared directory and
all-packages.nix entry.

Also:
- Convert stdenv.mkDerivation to use finalAttrs
- Drop unused arguments (fetchFromGitHub, libappindicator)
- Replace deprecated --replace with --replace-fail
---
 pkgs/applications/misc/redshift/default.nix | 180 --------------------
 pkgs/by-name/ga/gammastep/package.nix       | 127 ++++++++++++++
 pkgs/top-level/all-packages.nix             |   4 -
 3 files changed, 127 insertions(+), 184 deletions(-)
 delete mode 100644 pkgs/applications/misc/redshift/default.nix
 create mode 100644 pkgs/by-name/ga/gammastep/package.nix

diff --git a/pkgs/applications/misc/redshift/default.nix b/pkgs/applications/misc/redshift/default.nix
deleted file mode 100644
index d25a9054dbb5..000000000000
--- a/pkgs/applications/misc/redshift/default.nix
+++ /dev/null
@@ -1,180 +0,0 @@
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
-  gobject-introspection,
-  wayland-scanner,
-  gtk3,
-  python3Packages,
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
-  geoclue2,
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
-        python3Packages.wrapPython
-        gobject-introspection
-        python3Packages.python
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
-      ++ lib.optional withGeoclue geoclue2
-      ++ lib.optional withDrm libdrm
-      ++ lib.optional withVidmode libxxf86vm
-      ++ lib.optional withAppIndicator (
-        if (pname != "gammastep") then libappindicator else libayatana-appindicator
-      );
-
-      pythonPath = [
-        python3Packages.pygobject3
-        python3Packages.pyxdg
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
index 000000000000..6b47a8ac738f
--- /dev/null
+++ b/pkgs/by-name/ga/gammastep/package.nix
@@ -0,0 +1,127 @@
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
+  buildInputs = [
+    gtk3
+  ]
+  ++ lib.optional withRandr libxcb
+  ++ lib.optional withGeoclue geoclue2
+  ++ lib.optional withDrm libdrm
+  ++ lib.optional withVidmode libxxf86vm
+  ++ lib.optional withAppIndicator libayatana-appindicator;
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
+  pythonPath = [
+    python3Packages.pygobject3
+    python3Packages.pyxdg
+  ];
+
+  preConfigure = "./bootstrap";
+
+  # the geoclue agent may inspect these paths and expect them to be
+  # valid without having the correct $PATH set
+  postInstall = ''
+    substituteInPlace $out/share/applications/gammastep.desktop \
+      --replace-fail 'Exec=gammastep' "Exec=$out/bin/gammastep"
+    substituteInPlace $out/share/applications/gammastep-indicator.desktop \
+      --replace-fail 'Exec=gammastep-indicator' "Exec=$out/bin/gammastep-indicator"
+  '';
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 415e337f1df0..d02f76cae23a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9043,10 +9043,6 @@ with pkgs;
 
   xfce = recurseIntoAttrs (callPackage ../desktops/xfce { });
 
-  inherit (callPackages ../applications/misc/redshift { })
-    gammastep
-    ;
-
   ### SCIENCE/CHEMISTY
 
   pdb2pqr = with python3Packages; toPythonApplication pdb2pqr;
