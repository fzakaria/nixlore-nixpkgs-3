From: "Martin Milata" <martin@martinmilata.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] nixos/loolwsd: init
Date: Thu, 09 Jan 2020 18:02:07 +0000
Message-ID: <77383.patch.b59ba1e35a25@nixpkgs.nixlore.dev>
In-Reply-To: <77383@nixpkgs.nixlore.dev>
References: <77383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77383/commits/b59ba1e35a251d63822ce8b95dcd8e1f6f9e027d
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add LibreOffice WebSocket Daemon.
---
 nixos/modules/module-list.nix                 |   1 +
 .../services/web-apps/loolwsd/default.nix     | 245 ++++++++++++++++++
 .../loolwsd/loolwsd-systemplate-setup-nixos   |  32 +++
 nixos/modules/services/web-apps/nextcloud.xml |  58 +++++
 4 files changed, 336 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/loolwsd/default.nix
 create mode 100755 nixos/modules/services/web-apps/loolwsd/loolwsd-systemplate-setup-nixos

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f226194efd56..6734ace00d1a 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -900,6 +900,7 @@
   ./services/web-apps/keycloak.nix
   ./services/web-apps/limesurvey.nix
   ./services/web-apps/mastodon.nix
+  ./services/web-apps/loolwsd
   ./services/web-apps/mattermost.nix
   ./services/web-apps/mediawiki.nix
   ./services/web-apps/miniflux.nix
diff --git a/nixos/modules/services/web-apps/loolwsd/default.nix b/nixos/modules/services/web-apps/loolwsd/default.nix
new file mode 100644
index 000000000000..f160a971e89c
--- /dev/null
+++ b/nixos/modules/services/web-apps/loolwsd/default.nix
@@ -0,0 +1,245 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+let
+  user = "lool";
+  group = "lool";
+  dataDir = "/var/lib/lool";
+  cfg = config.services.loolwsd;
+  pkg = cfg.package;
+  corePkg = pkg.passthru.libreoffice;
+  subdir = corePkg.pname;
+  cmdLineOpts = {
+    sys_template_path = "${dataDir}/systemplate";
+    child_root_path = "${dataDir}/child-roots";
+    file_server_root_path = "${pkg}/share/loolwsd";
+    "net.listen" = "loopback";
+    "ssl.enable" = false;
+    "ssl.termination" = true;
+    "logging.level" = "information";
+    "logging.anonymize.anonymize_user_data" = true;
+    # LO treats allowed_languages as a list of prefixes, by taking the first two letters we
+    # should be able to avoid mismatches of package name with the corresponding locale name
+    "allowed_languages" = concatMapStringsSep " " (builtins.substring 0 2) cfg.dictionaries;
+  } // cfg.settings;
+  cmdLineVal = v: if v == true then "true" else if v == false then "false" else escapeShellArg v;
+
+  sysTemplateSetup = ./loolwsd-systemplate-setup-nixos;
+in
+{
+  options.services.loolwsd = with types; {
+    enable = mkEnableOption "LibreOffice Online websocket daemon";
+
+    configFile = mkOption {
+      type = path;
+      default = "${pkg}/etc/loolwsd/loolwsd.xml";
+      defaultText = "\${config.services.loolwsd.package}/etc/loolwsd/loolwsd.xml";
+      description = ''
+        Path to loolwsd configuration file.
+      '';
+    };
+
+    settings = mkOption {
+      type = attrsOf (oneOf [ str bool int ]);
+      default = {};
+      example = literalExample ''
+        { "logging.level" = "trace"; }
+      '';
+      description = ''
+        Additional settings passed to loolwsd with the --override option.
+      '';
+    };
+
+    package = mkOption {
+      type = package;
+      default = pkgs.libreoffice-online;
+      defaultText = "pkgs.libreoffice-online";
+      relatedPackages = [ "libreoffice-online" ];
+      description = ''
+        LibreOffice Online package.
+      '';
+    };
+
+    dictionaries = mkOption {
+      type = listOf str;
+      default = [];
+      example = [ "en_GB-ize" "cs_CZ" ];
+      description = ''
+        List of Hunspell dictionaries to include for spellchecking functionality.
+
+        The values must be names of attributes in <varname>pkgs.hunspellDicts</varname>.
+      '';
+    };
+
+    proxy = {
+      enable = mkEnableOption "nginx proxy for loolwsd daemon";
+
+      hostname = mkOption {
+        type = str;
+        example = "lool.example.com";
+        description = ''
+          Hostname that will be used to access loolwsd.
+
+          This automatically enables <option>forceSSL</option> and <option>forceSSL</option>
+          for the corresponding virtual host. You can customize the virtual host using
+          <option>services.nginx.virtualHosts.&lt;hostname&gt;</option>.
+
+          When using with Nextcloud it is safe to set this to the value of
+          <option>services.nextcloud.hostName</option>.
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    assertions = map (dict: {
+      assertion = hasAttr dict pkgs.hunspellDicts;
+      message = "dictionary package pkgs.hunspellDicts.${dict} does not exist";
+    }) cfg.dictionaries;
+
+    environment.systemPackages = [ pkg ]; # for manual pages
+
+    # All system-wide configured (ttf) fonts are provided. You can add more using fonts.fonts.
+    fonts.fontconfig.enable = true;
+    fonts.enableDefaultFonts = true;
+
+    systemd.services.loolwsd = {
+      path = [ pkgs.nix ];
+      description = "LibreOffice Online WebSocket Daemon";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+
+      environment = {
+        LOOL_FORKIT_PATH = "/run/wrappers/bin/loolforkit";
+        DICPATH = concatMapStringsSep ":" (d: "${pkgs.hunspellDicts.${d}}/share/hunspell") cfg.dictionaries;
+      };
+
+      # The chroot template is copied to /var/lib/lool so that loolwsd can hardlink it to child roots.
+      # Libreoffice lib directory (lotemplate) is kept separately because loolwsd expects that.
+      preStart = ''
+        rm -rf ${dataDir}/child-roots/*
+        if [ ! -L ${dataDir}/core  ] || [ "$(readlink ${dataDir}/core)" != "${corePkg}" ]; then
+          echo "Matching LibreOffice version not found, reinitializing systemplate, this may take a while ..."
+          rm -rf ${dataDir}/{core,systemplate,lotemplate}
+
+          ${pkgs.runtimeShell} ${sysTemplateSetup} ${dataDir}/systemplate ${corePkg}/lib/${subdir}
+          find ${dataDir}/systemplate -type d -exec chmod u+wx '{}' +
+          mv ${dataDir}/systemplate${corePkg}/lib/${subdir} ${dataDir}/lotemplate
+          rm -rf ${dataDir}/systemplate${corePkg}
+
+          ln -s ${corePkg} ${dataDir}/core
+        fi
+      '';
+
+      serviceConfig = {
+        User = user;
+        Group = group;
+        WorkingDirectory = dataDir;
+        ExecStart = ''
+          ${pkg}/bin/loolwsd \
+            --version \
+            --config-file=${cfg.configFile} \
+            ${concatStringsSep " \\\n  " (flip mapAttrsToList cmdLineOpts (name: value: "-o:${name}=${cmdLineVal value}"))}
+        '';
+
+        KillMode = "control-group";
+        KillSignal = "SIGINT";
+        Restart = "always";
+
+        TimeoutStartSec = "20min"; # initializing systemplate sometimes takes a lot of time
+        TimeoutStopSec = "120s";
+
+        StateDirectory = "lool";
+        StateDirectoryMode = "0750";
+
+        # As LOOL security model relies on file-based capabilities we can't use
+        # NoNewPrivileges which is needed for most other sandboxing options.
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        PrivateTmp = true;
+        ProtectControlGroups = true;
+
+        # The CAP_SETPCAP is implicitly added by security.wrappers and
+        # execve(loolforkit) returns EPERM unless it's also included here.
+        CapabilityBoundingSet = [ "CAP_CHOWN" "CAP_FOWNER" "CAP_MKNOD" "CAP_SYS_CHROOT" "CAP_SETPCAP" ];
+      };
+    };
+
+    security.wrappers = {
+      loolforkit = {
+        source = "${pkg}/bin/loolforkit";
+        capabilities = "cap_chown,cap_fowner,cap_mknod,cap_sys_chroot=ep";
+      };
+    };
+
+    systemd.tmpfiles.rules = [
+      "d ${dataDir}             0750 ${user} ${group} -   -"
+      "d ${dataDir}/systemplate 0750 ${user} ${group} -   -"
+      "d ${dataDir}/child-roots 0750 ${user} ${group} -   -"
+      "d /var/cache/loolwsd     0750 ${user} ${group} 10d -"
+    ];
+
+    users.users.${user} = {
+      group = group;
+      home = dataDir;
+      isSystemUser = true;
+    };
+
+    users.groups.${group} = {};
+
+    services.nginx = mkIf cfg.proxy.enable {
+      enable = true;
+
+      virtualHosts.${cfg.proxy.hostname} = mkIf cfg.proxy.enable {
+        forceSSL = mkDefault true;
+        enableACME = mkDefault true;
+
+        # extraConfig is used instead of location."..." attributes because the latter does not
+        # preserve the order of the locations which matters if regular expressions are used.
+        extraConfig = ''
+          # static files
+          location ^~ /loleaflet {
+              proxy_pass http://[::1]:9980;
+              proxy_set_header Host $host;
+          }
+
+          # WOPI discovery URL
+          location ^~ /hosting/discovery {
+              proxy_pass http://[::1]:9980;
+              proxy_set_header Host $host;
+          }
+
+          # Capabilities
+          location ^~ /hosting/capabilities {
+              proxy_pass http://[::1]:9980;
+              proxy_set_header Host $host;
+          }
+
+          # main websocket
+          location ~ ^/lool/(.*)/ws$ {
+              proxy_pass http://[::1]:9980;
+              proxy_set_header Upgrade $http_upgrade;
+              proxy_set_header Connection "Upgrade";
+              proxy_set_header Host $host;
+              proxy_read_timeout 36000s;
+          }
+
+          # download, presentation and image upload
+          location ~ ^/lool {
+              proxy_pass http://[::1]:9980;
+              proxy_set_header Host $host;
+          }
+
+          # Admin Console websocket
+          location ^~ /lool/adminws {
+              proxy_pass http://[::1]:9980;
+              proxy_set_header Upgrade $http_upgrade;
+              proxy_set_header Connection "Upgrade";
+              proxy_set_header Host $host;
+              proxy_read_timeout 36000s;
+          }
+        '';
+      };
+    };
+  };
+}
diff --git a/nixos/modules/services/web-apps/loolwsd/loolwsd-systemplate-setup-nixos b/nixos/modules/services/web-apps/loolwsd/loolwsd-systemplate-setup-nixos
new file mode 100755
index 000000000000..8ae3522cef64
--- /dev/null
+++ b/nixos/modules/services/web-apps/loolwsd/loolwsd-systemplate-setup-nixos
@@ -0,0 +1,32 @@
+#!/bin/bash
+
+test $# -eq 2 || { echo "Usage: $0 <chroot template directory for system libs to create> <LO installation directory>"; exit 1; }
+
+CHROOT=$1
+INSTDIR=$2
+
+test -d "$INSTDIR" || { echo "No such directory: $INSTDIR"; exit 1; }
+
+mkdir -p "$CHROOT" || exit 1
+
+CHROOT=$(cd "$CHROOT" && pwd)
+INSTDIR=$(cd "$INSTDIR" && pwd)
+
+cd / || exit 1
+
+mkdir -p "$CHROOT/etc"
+cp -af \
+        /etc/static/hosts \
+        /etc/static/nsswitch.conf \
+        /etc/static/fonts \
+        /etc/resolv.conf \
+        "$CHROOT/etc"
+
+mkdir -p "$CHROOT/nix/store"
+cp -af $(nix-store --query --requisites "$INSTDIR" /etc/fonts) "$CHROOT/nix/store"
+
+mkdir -p "$CHROOT/tmp"
+
+cd "$CHROOT" || exit 1
+
+exit 0
diff --git a/nixos/modules/services/web-apps/nextcloud.xml b/nixos/modules/services/web-apps/nextcloud.xml
index 83a6f68edcbf..469c22fbf63c 100644
--- a/nixos/modules/services/web-apps/nextcloud.xml
+++ b/nixos/modules/services/web-apps/nextcloud.xml
@@ -84,6 +84,64 @@
 </para>
 
  </section>
+
+ <section xml:id="module-services-nextcloud-office-suite">
+  <title>Document editing</title>
+
+  <para>
+   With Nextcloud you can collaboratively edit office documents using the
+   <link xlink:href="https://apps.nextcloud.com/apps/richdocuments">Collabora Online</link> application.
+   The application needs to connect to a backend service which can be installed either using
+   <link xlink:href="https://www.collaboraoffice.com/code/">one of the official package formats</link>,
+   or you can run it on your NixOS system directly.
+  </para>
+
+  <para>
+   To run the backend directly on your NixOS installation you need to enable the
+   <link linkend="opt-services.loolwsd.enable">LibreOffice WebSocket daemon service</link>.
+   By default the service listens on localhost on TCP port 9980 - it is recommended to use reverse proxy
+   with TLS support to access the service:
+   <programlisting>
+   { config, pkgs, ... }: {
+     services.loolwsd = {
+       <link linkend="opt-services.loolwsd.enable">enable</link> = true;
+       <link linkend="opt-services.loolwsd.proxy.enable">proxy.enable</link> = true;
+       <link linkend="opt-services.loolwsd.proxy.hostname">proxy.hostname</link> = config.services.nextcloud.hostName;
+     };
+
+     services.nginx = {
+       virtualHosts."${config.services.nextcloud.hostName}" = {
+         <link linkend="opt-services.nginx.virtualHosts._name_.forceSSL">forceSSL</link> = true;
+         <link linkend="opt-services.nginx.virtualHosts._name_.enableACME">enableACME</link> = true;
+       };
+     };
+   }
+   </programlisting>
+  </para>
+
+  <para>
+   Once the service is running you can proceed as follows:
+  <itemizedlist>
+   <listitem><para>Log in to your Nextcloud service as administrator and go to the <emphasis>Apps</emphasis> settings</para></listitem>
+   <listitem><para><emphasis>Download and enable</emphasis> the <link xlink:href="https://apps.nextcloud.com/apps/richdocuments">Collabora Online</link> application</para></listitem>
+   <listitem><para>Go to <emphasis>Settings > Administration > Collabora Online</emphasis></para></listitem>
+   <listitem><para>Enter <literal>https://&lt;hostname&gt;</literal> to the <emphasis>URL (and Port) of Collabora Online-server</emphasis> text field</para></listitem>
+   <listitem><para>Check <emphasis>Disable certificate verification</emphasis> if using self-signed certificate</para></listitem>
+  </itemizedlist>
+  </para>
+
+  <warning>
+   <para>Some features (such as <emphasis>Insert > Image ...</emphasis>) may not work if you are using self-signed certificate.</para>
+  </warning>
+  <warning>
+   <para>Please note that the daemon has hardcoded limit of 10 concurrent documents and 20 connections.
+   If this limit is removed, you may have to change the name of the project to not include LibreOffice
+   or Collabora, especially if you intend to make it available outside your organisation. See
+   <link xlink:href="https://www.libreoffice.org/download/libreoffice-online/">Document Foundations's trademark policy</link>
+   for details.</para>
+  </warning>
+ </section>
+
  <section xml:id="module-services-nextcloud-pitfalls-during-upgrade">
   <title>Pitfalls</title>
 
