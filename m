From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hqplayerd: drop
Date: Tue, 29 Dec 2026 21:01:24 +0000
Message-ID: <609110.patch.540acea7efce@nixpkgs.nixlore.dev>
In-Reply-To: <609110@nixpkgs.nixlore.dev>
References: <609110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609110/commits/540acea7efcee544797c4bb44f1552e61936fd69
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we originally marked hqplayerd broken in ea283e2fac23b9e613e56a58523f98e53547c761
as part of the libsoup 2.4 drop. it also depends on the now-removed
gupnp and gssdp 1.4. it seems that in the six months since, no one has
particularly cared to resurrect this package and update it away from
these ancient deps. it came to our attention again as it pins llvm 19,
which we aim to remove for the 27.05 release. we do still have the
`hqplayer-desktop` package, which does appear to be on the newer 6.x
series, and hopefully that satisfies folks' needs. if users still want
this package, they are of course still free to reinit it with up-to-date
deps.
---
 nixos/modules/module-list.nix                 |   1 -
 nixos/modules/rename.nix                      |   3 +
 nixos/modules/services/audio/hqplayerd.nix    | 156 ------------------
 ...d-option-for-installation-sysconfdir.patch |  35 ----
 pkgs/by-name/hq/hqplayerd/package.nix         | 126 --------------
 pkgs/by-name/hq/hqplayerd/rygel.nix           | 119 -------------
 pkgs/top-level/aliases.nix                    |   1 +
 7 files changed, 4 insertions(+), 437 deletions(-)
 delete mode 100644 nixos/modules/services/audio/hqplayerd.nix
 delete mode 100644 pkgs/by-name/hq/hqplayerd/add-option-for-installation-sysconfdir.patch
 delete mode 100644 pkgs/by-name/hq/hqplayerd/package.nix
 delete mode 100644 pkgs/by-name/hq/hqplayerd/rygel.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 27a7e6fa98b7..5d1cd50a810a 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -464,7 +464,6 @@
   ./services/audio/gmediarender.nix
   ./services/audio/gonic.nix
   ./services/audio/goxlr-utility.nix
-  ./services/audio/hqplayerd.nix
   ./services/audio/icecast.nix
   ./services/audio/jack.nix
   ./services/audio/jmusicbot.nix
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index cb133632278f..2ca358e1bbb3 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -287,6 +287,9 @@ in
     (mkRemovedOptionModule [ "services" "hydron" ]
       "The `services.hydron` module has been removed as the project has been archived upstream since 2022 and is affected by a severe remote code execution vulnerability."
     )
+    (mkRemovedOptionModule [ "services" "hqplayerd" ]
+      "The `services.hqplayerd` module has been removed as the corresponding package was broken and removed from Nixpkgs."
+    )
     (mkRemovedOptionModule [
       "services"
       "ihatemoney"
diff --git a/nixos/modules/services/audio/hqplayerd.nix b/nixos/modules/services/audio/hqplayerd.nix
deleted file mode 100644
index d7e155e9c8c4..000000000000
--- a/nixos/modules/services/audio/hqplayerd.nix
+++ /dev/null
@@ -1,156 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-let
-  cfg = config.services.hqplayerd;
-  pkg = pkgs.hqplayerd;
-  # XXX: This is hard-coded in the distributed binary, don't try to change it.
-  stateDir = "/var/lib/hqplayer";
-  configDir = "/etc/hqplayer";
-in
-{
-  options = {
-    services.hqplayerd = {
-      enable = lib.mkEnableOption "HQPlayer Embedded";
-
-      auth = {
-        username = lib.mkOption {
-          type = lib.types.nullOr lib.types.str;
-          default = null;
-          description = ''
-            Username used for HQPlayer's WebUI.
-
-            Without this you will need to manually create the credentials after
-            first start by going to http://your.ip/8088/auth
-          '';
-        };
-
-        password = lib.mkOption {
-          type = lib.types.nullOr lib.types.str;
-          default = null;
-          description = ''
-            Password used for HQPlayer's WebUI.
-
-            Without this you will need to manually create the credentials after
-            first start by going to http://your.ip/8088/auth
-          '';
-        };
-      };
-
-      licenseFile = lib.mkOption {
-        type = lib.types.nullOr lib.types.path;
-        default = null;
-        description = ''
-          Path to the HQPlayer license key file.
-
-          Without this, the service will run in trial mode and restart every 30
-          minutes.
-        '';
-      };
-
-      openFirewall = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = ''
-          Opens ports needed for the WebUI and controller API.
-        '';
-      };
-
-      config = lib.mkOption {
-        type = lib.types.nullOr lib.types.lines;
-        default = null;
-        description = ''
-          HQplayer daemon configuration, written to /etc/hqplayer/hqplayerd.xml.
-
-          Refer to share/doc/hqplayerd/readme.txt in the hqplayerd derivation for possible values.
-        '';
-      };
-    };
-  };
-
-  config = lib.mkIf cfg.enable {
-    assertions = [
-      {
-        assertion =
-          (cfg.auth.username != null -> cfg.auth.password != null)
-          && (cfg.auth.password != null -> cfg.auth.username != null);
-        message = "You must set either both services.hqplayer.auth.username and password, or neither.";
-      }
-    ];
-
-    environment = {
-      etc = {
-        "hqplayer/hqplayerd.xml" = lib.mkIf (cfg.config != null) {
-          source = pkgs.writeText "hqplayerd.xml" cfg.config;
-        };
-        "hqplayer/hqplayerd4-key.xml" = lib.mkIf (cfg.licenseFile != null) { source = cfg.licenseFile; };
-      };
-      systemPackages = [ pkg ];
-    };
-
-    networking.firewall = lib.mkIf cfg.openFirewall {
-      allowedTCPPorts = [
-        8088
-        4321
-      ];
-    };
-
-    systemd = {
-      tmpfiles.rules = [
-        "d ${configDir}      0755 hqplayer hqplayer - -"
-        "d ${stateDir}       0755 hqplayer hqplayer - -"
-        "d ${stateDir}/home  0755 hqplayer hqplayer - -"
-      ];
-
-      packages = [ pkg ];
-
-      services.hqplayerd = {
-        wantedBy = [ "multi-user.target" ];
-        after = [ "systemd-tmpfiles-setup.service" ];
-
-        environment.HOME = "${stateDir}/home";
-
-        unitConfig.ConditionPathExists = [
-          configDir
-          stateDir
-        ];
-
-        restartTriggers = lib.optionals (cfg.config != null) [
-          config.environment.etc."hqplayer/hqplayerd.xml".source
-        ];
-
-        preStart = ''
-          cp -r "${pkg}/var/lib/hqplayer/web" "${stateDir}"
-          chmod -R u+wX "${stateDir}/web"
-
-          if [ ! -f "${configDir}/hqplayerd.xml" ]; then
-            echo "creating initial config file"
-            install -m 0644 "${pkg}/etc/hqplayer/hqplayerd.xml" "${configDir}/hqplayerd.xml"
-          fi
-        ''
-        + lib.optionalString (cfg.auth.username != null && cfg.auth.password != null) ''
-          ${pkg}/bin/hqplayerd -s ${cfg.auth.username} ${cfg.auth.password}
-        '';
-      };
-    };
-
-    users.groups = {
-      hqplayer.gid = config.ids.gids.hqplayer;
-    };
-
-    users.users = {
-      hqplayer = {
-        description = "hqplayer daemon user";
-        extraGroups = [
-          "audio"
-          "video"
-        ];
-        group = "hqplayer";
-        uid = config.ids.uids.hqplayer;
-      };
-    };
-  };
-}
diff --git a/pkgs/by-name/hq/hqplayerd/add-option-for-installation-sysconfdir.patch b/pkgs/by-name/hq/hqplayerd/add-option-for-installation-sysconfdir.patch
deleted file mode 100644
index d2319ec13ed3..000000000000
--- a/pkgs/by-name/hq/hqplayerd/add-option-for-installation-sysconfdir.patch
+++ /dev/null
@@ -1,35 +0,0 @@
-diff --git a/meson.build b/meson.build
-index 8af2fcf9..0e318307 100644
---- a/meson.build
-+++ b/meson.build
-@@ -22,7 +22,11 @@ if not get_option('uninstalled')
-     rygel_datadir = join_paths(get_option('prefix'), get_option('datadir'), 'rygel')
-     rygel_libexecdir = join_paths(get_option('prefix'), get_option('libexecdir'),
-     'rygel')
--    rygel_sysconfdir = join_paths(get_option('prefix'), get_option('sysconfdir'))
-+    if get_option('sysconfdir_install') != ''
-+        rygel_sysconfdir = join_paths(get_option('prefix'), get_option('sysconfdir_install'))
-+    else
-+        rygel_sysconfdir = join_paths(get_option('prefix'), get_option('sysconfdir'))
-+    endif
-     rygel_plugindir = join_paths(rygel_libdir, 'rygel-2.6', 'plugins')
-     rygel_enginedir = join_paths(rygel_libdir, 'rygel-2.6', 'engines')
-     rygel_presetdir = join_paths(rygel_datadir, 'presets')
-@@ -57,7 +61,7 @@ conf.set_quoted('DATA_DIR', rygel_datadir)
- conf.set_quoted('PLUGIN_DIR', rygel_plugindir)
- conf.set_quoted('BIG_ICON_DIR', rygel_bigicondir)
- conf.set_quoted('SMALL_ICON_DIR', rygel_smallicondir)
--conf.set_quoted('SYS_CONFIG_DIR', rygel_sysconfdir)
-+conf.set_quoted('SYS_CONFIG_DIR', get_option('sysconfdir'))
- conf.set_quoted('LOCALEDIR', join_paths(get_option('prefix'), get_option('localedir')))
- conf.set_quoted('MX_EXTRACT_PATH', join_paths(rygel_libexecdir, 'mx-extract'))
- conf.set_quoted('DESKTOP_DIR', join_paths(get_option('prefix'), get_option('datadir'), 'applications'))
-diff --git a/meson_options.txt b/meson_options.txt
-index fd04776a..3dee43ba 100644
---- a/meson_options.txt
-+++ b/meson_options.txt
-@@ -1,3 +1,4 @@
-+option('sysconfdir_install', type: 'string', value: '', description: 'sysconfdir to use during installation')
- option('uninstalled', type: 'boolean', value: 'false', description: 'Run Rygel from build directory only')
- option('api-docs', type: 'boolean', value: 'false', description: 'Build the API documentation')
- option('man_pages', type: 'boolean', value: 'true', description: 'Build the man pages')
diff --git a/pkgs/by-name/hq/hqplayerd/package.nix b/pkgs/by-name/hq/hqplayerd/package.nix
deleted file mode 100644
index ef52b3ad614b..000000000000
--- a/pkgs/by-name/hq/hqplayerd/package.nix
+++ /dev/null
@@ -1,126 +0,0 @@
-{
-  stdenv,
-  lib,
-  addDriverRunpath,
-  alsa-lib,
-  autoPatchelfHook,
-  cairo,
-  fetchurl,
-  flac,
-  gcc14,
-  # gssdp,
-  # gupnp,
-  gupnp-av,
-  lame,
-  libgmpris,
-  libusb-compat-0_1,
-  llvmPackages_19,
-  mpg123,
-  rpmextract,
-  wavpack,
-
-  callPackage,
-}:
-let
-  rygel-hqplayerd = callPackage ./rygel.nix { };
-in
-stdenv.mkDerivation rec {
-  pname = "hqplayerd";
-  version = "5.13.2-39";
-
-  src = fetchurl {
-    url = "https://www.signalyst.eu/bins/hqplayerd/fc37/hqplayerd-${version}.fc37.x86_64.rpm";
-    hash = "sha256-4wB32xFYpGcBdLqSZFkNXoS7IerPS8f6KIpn13ulqUY=";
-  };
-
-  unpackPhase = ''
-    rpmextract $src
-  '';
-
-  nativeBuildInputs = [
-    addDriverRunpath
-    autoPatchelfHook
-    rpmextract
-  ];
-
-  buildInputs = [
-    alsa-lib
-    cairo
-    flac
-    gcc14.cc.lib
-    rygel-hqplayerd
-    # gssdp
-    # gupnp
-    gupnp-av
-    lame
-    libgmpris
-    libusb-compat-0_1
-    llvmPackages_19.openmp
-    mpg123
-    wavpack
-  ];
-
-  dontConfigure = true;
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    # executables
-    mkdir -p $out
-    cp -rv ./usr/bin $out/bin
-
-    # libs
-    mkdir -p $out
-    cp -rv ./opt/hqplayerd/lib $out
-
-    # configuration
-    mkdir -p $out/etc
-    cp -rv ./etc/hqplayer $out/etc/
-
-    # systemd service file
-    mkdir -p $out/lib/systemd
-    cp -rv ./usr/lib/systemd/system $out/lib/systemd/
-
-    # documentation
-    mkdir -p $out/share/doc
-    cp -rv ./usr/share/doc/hqplayerd $out/share/doc/
-
-    # misc service support files
-    mkdir -p $out/var/lib
-    cp -rv ./var/lib/hqplayer $out/var/lib/
-    runHook postInstall
-  '';
-
-  postInstall = ''
-    substituteInPlace $out/lib/systemd/system/hqplayerd.service \
-      --replace /usr/bin/hqplayerd $out/bin/hqplayerd \
-      --replace "NetworkManager-wait-online.service" ""
-  '';
-
-  # NB: addDriverRunpath needs to run _after_ autoPatchelfHook, which runs in
-  # postFixup, so we tack it on here.
-  doInstallCheck = true;
-  installCheckPhase = ''
-    addDriverRunpath $out/bin/hqplayerd
-    $out/bin/hqplayerd --version
-  '';
-
-  passthru = {
-    rygel = rygel-hqplayerd;
-  };
-
-  meta = {
-    # libsoup 2.4 and its dependents (specifically gupnp and gssdp) were
-    # removed due to being insecure and having many known vulnerabilities. this
-    # thus no longer builds. this may be unbroken by updating to hqplayer 6.0,
-    # as it ostensibly removes the need for rygel and gupnp at all.
-    broken = true;
-    homepage = "https://www.signalyst.com/custom.html";
-    description = "High-end upsampling multichannel software embedded HD-audio player";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.unfree;
-    platforms = [ "x86_64-linux" ];
-    maintainers = with lib.maintainers; [ lovesegfault ];
-  };
-}
diff --git a/pkgs/by-name/hq/hqplayerd/rygel.nix b/pkgs/by-name/hq/hqplayerd/rygel.nix
deleted file mode 100644
index d17cd9ad9cd5..000000000000
--- a/pkgs/by-name/hq/hqplayerd/rygel.nix
+++ /dev/null
@@ -1,119 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  meson,
-  ninja,
-  pkg-config,
-  vala,
-  gettext,
-  libxml2,
-  gobject-introspection,
-  wrapGAppsHook3,
-  python3,
-  glib,
-  # gssdp,
-  # gupnp,
-  gupnp-av,
-  gupnp-dlna,
-  gst_all_1,
-  libgee,
-  # libsoup_2_4,
-  gtk3,
-  libmediaart,
-  sqlite,
-  systemdLibs,
-  tinysparql,
-  shared-mime-info,
-  gnome,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "rygel";
-  version = "0.40.4";
-
-  # TODO: split out lib
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "c22K2+hhX2y8j8//mEXcmF/RDhZinaI2tLUtvt8KNIs=";
-  };
-
-  patches = [
-    ./add-option-for-installation-sysconfdir.patch
-  ];
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    vala
-    gettext
-    libxml2
-    gobject-introspection
-    wrapGAppsHook3
-    python3
-  ];
-
-  buildInputs = [
-    glib
-    # gssdp
-    # gupnp
-    gupnp-av
-    gupnp-dlna
-    libgee
-    # libsoup_2_4
-    gtk3
-    libmediaart
-    sqlite
-    systemdLibs
-    tinysparql
-    shared-mime-info
-  ]
-  ++ (with gst_all_1; [
-    gstreamer
-    gst-editing-services
-    gst-plugins-base
-    gst-plugins-good
-    gst-plugins-bad
-    gst-plugins-ugly
-  ]);
-
-  mesonFlags = [
-    "-Dsystemd-user-units-dir=${placeholder "out"}/lib/systemd/user"
-    "-Dapi-docs=false"
-    "--sysconfdir=/etc"
-    "-Dsysconfdir_install=${placeholder "out"}/etc"
-  ];
-
-  doCheck = true;
-
-  postPatch = ''
-    patchShebangs data/xml/process-xml.py
-  '';
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = pname;
-      attrPath = "gnome.${pname}";
-      versionPolicy = "odd-unstable";
-    };
-  };
-
-  meta = {
-    # libsoup 2.4 and its dependents (specifically gupnp and gssdp) were
-    # removed due to being insecure and having many known vulnerabilities. this
-    # thus no longer builds. this derivation might be obsoleted by updating to
-    # hqplayer 6.0, as it ostensibly removes the need for rygel.
-    broken = true;
-    description = "Home media solution (UPnP AV MediaServer) that allows you to easily share audio, video and pictures to other devices";
-    homepage = "https://gitlab.gnome.org/GNOME/rygel";
-    license = lib.licenses.lgpl21Plus;
-    teams = [ lib.teams.gnome ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d4de6527c58f..5a947d982fa4 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1318,6 +1318,7 @@ mapAliases {
   hpe-ltfs = throw "'hpe-ltfs' has been removed because it transitively depends on removed pcre library."; # Added 2026-10-25
   hpmyroom = throw "hpmyroom has been removed because it has been marked as broken since May 2024."; # Added 2025-10-11
   hpp-fcl = throw "'hpp-fcl' has been renamed to/replaced by 'coal'"; # Converted to throw 2025-10-27
+  hqplayerd = throw "'hqplayerd' has been removed because it was broken and depended on many packages which have been removed from Nixpkgs"; # Added 2026-12-29
   hspellDicts = throw "'hspellDicts' has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
   htb-toolkit = throw "'htb-toolkit' has been removed as its upstream repository was deleted."; # Added 2026-09-04
   hterm = throw "'hterm' has been removed as it depended on the deprecated GTK 2 engine."; # Added 2026-08-13
