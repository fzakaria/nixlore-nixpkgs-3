From: "Julien Moutinho" <julm@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/openfire: init
Date: Thu, 31 Dec 2026 07:00:11 +0000
Message-ID: <609727.patch.157ba0aa82db@nixpkgs.nixlore.dev>
In-Reply-To: <609727@nixpkgs.nixlore.dev>
References: <609727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609727/commits/157ba0aa82dbdc59886a0dae5725f816534497b5
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: deepseek-v4.1-flash
---
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/rename.nix                      |   4 -
 .../modules/services/networking/openfire.nix  | 468 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/openfire.nix                      | 191 +++++++
 .../op/openfire-galene-plugin/package.nix     |   1 +
 .../op/openfire-rest-api-plugin/package.nix   |   1 +
 pkgs/by-name/op/openfire/mk-plugin.nix        |  71 +--
 pkgs/by-name/op/openfire/package.nix          |  32 +-
 10 files changed, 734 insertions(+), 38 deletions(-)
 create mode 100644 nixos/modules/services/networking/openfire.nix
 create mode 100644 nixos/tests/openfire.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index ff718959e39f..cfdc53c3fce3 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -30,6 +30,8 @@
 
 - [makima](https://github.com/cyber-sushi/makima), a daemon to remap keyboards, mice, controllers and tablets. Available as [services.makima](#opt-services.makima.enable).
 
+- [Openfire](https://www.igniterealtime.org/projects/openfire/), an XMPP server. Available as [services.openfire](#opt-services.openfire.enable).
+
 ## Backward Incompatibilities {#sec-release-27.05-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 27a7e6fa98b7..39dc0bc0ee82 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1425,6 +1425,7 @@
   ./services/networking/omada.nix
   ./services/networking/onedrive.nix
   ./services/networking/openconnect.nix
+  ./services/networking/openfire.nix
   ./services/networking/openvpn.nix
   ./services/networking/opkssh/opkssh.nix
   ./services/networking/ostinato.nix
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index cb133632278f..e17577bd37c7 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -500,10 +500,6 @@ in
       "services"
       "virtuoso"
     ] "The corresponding package was removed from nixpkgs.")
-    (mkRemovedOptionModule [
-      "services"
-      "openfire"
-    ] "The corresponding package was removed from nixpkgs.")
     (mkRemovedOptionModule [ "services" "riak" ] "The corresponding package was removed from nixpkgs.")
     (mkRemovedOptionModule [ "services" "rtsp-simple-server" ]
       "Package has been completely rebranded by upstream as mediamtx, and thus the service and the package were renamed in NixOS as well."
diff --git a/nixos/modules/services/networking/openfire.nix b/nixos/modules/services/networking/openfire.nix
new file mode 100644
index 000000000000..25eec6a10271
--- /dev/null
+++ b/nixos/modules/services/networking/openfire.nix
@@ -0,0 +1,468 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.openfire;
+
+  format = pkgs.formats.xml { };
+
+  # One directory per version, so that a version never opens the state of another: a new
+  # one starts from a copy, and a rollback is deploying the previous package again.
+  stateDir = "/var/lib/openfire/${cfg.package.version}";
+
+  # The document is rendered once, in the store; the placeholders of the secrets
+  # are replaced in the state directory when the service starts.
+  document = format.generate "openfire.xml" { jive = cfg.settings; };
+
+  # Jars of the plugins, in the layout they are installed in by `mk-plugin.nix`.
+  pluginJars = lib.concatMapStrings (plugin: " ${plugin}/opt/plugins/*.jar") cfg.plugins;
+
+  # Plugins whose descriptor declares a newer server than the configured one. A package that
+  # does not come from `mk-plugin.nix` has no minimum, and is taken as compatible rather than
+  # refused on a guess.
+  incompatiblePlugins = lib.filter (
+    plugin: !(lib.versionAtLeast cfg.package.version (plugin.minServerVersion or "0"))
+  ) cfg.plugins;
+in
+{
+  options.services.openfire = {
+    enable = lib.mkEnableOption "the Openfire XMPP server";
+
+    package = lib.mkOption {
+      type = lib.types.package;
+      default = pkgs.openfire;
+      defaultText = lib.literalExpression "pkgs.openfire";
+      description = ''
+        The Openfire package to use. The state directory is named after its version,
+        so that a change of package starts from the state of the previous version.
+      '';
+    };
+
+    plugins = lib.mkOption {
+      type = lib.types.listOf lib.types.package;
+      default = [ ];
+      description = ''
+        Plugins to load, each a package that installs its jars into `$out/opt/plugins`,
+        such as {package}`pkgs.openfire-rest-api-plugin`.
+
+        A plugin declares in its descriptor the oldest server it works with, and the module
+        refuses one that needs a newer server than {option}`services.openfire.package`, since
+        a jar compiled against a newer API does not load. Plugins that declare nothing are
+        taken as they are.
+
+        The plugins that are installed through the administration console are kept in
+        the state directory across restarts and upgrades; those selected here are linked
+        over them on every start, so a plugin of this option prevails over the jar of the
+        same name that the console installed.
+      '';
+      example = lib.literalExpression ''
+        with pkgs; [
+          openfire-rest-api-plugin
+          openfire-galene-plugin
+        ]
+      '';
+    };
+
+    settings = lib.mkOption {
+      type = format.type;
+      default = { };
+      description = ''
+        The `openfire.xml` configuration, as the children of its `<jive>` element.
+        The server rewrites the file when it saves the properties of the administration
+        console, so the settings of the deployment are installed again on every start
+        unless {option}`services.openfire.overwriteConfig` is disabled.
+      '';
+    };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 9090;
+      description = "Port of the administration console.";
+    };
+
+    securePort = lib.mkOption {
+      type = lib.types.port;
+      default = 9091;
+      description = "Port of the administration console over TLS.";
+    };
+
+    clientPort = lib.mkOption {
+      type = lib.types.port;
+      default = 5222;
+      description = "Port of the client-to-server connection of XMPP.";
+    };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Whether to open the ports of the server in the firewall.";
+    };
+
+    overwriteConfig = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      description = ''
+        Whether to install the configuration into the state directory on every start,
+        discarding the changes made in the administration console.
+      '';
+    };
+
+    autoUpdateState = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      description = ''
+        Whether to copy the state of the previous version into the state directory of
+        this one when it starts for the first time.
+
+        The previous state directory is never modified. See the
+        [upgrade guide](https://download.igniterealtime.org/openfire/docs/latest/documentation/upgrade-guide.html).
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    # A jar compiled against a newer API than the server's does not load.
+    assertions = [
+      {
+        assertion = incompatiblePlugins == [ ];
+        message = ''
+          The Openfire of `services.openfire.package` is ${cfg.package.version}, and these
+          plugins of `services.openfire.plugins` need a newer server, as the
+          `<minServerVersion>` of their descriptor declares:
+
+          ${lib.concatMapStringsSep "\n" (
+            plugin: "  - ${plugin.pname} ${plugin.version} needs ${plugin.minServerVersion}"
+          ) incompatiblePlugins}
+
+          Raise `services.openfire.package` to a server of that version, or drop them.
+        '';
+      }
+    ];
+
+    # The defaults are written next to the elements they default, so that a deployment
+    # overrides them in the same option.
+    services.openfire.settings = {
+      autosetup = {
+        run = lib.mkDefault "true";
+        locale = lib.mkDefault "en";
+        xmpp = {
+          domain = lib.mkDefault "localhost";
+          fqdn = lib.mkDefault "localhost";
+          auth.anonymous = lib.mkDefault "true";
+          socket.ssl.active = lib.mkDefault "true";
+        };
+        # Openfire takes the first sixteen bytes as the AES key and pads a shorter value from
+        # a built-in default, so a longer one only matters by those bytes.
+        encryption = {
+          algorithm = lib.mkDefault "AES";
+          key = lib.mkDefault "__encryption-key__";
+        };
+        database.mode = lib.mkDefault "embedded";
+        admin = {
+          email = lib.mkDefault "admin@example.com";
+          password = lib.mkDefault "__admin-password__";
+        };
+        authprovider.mode = lib.mkDefault "default";
+      };
+      adminConsole = {
+        port = lib.mkDefault (toString cfg.port);
+        securePort = lib.mkDefault (toString cfg.securePort);
+        interface = lib.mkDefault "0.0.0.0";
+      };
+      # The setup of the server reads `autosetup.locale` and the server reads the top-level
+      # `locale`, so both are set.
+      locale = lib.mkDefault "en";
+      connectionProvider.className = lib.mkDefault "org.jivesoftware.database.EmbeddedConnectionProvider";
+    };
+
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [
+      cfg.port
+      cfg.securePort
+      cfg.clientPort
+    ];
+
+    users.groups.openfire = { };
+    users.users.openfire = {
+      isSystemUser = true;
+      group = "openfire";
+      home = "/var/lib/openfire";
+    };
+
+    systemd.services.openfire = {
+      description = "Openfire XMPP server";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+
+      # `openfire.sh` uses the home of the server when it is set, and searches for it
+      # otherwise, which would find a read-only tree of the store.
+      environment = {
+        OPENFIRE_HOME = stateDir;
+        OPENFIRE_DOCUMENT = document;
+        OVERWRITE_CONFIG = lib.optionalString cfg.overwriteConfig "1";
+      };
+
+      path = with pkgs; [
+        coreutils
+        gnugrep
+        gnused
+        replace-secret
+      ];
+
+      serviceConfig = {
+        Type = "simple";
+        ExecStart = "${cfg.package}/bin/openfire.sh";
+        User = "openfire";
+        Group = "openfire";
+        WorkingDirectory = stateDir;
+        StateDirectory = "openfire/${cfg.package.version}";
+        # The state directory holds the database and the keystores.
+        StateDirectoryMode = "0700";
+        Restart = "always";
+        RestartSec = 1;
+        # Openfire keeps a socket per client session, so the default limit of 1024 open
+        # files is reached by a modest number of connections.
+        LimitNOFILE = 50000;
+        # The server exits with 143 on SIGTERM, which would be reported as a failure.
+        SuccessExitStatus = 143;
+        # The server needs nothing beyond its state directory and its ports, so the rest of
+        # the system is out of its reach. `MemoryDenyWriteExecute` is absent because the JIT
+        # of the JVM writes and executes pages; what else the test still counts is the network
+        # of the server and the device ACL that `PrivateDevices` keeps.
+        NoNewPrivileges = true;
+        SystemCallArchitectures = "native";
+        # `@privileged` has to stay: the pre-start runs `sed --in-place`, whose C library
+        # calls `fchown` when it replaces a file. The server itself never tunes its scheduler
+        # or its limits, hence the denied `@resources`.
+        SystemCallFilter = [
+          "@system-service"
+          "~@resources"
+        ];
+        # Besides TCP and UDP over IPv4 and IPv6: `AF_NETLINK` is how `getifaddrs(3)` reads
+        # the interfaces, which the administration console commands and the file transfer
+        # proxy ask for, and how `nss-myhostname` resolves the hostname; `AF_UNIX` is how the
+        # name service switch reaches the modules that systemd serves. Without them the
+        # lookups fall through to `files` and `dns`, so only the features that need the
+        # interfaces would fail.
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_NETLINK"
+          "AF_UNIX"
+        ];
+        # Nothing the server does needs a capability: its ports are above 1024.
+        # The empty string is how a unit says "the empty set" — an empty list would
+        # render no line at all.
+        CapabilityBoundingSet = [ "" ];
+        LockPersonality = true;
+        PrivateDevices = true;
+        # A user namespace of its own: the server sees the other users of the machine as
+        # nobody, while its state directory keeps the ownership of the host.
+        PrivateUsers = true;
+        PrivateTmp = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        # The JVM reads the memory of the machine from `sysinfo(2)`, not from `/proc/meminfo`.
+        ProcSubset = "pid";
+        ProtectSystem = "strict";
+        RemoveIPC = true;
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        UMask = "0077";
+        # The two secrets are credentials of the system credential store, so they are not in
+        # this closure: `openfire.admin-password` and `openfire.encryption-key` are files of
+        # `/etc/credstore` or `/run/credstore`, or of `/usr/lib/credstore` to build them in.
+        # They must hold the value and nothing else, or the newline becomes part of the
+        # password.
+        ImportCredential = [
+          "openfire.admin-password"
+          "openfire.encryption-key"
+        ];
+      };
+
+      preStart = ''
+        set -eu
+        # A pattern that matches nothing expands to nothing, so the loops below do not test for
+        # it. `set -f` would not do: it turns the patterns off and leaves them as literals.
+        shopt -s nullglob
+
+        stateDir=${stateDir}
+        stateConfig=$stateDir/conf/openfire.xml
+        package=${cfg.package}/opt
+      ''
+      # A version takes the state of the newest sibling directory when it starts for the
+      # first time, which its missing `conf` tells.
+      + ''
+        previous=
+        if [ ! -e "$stateDir/conf" ]; then
+          siblings=
+          for candidate in /var/lib/openfire/*/; do
+            if [ "$candidate" = "$stateDir/" ]; then
+              continue
+            fi
+            siblings="$siblings $candidate"
+          done
+          # The names are versions, so the highest one is the newest state.
+          previous="$(printf '%s\n' $siblings | sort --version-sort | tail --lines=1)"
+        fi
+        if [ -n "$previous" ]; then
+          ${
+            if cfg.autoUpdateState then
+              ''
+                echo "Copying the state of $(basename "$previous") into $stateDir"
+                mkdir --parents "$stateDir/conf" "$stateDir/resources"
+
+                if [ -e "$previous/conf" ]; then
+                  cp --archive "$previous/conf/." "$stateDir/conf/"
+                fi
+                if [ -e "$previous/resources/security" ]; then
+                  cp --archive "$previous/resources/security" "$stateDir/resources/"
+                fi
+                if [ -e "$previous/embedded-db" ]; then
+                  cp --archive "$previous/embedded-db" "$stateDir/"
+                fi
+
+                # The jars that the administration console installed are state as well,
+                # unlike the links of the packages, which are made again from the manifest.
+                mkdir -p "$stateDir/plugins"
+                for jar in "$previous"/plugins/*.jar; do
+                  if [ -L "$jar" ] || [ ! -f "$jar" ]; then
+                    continue
+                  fi
+                  cp --archive "$jar" "$stateDir/plugins/"
+                done
+              ''
+            else
+              ''
+                echo >&2 "warning: $stateDir starts with an empty state, while $(basename "$previous") has one"
+                echo >&2 "warning: enable \`services.openfire.autoUpdateState\` to copy it over,"
+                echo >&2 "warning: or migrate it by hand, see the upgrade guide."
+              ''
+          }
+        fi
+
+        mkdir -p \
+          "$stateDir/conf" \
+          "$stateDir/resources/security" \
+          "$stateDir/plugins"
+      ''
+      # Only the jars that this script links are managed: the manifest of the previous start
+      # says which ones to remove, with the directory the server extracted from each of them,
+      # from which it would load a plugin even without the jar. The jars that the
+      # administration console installed are left alone.
+      + ''
+        pluginsDir=$stateDir/plugins
+        manifest=$stateDir/.declarative-plugins
+
+        selected=
+        for jar in ${cfg.package}/opt/plugins/*.jar${pluginJars}; do
+          selected="$selected $(basename "$jar")"
+        done
+
+        if [ -e "$manifest" ]; then
+          while read -r jar; do
+            [ -n "$jar" ] || continue
+            case " $selected " in
+              *" $jar "*) continue ;;
+            esac
+            rm -f "$pluginsDir/$jar"
+            rm -rf "$pluginsDir/''${jar%.jar}"
+          done < "$manifest"
+        fi
+
+        : > "$manifest"
+        for jar in ${cfg.package}/opt/plugins/*.jar${pluginJars}; do
+          base=$(basename "$jar")
+          ln -sf --no-dereference "$jar" "$pluginsDir/$base"
+          printf '%s\n' "$base" >> "$manifest"
+        done
+      ''
+      # Once the setup ran, the server replaces `autosetup` with `<setup>true</setup>`, and it
+      # would run the setup again if the generated document brought `autosetup` back.
+      + ''
+        installConfiguration() {
+          install --mode=600 "$OPENFIRE_DOCUMENT" "$stateConfig.new"
+          replace-secret __admin-password__ \
+            "$CREDENTIALS_DIRECTORY"/openfire.admin-password "$stateConfig.new"
+          replace-secret __encryption-key__ \
+            "$CREDENTIALS_DIRECTORY"/openfire.encryption-key "$stateConfig.new"
+          if [ -e "$stateConfig" ] && grep -q "<setup>true</setup>" "$stateConfig"; then
+            sed --in-place \
+              --expression '/<autosetup>/,/<\/autosetup>/d' \
+              --expression 's|</jive>|  <setup>true</setup>\n</jive>|' \
+              "$stateConfig.new"
+          fi
+          mv "$stateConfig.new" "$stateConfig"
+        }
+      ''
+      # The server resolves everything, including the files it writes, relative to one home,
+      # so the read-only tree of the package is linked into the state directory instead of
+      # being copied there.
+      + ''
+        for entry in bin lib; do
+          ln -sf --no-dereference "$package/$entry" "$stateDir/$entry"
+        done
+
+        for entry in "$package"/conf/*; do
+          case "$(basename "$entry")" in
+            openfire.xml | security.xml) continue ;;
+          esac
+          ln -sf --no-dereference "$entry" "$stateDir/conf/$(basename "$entry")"
+        done
+
+        # The `admin` plugin is a directory of `opt/plugins` that the server reads in place.
+        ln -sf --no-dereference \
+          "$package/plugins/admin" \
+          "$stateDir/plugins/admin"
+
+        for entry in "$package"/resources/*; do
+          if [ "$(basename "$entry")" = "security" ]; then
+            continue
+          fi
+          ln -sf --no-dereference "$entry" "$stateDir/resources/$(basename "$entry")"
+        done
+
+        ln -sf --no-dereference \
+          "$package/resources/security/java.security" \
+          "$stateDir/resources/security/java.security"
+      ''
+      # The server opens these for writing, so they cannot be links into the store.
+      + ''
+        for file in \
+          conf/security.xml \
+          resources/security/keystore \
+          resources/security/truststore \
+          resources/security/client.truststore; do
+          if [ -e "$stateDir/$file" ]; then
+            continue
+          fi
+          install --mode=600 "$(readlink -f "$package/$file")" "$stateDir/$file"
+        done
+      ''
+      # The missing configuration is what tells a first start.
+      + ''
+        if [ ! -e "$stateConfig" ]; then
+          echo "Installing Openfire into $stateDir"
+          installConfiguration
+        fi
+      ''
+      # The configuration prevails over what the console saved, when it is asked to.
+      + ''
+        if [ "''${OVERWRITE_CONFIG:-0}" = 1 ]; then
+          installConfiguration
+          echo "Configuring Openfire from $stateConfig"
+        fi
+      '';
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7a49c26188bd..2b202658bfa5 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1416,6 +1416,7 @@ in
     _module.args.opencloudPackage = pkgs.opencloud-production;
     _module.args.name = "opencloud-production";
   };
+  openfire = runTest ./openfire.nix;
   openldap = runTest ./openldap.nix;
   openresty = import ./openresty.nix { inherit lib runTest; };
   openresty-lua = runTest ./openresty-lua.nix;
diff --git a/nixos/tests/openfire.nix b/nixos/tests/openfire.nix
new file mode 100644
index 000000000000..a56b8363899e
--- /dev/null
+++ b/nixos/tests/openfire.nix
@@ -0,0 +1,191 @@
+{
+  lib,
+  pkgs,
+  ...
+}:
+
+{
+  name = "openfire";
+
+  meta.teams = with lib.teams; [ ngi ];
+
+  nodes.machine =
+    { ... }:
+    {
+      services.openfire = {
+        enable = true;
+
+        # Galene is selected here, and the REST API plugin is installed through the
+        # administration console below, to check that the module keeps those.
+        plugins = [ pkgs.openfire-galene-plugin ];
+
+        settings = {
+          # The REST API plugin only serves its endpoints when its own switch is on.
+          plugin.restapi.enabled = "true";
+          # And its authentication bypass is honoured by the console only when it accepts
+          # the wildcard exclusion that the plugin registers.
+          adminConsole.access."allow-wildcards-in-excludes" = "true";
+        };
+      };
+
+      environment.systemPackages = [ pkgs.curl ];
+      # The credentials of the unit, where a deployment keeps them.
+      environment.etc."credstore/openfire.admin-password" = {
+        text = "admin";
+        mode = "0400";
+      };
+      environment.etc."credstore/openfire.encryption-key" = {
+        # Openfire takes the first sixteen bytes of this string as the AES key.
+        text = "insecure-default-encryption-key!";
+        mode = "0400";
+      };
+      # The jar that the test installs in the state directory, as the console page would.
+      system.extraDependencies = [ pkgs.openfire-rest-api-plugin ];
+    };
+
+  testScript = ''
+    baseUrl = "http://127.0.0.1:9090"
+
+    processed = "'Finished processing all plugins'"
+    # The `admin` plugin is a directory of the package, so it logs its name without a version.
+    restapi = "\"Successfully loaded plugin 'restapi-\""
+
+    # The journal keeps the lines of the earlier starts, so a start is told from the next one by
+    # counting them: the helpers remember how many they have seen.
+    seen = {"starts": 0, "restapi": 0}
+
+    def wait_for_more(pattern, key):
+        seen[key] += 1
+        machine.wait_until_succeeds(
+            "test \"$(journalctl --unit openfire.service --output=cat"
+            f" | grep --count --fixed-strings {pattern} || true)\" -ge {seen[key]}",
+            timeout=240,
+        )
+
+    def wait_for_start():
+        wait_for_more(processed, "starts")
+
+    def wait_for_restapi():
+        wait_for_more(restapi, "restapi")
+
+    machine.start()
+    machine.wait_for_unit("multi-user.target")
+    machine.wait_for_unit("openfire.service")
+
+    with subtest("the plugins of the server and of the configuration are processed"):
+        wait_for_start()
+        # The plugins of the server itself, and the one that the module linked.
+        for plugin in ["admin'", "search-", "galene-"]:
+            machine.succeed(
+                f"journalctl --unit openfire.service | grep -q \"Successfully loaded plugin '{plugin}\""
+            )
+        # The REST API plugin is not in the configuration, so it is not loaded yet.
+        machine.fail(
+            "journalctl --unit openfire.service | grep -q \"Successfully loaded plugin 'restapi-\""
+        )
+
+    with subtest("the unit is confined"):
+        # The exposure level is 1.2; the threshold has to follow the hardening, and to be
+        # raised when a check of `systemd-analyze` is added.
+        print(machine.succeed("systemd-analyze security openfire.service --threshold=12 --no-pager"))
+
+    with subtest("the administration console serves its login page"):
+        machine.wait_until_succeeds(
+            f"curl --silent --fail --output /dev/null {baseUrl}/login.jsp",
+            timeout=120,
+        )
+        # A protected page redirects to the login page instead of the setup wizard,
+        # which is what tells that the first-time setup ran.
+        machine.succeed(
+            "curl --silent --output /dev/null --write-out '%{http_code} %{redirect_url}' "
+            f"{baseUrl}/index.jsp | grep -q '^302 .*login.jsp'"
+        )
+
+    with subtest("the secure administration console serves its login page over TLS"):
+        machine.wait_until_succeeds(
+            "curl --silent --fail --insecure --output /dev/null https://127.0.0.1:9091/login.jsp",
+            timeout=120,
+        )
+
+    with subtest("the state directory holds the configuration and the state"):
+        stateDirs = machine.succeed("ls -d /var/lib/openfire/*/").split()
+        assert len(stateDirs) == 1, stateDirs
+        stateDir = stateDirs[0].rstrip("/")
+        machine.succeed(f"stat --format=%a {stateDir} | grep -qx 700")
+        machine.succeed(f"test -f {stateDir}/conf/openfire.xml")
+        # The placeholders were replaced, and the server rewrote the file after the setup.
+        machine.fail(f"grep -q '__admin-password__' {stateDir}/conf/openfire.xml")
+        machine.fail(f"grep -q '__encryption-key__' {stateDir}/conf/openfire.xml")
+        machine.succeed(f"grep -q '<setup>true</setup>' {stateDir}/conf/openfire.xml")
+        machine.succeed(f"test -s {stateDir}/resources/security/keystore")
+        # The tree of the server is linked, the state files are real, and the jar directory is
+        # writable because the server extracts the jars there.
+        machine.succeed(f"test -L {stateDir}/lib")
+        machine.succeed(f"test ! -L {stateDir}/conf/security.xml")
+        machine.succeed(f"test -L {stateDir}/plugins/admin")
+        machine.succeed(f"test -L {stateDir}/plugins/galene.jar")
+        machine.succeed(f"test ! -L {stateDir}/plugins")
+        # The manifest records what the module installed.
+        machine.succeed(f"grep -q '^galene.jar$' {stateDir}/.declarative-plugins")
+        machine.fail(f"grep -q '^restAPI.jar$' {stateDir}/.declarative-plugins")
+
+    with subtest("a plugin installed through the administration console is loaded"):
+        machine.succeed("systemctl stop openfire.service")
+        # What the plugin page of the console does: a jar of the server, in `plugins`.
+        machine.succeed(
+            "install --owner=openfire --group=openfire --mode=600 "
+            f"${pkgs.openfire-rest-api-plugin}/opt/plugins/restAPI.jar {stateDir}/plugins/restAPI.jar"
+        )
+        machine.succeed("systemctl start openfire.service")
+        wait_for_start()
+        wait_for_restapi()
+        # The jar is not one of the links of the module: the server owns it now.
+        machine.succeed(f"test ! -L {stateDir}/plugins/restAPI.jar")
+
+    with subtest("the plugin of the console survives a restart of the server"):
+        machine.succeed("systemctl restart openfire.service")
+        wait_for_start()
+        # The module did not install this jar, so the server read it from the state.
+        wait_for_restapi()
+        machine.succeed(f"test -f {stateDir}/plugins/restAPI.jar")
+        machine.succeed(f"test ! -L {stateDir}/plugins/restAPI.jar")
+        machine.succeed(f"test -L {stateDir}/plugins/galene.jar")
+
+    with subtest("a plugin of the configuration that is no longer selected is removed"):
+        machine.succeed("systemctl stop openfire.service")
+        # What the module installed and has to undo: the link, its entry in the manifest, and
+        # the extracted directory, from which the server would load the plugin without a jar.
+        machine.succeed(f"ln -sfn /dev/null {stateDir}/plugins/stale.jar")
+        machine.succeed(f"mkdir --parents {stateDir}/plugins/stale")
+        machine.succeed(f"printf '%s\\n' stale.jar >> {stateDir}/.declarative-plugins")
+        machine.succeed("systemctl start openfire.service")
+        wait_for_start()
+        machine.succeed(f"test ! -L {stateDir}/plugins/stale.jar")
+        machine.succeed(f"test ! -e {stateDir}/plugins/stale")
+        # The plugins that are still selected are left alone.
+        machine.succeed(f"test -L {stateDir}/plugins/galene.jar")
+        machine.succeed(f"test -f {stateDir}/plugins/restAPI.jar")
+        wait_for_restapi()
+
+    with subtest("the state of a version is copied into the next one"):
+        machine.succeed("systemctl stop openfire.service")
+        # As an upgrade leaves it: the state of a version that is older than the package.
+        machine.succeed(f"mv {stateDir} /var/lib/openfire/0.0.0")
+        machine.succeed("touch /var/lib/openfire/0.0.0/embedded-db/marker")
+        machine.succeed("systemctl start openfire.service")
+        machine.wait_until_succeeds(
+            "test -e /var/lib/openfire/0.0.0/embedded-db/marker", timeout=60
+        )
+        machine.wait_until_succeeds(f"test -e {stateDir}/embedded-db/marker", timeout=120)
+        machine.succeed(
+            "journalctl --unit openfire.service | grep -q 'Copying the state of 0.0.0'"
+        )
+        wait_for_start()
+        # The previous state directory is not modified.
+        machine.succeed("test -e /var/lib/openfire/0.0.0/conf/openfire.xml")
+        # The jar of the console is state, so it is copied; the links are made again.
+        machine.succeed(f"test -f {stateDir}/plugins/restAPI.jar")
+        machine.succeed(f"test ! -L {stateDir}/plugins/restAPI.jar")
+        wait_for_restapi()
+  '';
+}
diff --git a/pkgs/by-name/op/openfire-galene-plugin/package.nix b/pkgs/by-name/op/openfire-galene-plugin/package.nix
index 6ff62f8b36b2..6ce5ce0deb90 100644
--- a/pkgs/by-name/op/openfire-galene-plugin/package.nix
+++ b/pkgs/by-name/op/openfire-galene-plugin/package.nix
@@ -28,6 +28,7 @@ import ../openfire/mk-plugin.nix
     srcHash = "sha256-ECuA+MwUmizBl0aMAw/8KVMtinHK4lpBx11DBP1zp9o=";
     mvnHash = "sha256-HVv1mxr3o1whcLVG8eNNSvrhyzFPQDyDhuDPDgbRShQ=";
     jarName = "galene";
+    minServerVersion = "5.0.0";
 
     meta = {
       description = "Galene video conferencing integration for an Openfire server";
diff --git a/pkgs/by-name/op/openfire-rest-api-plugin/package.nix b/pkgs/by-name/op/openfire-rest-api-plugin/package.nix
index 8bd25272d375..0304731a3d00 100644
--- a/pkgs/by-name/op/openfire-rest-api-plugin/package.nix
+++ b/pkgs/by-name/op/openfire-rest-api-plugin/package.nix
@@ -28,6 +28,7 @@ import ../openfire/mk-plugin.nix
     srcHash = "sha256-XA9vBjETcTPgGotZak2v16MsXsZcBZVG6ysFttYq5EU=";
     mvnHash = "sha256-vz0fpsBkuuML3WKhIEv2rzpkfVyEOVFPnV43da2EBD0=";
     jarName = "restAPI";
+    minServerVersion = "5.0.0";
 
     meta = {
       description = "Administration of an Openfire server through a REST API";
diff --git a/pkgs/by-name/op/openfire/mk-plugin.nix b/pkgs/by-name/op/openfire/mk-plugin.nix
index 995e79984841..28a19a7e0650 100644
--- a/pkgs/by-name/op/openfire/mk-plugin.nix
+++ b/pkgs/by-name/op/openfire/mk-plugin.nix
@@ -1,11 +1,9 @@
 # Builds an Openfire plugin from its own Maven project.
 #
-# The tree of the server does not contain its plugins: each one is a separate project
-# whose parent POM is published in `https://igniterealtime.org/archiva/repository/maven/`,
-# and whose `openfire-plugin-assembly` output is the jar that the server loads.
-#
-# The jar is installed into `$out/opt/plugins`, the layout the server reads,
-# so that a plugin can also be merged with the server by `symlinkJoin`.
+# The tree of the server does not contain its plugins: each one is a separate project whose
+# parent POM is published in `https://igniterealtime.org/archiva/repository/maven/`, and whose
+# `openfire-plugin-assembly` output is the jar the server loads. It is installed into
+# `$out/opt/plugins`, which is the layout the server reads and the module links.
 {
   lib,
   maven,
@@ -24,6 +22,10 @@
   mvnHash,
   # Name of the jar inside the plugin assembly, as the server expects it.
   jarName,
+  # Lowest version of the server the plugin works with, as its descriptor declares it. Declared
+  # here so that a configuration can refuse the plugin without building it; the test below
+  # checks the value against the jar.
+  minServerVersion,
   meta,
 }:
 maven.buildMavenPackage (finalAttrs: {
@@ -49,32 +51,41 @@ maven.buildMavenPackage (finalAttrs: {
     runHook postInstall
   '';
 
-  # The descriptor inside the jar is the part of the plugin that upstream's own build
-  # produces, so it is what pins the artifact to the source: a tag that does not match
-  # the version it advertises, or an assembly that is not the plugin, is caught here
-  # without a running server.
-  passthru.tests.descriptor =
-    runCommandLocal "${pname}-descriptor-test"
-      {
-        nativeBuildInputs = [
-          unzip
-          gnused
-        ];
-      }
-      ''
-        if ! descriptor="$(unzip -p ${finalAttrs.finalPackage}/opt/plugins/${jarName}.jar plugin.xml)"; then
-          echo "the jar has no plugin.xml descriptor"
-          exit 1
-        fi
+  passthru = {
+    inherit minServerVersion;
+
+    # The descriptor is the part of the jar that the build of the plugin produces, so it pins
+    # the artifact to the source: a tag that does not match the versions it advertises, or an
+    # assembly that is not the plugin, is caught without a running server.
+    tests.descriptor =
+      runCommandLocal "${pname}-descriptor-test"
+        {
+          nativeBuildInputs = [
+            unzip
+            gnused
+          ];
+        }
+        ''
+          if ! descriptor="$(unzip -p ${finalAttrs.finalPackage}/opt/plugins/${jarName}.jar plugin.xml)"; then
+            echo "the jar has no plugin.xml descriptor"
+            exit 1
+          fi
 
-        declared="$(printf '%s' "$descriptor" | sed -n 's|.*<version>\(.*\)</version>.*|\1|p' | head --lines=1)"
-        if [ "$declared" != "${version}" ]; then
-          echo "the descriptor declares version '$declared' instead of '${version}'"
-          exit 1
-        fi
+          declared="$(printf '%s' "$descriptor" | sed -n 's|.*<version>\(.*\)</version>.*|\1|p' | head --lines=1)"
+          if [ "$declared" != "${version}" ]; then
+            echo "the descriptor declares version '$declared' instead of '${version}'"
+            exit 1
+          fi
 
-        touch $out
-      '';
+          minimum="$(printf '%s' "$descriptor" | sed -n 's|.*<minServerVersion>\(.*\)</minServerVersion>.*|\1|p' | head --lines=1)"
+          if [ "$minimum" != "${minServerVersion}" ]; then
+            echo "the descriptor declares '$minimum' as its minimum server version, not '${minServerVersion}'"
+            exit 1
+          fi
+
+          touch $out
+        '';
+  };
 
   meta = {
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/op/openfire/package.nix b/pkgs/by-name/op/openfire/package.nix
index b63c8b0e126e..cae74b898df0 100644
--- a/pkgs/by-name/op/openfire/package.nix
+++ b/pkgs/by-name/op/openfire/package.nix
@@ -5,6 +5,10 @@
   jdk_headless,
   makeWrapper,
   coreutils,
+  gawk,
+  gnugrep,
+  gnused,
+  procps,
 }:
 
 maven.buildMavenPackage rec {
@@ -26,10 +30,21 @@ maven.buildMavenPackage rec {
 
   nativeBuildInputs = [ makeWrapper ];
 
-  # `openfirectl` calls `id` without a path, which does not exist in the sandbox.
-  preBuild = ''
+  # `openfirectl` sets a PATH of the file system hierarchy, where the tools it calls are not;
+  # it gets the ones it uses instead. The wrappers below cannot do this, since the script
+  # overwrites their PATH.
+  postPatch = ''
     substituteInPlace distribution/src/bin/openfirectl \
-      --replace-fail '"$(id -u)"' '"$(${lib.getExe' coreutils "id"} -u)"'
+      --replace-fail 'PATH="/sbin:/bin:/usr/bin:/usr/sbin"' \
+      'PATH="${
+        lib.makeBinPath [
+          coreutils
+          gnugrep
+          gnused
+          gawk
+          procps
+        ]
+      }"'
   '';
 
   installPhase = ''
@@ -39,9 +54,18 @@ maven.buildMavenPackage rec {
 
     cp -R ./distribution/target/distribution-base/* $out/opt
 
+    # `openfire.sh` calls `id`, `uname`, `ls`, `grep` and `sed` by name and keeps the PATH it
+    # is given, so the wrappers provide them.
     for file in openfire.sh openfirectl; do
       wrapProgram $out/opt/bin/$file \
-        --set JAVA_HOME ${jdk_headless.home}
+        --set JAVA_HOME ${jdk_headless.home} \
+        --prefix PATH : ${
+          lib.makeBinPath [
+            coreutils
+            gnugrep
+            gnused
+          ]
+        }
       install -Dm555 $out/opt/bin/$file -t $out/bin
     done
 
