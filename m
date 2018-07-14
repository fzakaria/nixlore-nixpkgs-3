From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lightdm-web-greeter: Inits at 3.0.0rc2
Date: Sat, 14 Jul 2018 17:55:45 +0000
Message-ID: <43536.patch.bd756855cade@nixpkgs.nixlore.dev>
In-Reply-To: <43536@nixpkgs.nixlore.dev>
References: <43536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43536/commits/bd756855cade904dec64bcd8441942b9e3069244
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../display-managers/lightdm-greeters/web.nix | 114 ++++++++++++++++++
 .../services/x11/display-managers/lightdm.nix |   1 +
 .../lightdm-web-greeter/default.nix           |  75 ++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 4 files changed, 192 insertions(+)
 create mode 100644 nixos/modules/services/x11/display-managers/lightdm-greeters/web.nix
 create mode 100644 pkgs/applications/display-managers/lightdm-web-greeter/default.nix

diff --git a/nixos/modules/services/x11/display-managers/lightdm-greeters/web.nix b/nixos/modules/services/x11/display-managers/lightdm-greeters/web.nix
new file mode 100644
index 000000000000..8fb9ef9ffdd4
--- /dev/null
+++ b/nixos/modules/services/x11/display-managers/lightdm-greeters/web.nix
@@ -0,0 +1,114 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  dmcfg = config.services.xserver.displayManager;
+  ldmcfg = dmcfg.lightdm;
+  cfg = ldmcfg.greeters.web;
+
+  cfgFile = pkgs.writeText "web-greeter-yml" ''
+    #
+    # branding:
+    #     background_images_dir: Path to directory that contains background images for use by themes.
+    #     logo_image:            Path to logo image for use by greeter themes.
+    #     user_image:            Default user image/avatar. This is used by themes when user has no .face image.
+    #
+    # NOTE: Paths must be accessible to the lightdm system user account (so they cannot be anywhere in /home)
+    #
+    branding:
+        background_images_dir: '/run/current-system/sw/share/backgrounds'
+        logo_image: '/run/current-system/sw/share/web-greeter/themes/default/antergos-logo-user.png'
+        user_image: '/run/current-system/sw/share/web-greeter/themes/default/antergos.png'
+
+    #
+    # greeter:
+    #     debug_mode:          Enable debug mode for the greeter as well as greeter themes.
+    #     detect_theme_errors: Provide an option to load a fallback theme when theme errors are detected.
+    #     screensaver_timeout: Blank the screen after this many seconds of inactivity.
+    #     secure_mode:         Don't allow themes to make remote http requests.
+    #     theme:               Greeter theme to use.
+    #     time_format:         A moment.js format string so the greeter can generate localized time for display.
+    #     time_language:       Language to use when displaying the time or "auto" to use the system's language.
+    #
+    # NOTE: See moment.js documentation for format string options: http://momentjs.com/docs/#/displaying/format
+    #
+    greeter:
+        debug_mode: False
+        detect_theme_errors: True
+        screensaver_timeout: 300
+        secure_mode: True
+        theme: ${cfg.theme.name}
+        time_format: LT
+        time_language: auto
+  '';
+
+  inherit (pkgs) stdenv lightdm writeScript writeText;
+
+  theme = cfg.theme.package;
+
+  wrappedWebGreeter = pkgs.runCommand "lightdm-web-greeter"
+    { buildInputs = [ pkgs.makeWrapper ]; }
+    ''
+      # This wrapper ensures that we actually get themes
+      makeWrapper ${pkgs.lightdm-web-greeter}/bin/web-greeter \
+        $out/greeter \
+        --prefix PATH : "${pkgs.glibc.bin}/bin"
+
+      cat - > $out/lightdm-web-greeter.desktop << EOF
+      [Desktop Entry]
+      Name=LightDM Greeter
+      Comment=This runs the LightDM Greeter
+      Exec=$out/greeter
+      Type=Application
+      EOF
+    '';
+
+in
+{
+  options = {
+    services.xserver.displayManager.lightdm.greeters.web = {
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Whether to enable lightdm-web-greeter as the lightdm greeter.
+        '';
+      };
+
+      theme = {
+        package = mkOption {
+          type = types.package;
+          default =      pkgs.lightdm-web-greeter.theme;
+          defaultText = "pkgs.lightdm-web-greeter.theme";
+          description = ''
+            The package path that contains the theme given in the name option.
+          '';
+        };
+
+        name = mkOption {
+          type = types.str;
+          default = "default";
+          description = ''
+            Name of the theme to use for the lightdm-web-greeter.
+          '';
+        };
+      };
+    };
+  };
+
+  config = mkIf (ldmcfg.enable && cfg.enable) {
+    services.xserver.displayManager.lightdm.greeter = mkDefault {
+      package = wrappedWebGreeter;
+      name = "lightdm-web-greeter";
+    };
+    environment.etc."lightdm/web-greeter.yml".source = cfgFile;
+    environment.systemPackages = [
+      cfg.theme.package
+    ];
+    environment.pathsToLink = [
+      "/share/web-greeter"
+    ];
+  };
+}
diff --git a/nixos/modules/services/x11/display-managers/lightdm.nix b/nixos/modules/services/x11/display-managers/lightdm.nix
index 206ede227efa..1b802c8a84b8 100644
--- a/nixos/modules/services/x11/display-managers/lightdm.nix
+++ b/nixos/modules/services/x11/display-managers/lightdm.nix
@@ -73,6 +73,7 @@ in
   imports = [
     ./lightdm-greeters/gtk.nix
     ./lightdm-greeters/mini.nix
+    ./lightdm-greeters/web.nix
   ];
 
   options = {
diff --git a/pkgs/applications/display-managers/lightdm-web-greeter/default.nix b/pkgs/applications/display-managers/lightdm-web-greeter/default.nix
new file mode 100644
index 000000000000..eb34fb0a3651
--- /dev/null
+++ b/pkgs/applications/display-managers/lightdm-web-greeter/default.nix
@@ -0,0 +1,75 @@
+{ lib
+, fetchFromGitHub
+, makeWrapper
+, buildPythonApplication
+, whither
+, zip
+, pygobject3
+, lightdm
+, gobjectIntrospection
+, qt5
+}:
+
+let
+  inherit (qt5) qtbase;
+in
+buildPythonApplication rec {
+  version = "3.0.0rc2";
+  name = "lightdm-web-greeter-${version}";
+
+  outputs = [ "out" "theme" ];
+
+  src = fetchFromGitHub {
+    owner = "Antergos";
+    repo = "web-greeter";
+    rev = "${version}";
+    sha256 = "1mhqnvc77m483sm4mj08qq1gzidkfkgn7xhaj3dgs65lndsxrwnn";
+  };
+
+  phases = [ "unpackPhase" "patchPhase" "installPhase" "fixupPhase" ];
+
+  postPatch = ''
+    patchShebangs build/utils.sh
+  '';
+
+  buildInputs = [
+    zip
+    whither
+    makeWrapper
+    pygobject3
+    lightdm
+    qtbase
+  ];
+
+  nativeBuildInputs = [
+    gobjectIntrospection
+  ];
+
+  installPhase = ''
+    make -j1 \
+      PREFIX="/" \
+      DESTDIR="$out" \
+      themes_dir="/run/current-system/sw/share/web-greeter/themes" \
+      install
+
+    patchShebangs $out/bin/
+
+    wrapProgram $out/bin/web-greeter \
+      --set QT_PLUGIN_PATH ${qtbase.bin}/${qtbase.qtPluginPrefix} \
+      --set QTWEBENGINE_CHROMIUM_FLAGS "--enable-logging --log-level=0 --v=1" \
+      --prefix PYTHONPATH      : "$PYTHONPATH" \
+      --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH"
+
+    # Move themes into `theme`
+    mkdir -p $theme/share/
+    # _vendor is needed :(
+    mv -v $out/share/web-greeter $theme/share/
+  '';
+
+  meta = with lib; {
+    homepage = https://github.com/Antergos/web-greeter;
+    platforms = platforms.linux;
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ samueldr ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bac7166a1fc4..c200264173a4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18246,6 +18246,8 @@ with pkgs;
     inherit (xfce) exo;
   };
 
+  lightdm-web-greeter = python3Packages.callPackage ../applications/display-managers/lightdm-web-greeter { };
+
   lightdm-mini-greeter = callPackage ../applications/display-managers/lightdm-mini-greeter { };
 
   slic3r = callPackage ../applications/misc/slic3r { };
