From: "Jaka Hudoklin" <jaka@x-truder.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] modules/xrdp: refactor
Date: Wed, 01 Apr 2020 05:50:56 +0000
Message-ID: <83928.patch.b49f0de3d942@nixpkgs.nixlore.dev>
In-Reply-To: <83928@nixpkgs.nixlore.dev>
References: <83928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83928/commits/b49f0de3d942580e2ec801eb616c09a898a7c6b7
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- make configuration more explicit
- simplify xrdp package
- put configuration to /etc and use `environment.etc`
- integrate with nixos xserver sessions
- run xrdp and xrdp-sesman as forking daemons
- use syslog for logging
---
 nixos/modules/services/networking/xrdp.nix    | 333 +++++++++++++++---
 nixos/tests/xrdp.nix                          |   3 +-
 .../networking/remote/xrdp/default.nix        |  28 +-
 3 files changed, 298 insertions(+), 66 deletions(-)

diff --git a/nixos/modules/services/networking/xrdp.nix b/nixos/modules/services/networking/xrdp.nix
index b7dd1c5d99dd..0614695d9d51 100644
--- a/nixos/modules/services/networking/xrdp.nix
+++ b/nixos/modules/services/networking/xrdp.nix
@@ -4,40 +4,59 @@ with lib;
 
 let
   cfg = config.services.xrdp;
-  confDir = pkgs.runCommand "xrdp.conf" { preferLocalBuild = true; } ''
-    mkdir $out
-
-    cp ${cfg.package}/etc/xrdp/{km-*,xrdp,sesman,xrdp_keyboard}.ini $out
-
-    cat > $out/startwm.sh <<EOF
-    #!/bin/sh
-    . /etc/profile
-    ${cfg.defaultWindowManager}
-    EOF
-    chmod +x $out/startwm.sh
-
-    substituteInPlace $out/xrdp.ini \
-      --replace "#rsakeys_ini=" "rsakeys_ini=/run/xrdp/rsakeys.ini" \
-      --replace "certificate=" "certificate=${cfg.sslCert}" \
-      --replace "key_file=" "key_file=${cfg.sslKey}" \
-      --replace LogFile=xrdp.log LogFile=/dev/null \
-      --replace EnableSyslog=true EnableSyslog=false
-
-    substituteInPlace $out/sesman.ini \
-      --replace LogFile=xrdp-sesman.log LogFile=/dev/null \
-      --replace EnableSyslog=1 EnableSyslog=0
-
-    # Ensure that clipboard works for non-ASCII characters
-    sed -i -e '/.*SessionVariables.*/ a\
-    LANG=${config.i18n.defaultLocale}\
-    LOCALE_ARCHIVE=${config.i18n.glibcLocales}/lib/locale/locale-archive
-    ' $out/sesman.ini
+  sessionData = config.services.xserver.displayManager.sessionData;
+
+  toINI = generators.toINI {};
+  mkParams = concatMapStringsSep "\n" (param: "param=${param}");
+
+  xrdpIni = toINI {
+    Globals = cfg.globals;
+    Logging = cfg.logging;
+    Channels = cfg.channels;
+    Xorg = cfg.sessions.xorg;
+  };
+
+  sesmanIni = (toINI {
+    Globals = cfg.sesman.globals;
+    Security = cfg.sesman.security;
+    Logging = cfg.sesman.logging;
+    Sessions = cfg.sesman.sessions;
+    Chansrv = cfg.sesman.chansrv;
+    SessionVariables = cfg.sesman.sessionVariables;
+  }) + ''
+    [Xorg]
+    ${mkParams cfg.sesman.xorg.params}
+  '';
+
+  startwm = pkgs.writeScript "startwm.sh" ''
+    #! ${pkgs.bash}/bin/bash
+
+    # get session desktop file
+    session_desktop_file=${sessionData.desktops}/share/xsessions/${cfg.sessionName}.desktop
+
+    # parse Exec from desktop file, so we can start session
+    session_command=$(grep '^Exec' $session_desktop_file | tail -1 | sed 's/^Exec=//' | sed 's/%.//' | sed 's/^"//g' | sed 's/" *$//g')
+
+    ${cfg.sessionCommand}
   '';
-in
-{
+
+  # keyboard map files
+  kmFiles = filterAttrs (k: _: hasPrefix "km-" k) (builtins.readDir "${cfg.package}/etc/xrdp");
+
+  mkAllOptionDefault = mapAttrs (_: mkOptionDefault);
+
+  stringIntOrBool = with types; nullOr (either (either str int) bool);
+
+in {
 
   ###### interface
 
+  imports = [
+    (mkRenamedOptionModule
+      ["services" "xrdp" "defaultWindowManager"]
+      ["services" "xrdp" "sessionCommand"])
+  ];
+
   options = {
 
     services.xrdp = {
@@ -81,24 +100,230 @@ in
         '';
       };
 
-      defaultWindowManager = mkOption {
+      sessionName = mkOption {
+        type = types.str;
+        default = sessionData.autologinSession;
+        defaultText = "default desktop session";
+        description = ''
+          Name of the session to be launched.
+        '';
+      };
+
+      sessionCommand = mkOption {
         type = types.str;
-        default = "xterm";
+        default = ''${sessionData.wrapper} "$session_command"'';
+        defaultText = "sessionWrapper $session_command";
         example = "xfce4-session";
         description = ''
-          The script to run when user log in, usually a window manager, e.g. "icewm", "xfce4-session"
-          This is per-user overridable, if file ~/startwm.sh exists it will be used instead.
+          Command to run to start session.
         '';
       };
 
+      globals = mkOption {
+        type = types.attrsOf stringIntOrBool;
+        default = {};
+        description = "Global configuration option.";
+      };
+
+      logging = mkOption {
+        type = types.attrsOf stringIntOrBool;
+        default = {};
+        description = "Logging configuration options.";
+      };
+
+      channels = mkOption {
+        type = types.attrsOf types.bool;
+        default = {};
+        description = "Attribute set of channels to enable.";
+      };
+
+      sessions = {
+        xorg = mkOption {
+          type = types.attrsOf stringIntOrBool;
+          default = {};
+          description = "Attribute set of Xorg session options.";
+        };
+      };
+
+      sesman = {
+        globals = mkOption {
+          type = types.attrsOf stringIntOrBool;
+          default = {};
+          description = "Xrdp sesman global configuration options.";
+        };
+
+        security = mkOption {
+          type = types.attrsOf stringIntOrBool;
+          default = {};
+          description = "Xrdp sesman security configuration options.";
+        };
+
+        logging = mkOption {
+          type = types.attrsOf stringIntOrBool;
+          default = {};
+          description = "Xrdp sesman logging configuration options.";
+        };
+
+        sessions = mkOption {
+          type = types.attrsOf stringIntOrBool;
+          default = {};
+          description = "Attribute set of session options.";
+        };
+
+        chansrv = mkOption {
+          type = types.attrsOf stringIntOrBool;
+          default = {};
+          description = "Attribute set of chansrv options.";
+        };
+
+        xorg = {
+          modules = mkOption {
+            type = types.listOf types.package;
+            default = with pkgs; [ xorgxrdp xorg.xorgserver ];
+            description = ''
+              Packages to be added to the module search path of the X server.
+            '';
+          };
+
+          configFile = mkOption {
+            type = types.path;
+            default = "${pkgs.xorgxrdp}/etc/X11/xrdp/xorg.conf";
+            description = ''
+              Path to xorg configuration.
+            '';
+          };
+
+          params = mkOption {
+            type = types.listOf types.str;
+            default = [];
+            description = "Lits of additional xorg parameters.";
+          };
+        };
+
+        sessionVariables = mkOption {
+          type = types.attrsOf types.str;
+          description = "Attribute set of session variables to pass to session";
+        };
+      };
     };
   };
 
-
   ###### implementation
 
   config = mkIf cfg.enable {
 
+    services.xrdp = {
+      globals = mkAllOptionDefault {
+        ini_version = 1;
+        fork = true;
+        port = cfg.port;
+        use_vsock = false;
+        tcp_nodelay = true;
+        tcp_keepalive = true;
+
+        security_layer = "negotiate";
+        crypt_level = "none";
+        certificate = cfg.sslCert;
+        key_file = cfg.sslKey;
+
+        allow_channels = true;
+        allow_multimon = true;
+        bitmap_cache = true;
+        bitmap_compression = true;
+        bulk_compression = true;
+        max_bpp = 32;
+        new_cursor = true;
+        use_fastpath = "both";
+      };
+
+      channels = mkAllOptionDefault {
+        rdpdr = true;
+        rdpsnd = true;
+        drdynvc = true;
+        cliprdr = true;
+        rail = true;
+        xrdpvr = true;
+        tcutils = true;
+      };
+
+      logging = mkAllOptionDefault {
+        LogFile = "/dev/null";
+        LogLevel = "DEBUG";
+        EnableSyslog = true;
+        SyslogLevel = "DEBUG";
+      };
+
+      sessions = {
+        xorg = mkAllOptionDefault {
+          name = "Xorg";
+          lib = "libxup.so";
+          username = "ask";
+          password = "ask";
+          ip = "127.0.0.1";
+          sesmanport = 3350;
+          code = 20;
+        };
+      };
+
+      sesman = {
+        globals = mkAllOptionDefault {
+          ListenAddress = "127.0.0.1";
+          ListenPort = 3350;
+          EnableUserWindowManager = true;
+          UserWindowManager = "startwm.sh";
+          DefaultWindowManager = "startwm.sh";
+        };
+
+        security = mkAllOptionDefault {
+          AllowRootLogin = true;
+          MaxLoginRetry = 4;
+          TerminalServerUsers = "tsusers";
+          TerminalServerAdmins = "tsadmins";
+          AlwaysGroupCheck = false;
+        };
+
+        sessions = mkAllOptionDefault {
+          X11DisplayOffset = 10;
+          MaxSessions = 50;
+          KillDisconnected = true;
+          DisconnectedTimeLimit = 0;
+          IdleTimeLimit = 0;
+          Policy = "Default";
+        };
+
+        logging = mkAllOptionDefault {
+          LogFile = "/dev/null";
+          LogLevel = "DEBUG";
+          EnableSyslog = true;
+          SyslogLevel = "DEBUG";
+        };
+
+        chansrv = mkAllOptionDefault {
+          FuseMountName = "thinclient_drives";
+          FileUmask = 077;
+        };
+
+        sessionVariables = {
+          PULSE_SCRIPT = mkOptionDefault "/etc/xrdp/pulse/default.pa";
+        };
+
+        xorg = {
+          params = [
+            "${pkgs.xorg.xorgserver}/bin/Xorg"
+            "-modulepath"
+            "${concatMapStringsSep "," (x: "${x}/lib/xorg/modules") cfg.sesman.xorg.modules}"
+            "-config"
+            cfg.sesman.xorg.configFile
+            "-noreset"
+            "-nolisten"
+            "tcp"
+            "-logfile"
+            ".xorgxrdp.%s.log"
+          ];
+        };
+      };
+    };
+
     # xrdp can run X11 program even if "services.xserver.enable = false"
     xdg = {
       autostart.enable = true;
@@ -109,13 +334,28 @@ in
 
     fonts.enableDefaultFonts = mkDefault true;
 
+    environment.etc = {
+      "xrdp/xrdp.ini".text = xrdpIni;
+      "xrdp/sesman.ini".text = sesmanIni;
+      "xrdp/startwm.sh".source = startwm;
+
+      "xrdp/xrdp_keyboard.ini".source = "${cfg.package}/etc/xrdp/xrdp_keyboard.ini";
+      "xrdp/pulse/default.pa".source = "${cfg.package}/etc/xrdp/pulse/default.pa";
+    } // (mapAttrs (k: _: {
+      target = "xrdp/${k}";
+      source = "${pkgs.xrdp}/etc/xrdp/${k}";
+    }) kmFiles);
+
     systemd = {
       services.xrdp = {
         wantedBy = [ "multi-user.target" ];
-        after = [ "network.target" ];
+        after = [ "network.target" "xrdp-sesman.service" ];
         description = "xrdp daemon";
-        requires = [ "xrdp-sesman.service" ];
         preStart = ''
+          # create run directory
+          mkdir -p /run/xrdp
+          chown xrdp:xrdp /run/xrdp
+
           # prepare directory for unix sockets (the sockets will be owned by loggedinuser:xrdp)
           mkdir -p /tmp/.xrdp || true
           chown xrdp:xrdp /tmp/.xrdp
@@ -132,27 +372,40 @@ in
             chown root:xrdp ${cfg.sslKey} ${cfg.sslCert}
             chmod 440 ${cfg.sslKey} ${cfg.sslCert}
           fi
+
+          # generate rsa keys
           if [ ! -s /run/xrdp/rsakeys.ini ]; then
             mkdir -p /run/xrdp
             ${cfg.package}/bin/xrdp-keygen xrdp /run/xrdp/rsakeys.ini
           fi
         '';
         serviceConfig = {
+          Type = "forking";
+          PIDFile = "/run/xrdp/xrdp.pid";
+          ExecStart = "${cfg.package}/bin/xrdp";
+          ExecStop = "${cfg.package}/bin/xrdp --kill";
           User = "xrdp";
           Group = "xrdp";
           PermissionsStartOnly = true;
-          ExecStart = "${cfg.package}/bin/xrdp --nodaemon --port ${toString cfg.port} --config ${confDir}/xrdp.ini";
         };
       };
 
       services.xrdp-sesman = {
         wantedBy = [ "multi-user.target" ];
         after = [ "network.target" ];
+        bindsTo = [ "xrdp.service" ];
         description = "xrdp session manager";
         restartIfChanged = false; # do not restart on "nixos-rebuild switch". like "display-manager", it can have many interactive programs as children
+        preStart = ''
+          # create run directory
+          mkdir -p /run/xrdp
+          chown xrdp:xrdp /run/xrdp
+        '';
         serviceConfig = {
-          ExecStart = "${cfg.package}/bin/xrdp-sesman --nodaemon --config ${confDir}/sesman.ini";
-          ExecStop  = "${pkgs.coreutils}/bin/kill -INT $MAINPID";
+          Type = "forking";
+          PIDFile = "/run/xrdp/xrdp-sesman.pid";
+          ExecStart = "${cfg.package}/bin/xrdp-sesman";
+          ExecStop  = "${cfg.package}/bin/xrdp-sesman --kill";
         };
       };
 
diff --git a/nixos/tests/xrdp.nix b/nixos/tests/xrdp.nix
index 6d7f2b9249ff..f42790bbe012 100644
--- a/nixos/tests/xrdp.nix
+++ b/nixos/tests/xrdp.nix
@@ -8,7 +8,7 @@ import ./make-test-python.nix ({ pkgs, ...} : {
     server = { pkgs, ... }: {
       imports = [ ./common/user-account.nix ];
       services.xrdp.enable = true;
-      services.xrdp.defaultWindowManager = "${pkgs.xterm}/bin/xterm";
+      services.xserver.desktopManager.xterm.enable = true;
       networking.firewall.allowedTCPPorts = [ 3389 ];
     };
 
@@ -17,7 +17,6 @@ import ./make-test-python.nix ({ pkgs, ...} : {
       test-support.displayManager.auto.user = "alice";
       environment.systemPackages = [ pkgs.freerdp ];
       services.xrdp.enable = true;
-      services.xrdp.defaultWindowManager = "${pkgs.icewm}/bin/icewm";
     };
   };
 
diff --git a/pkgs/applications/networking/remote/xrdp/default.nix b/pkgs/applications/networking/remote/xrdp/default.nix
index 0cfb71b45d15..e06c5e5e79cf 100644
--- a/pkgs/applications/networking/remote/xrdp/default.nix
+++ b/pkgs/applications/networking/remote/xrdp/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchFromGitHub, fetchpatch
 , pkgconfig, which, autoconf, automake, libtool, nasm, perl
-, openssl, systemd, pam, fuse, libjpeg, libopus, pixman, xorg, xorgxrdp }:
+, openssl, systemd, pam, fuse, libjpeg, libopus, pixman, xorg }:
 
 stdenv.mkDerivation rec {
   version = "0.9.12";
@@ -51,6 +51,9 @@ stdenv.mkDerivation rec {
     "--enable-opus"
   ];
 
+  # redefine pid path, so xrdp can write it without being root
+  NIX_CFLAGS_COMPILE = [ ''-DXRDP_PID_PATH="/run/xrdp"'' ];
+
   installFlags = [ "DESTDIR=$(out)" "prefix=" ];
 
   postInstall = ''
@@ -58,29 +61,6 @@ stdenv.mkDerivation rec {
     rm $out/etc/xrdp/{rsakeys.ini,key.pem,cert.pem}
 
     cp $src/keygen/openssl.conf $out/share/xrdp/openssl.conf
-
-    substituteInPlace $out/etc/xrdp/sesman.ini --replace /etc/xrdp/pulse $out/etc/xrdp/pulse
-
-    # remove all session types except Xorg (they are not supported by this setup)
-    ${perl}/bin/perl -i -ne 'print unless /\[(X11rdp|Xvnc|console|vnc-any|sesman-any|rdp-any|neutrinordp-any)\]/ .. /^$/' $out/etc/xrdp/xrdp.ini
-
-    # remove all session types and then add Xorg
-    ${perl}/bin/perl -i -ne 'print unless /\[(X11rdp|Xvnc|Xorg)\]/ .. /^$/' $out/etc/xrdp/sesman.ini
-
-    cat >> $out/etc/xrdp/sesman.ini <<EOF
-
-    [Xorg]
-    param=${xorg.xorgserver}/bin/Xorg
-    param=-modulepath
-    param=${xorgxrdp}/lib/xorg/modules,${xorg.xorgserver}/lib/xorg/modules
-    param=-config
-    param=${xorgxrdp}/etc/X11/xrdp/xorg.conf
-    param=-noreset
-    param=-nolisten
-    param=tcp
-    param=-logfile
-    param=.xorgxrdp.%s.log
-    EOF
   '';
 
   enableParallelBuilding = true;
