From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/git-pages: init module
Date: Wed, 09 Sep 2026 19:59:37 +0000
Message-ID: <561714.patch.0a8c9a267086@nixpkgs.nixlore.dev>
In-Reply-To: <561714@nixpkgs.nixlore.dev>
References: <561714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561714/commits/0a8c9a267086a21675f68531529fb0fb41782e11
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260909195937.3cTsSUB4nPF0k6K7bdzTfKazdp8k107KhaXEJfWX0Vw@z>

git-pages is a static site server that publishes sites from a Git forge,
in the manner of GitHub Pages or Netlify. The package is in nixpkgs
already, and carries a modular service, but there was no conventional
NixOS module for it.

`settings` is a freeform TOML attribute set that holds the configuration
file of the server, with the three `[server]` endpoints and
`[storage.fs] root` declared. `secretFile` is layered over it through the
`-secrets` flag, and reaches the unit as a systemd credential.
`nginx.virtualHosts` puts nginx in front of the pages endpoint, in place
of the Caddy server that git-pages carries, with the proxy configuration
that the server needs. Each virtual host takes the options of
`services.nginx.virtualHosts.<name>`, and the module gives these
definitions to nginx unchanged. `openFirewall` opens the port of the pages
endpoint, and the same parse of the endpoint syntax grants
`CAP_NET_BIND_SERVICE` only for a privileged port.

The unit runs under a `DynamicUser` with a `StateDirectory`.

Assisted-by: Claude:claude-fable-5-1
Claude-Session: https://claude.ai/code/session_01BiihzCQ1Ch7RF1GkXWn2Ua
Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_015XRFjwKgeqK7wGzHY3bQ6X
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../services/web-servers/git-pages.nix        | 293 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/git-pages.nix                     |  80 +++++
 pkgs/by-name/gi/git-pages/package.nix         |   4 +-
 6 files changed, 380 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/web-servers/git-pages.nix
 create mode 100644 nixos/tests/git-pages.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index dac36352bdda..9922a1204f50 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -28,6 +28,8 @@
   firewall, is available through
   [services.portmaster](#opt-services.portmaster.enable).
 
+- [git-pages](https://git-pages.org/), a static site server that publishes sites from a Git forge, like GitHub Pages or Netlify. Available as [services.git-pages](#opt-services.git-pages.enable).
+
 - [btrfs-heatmap](https://github.com/knorrie/btrfs-heatmap), setcap wrapper for `btrfs-heatmap` package, a visualizer of how a btrfs filesystem is using the underlying disk space of the block devices. Available as [programs.btrfs-heatmap](#opt-programs.btrfs-heatmap.enable)
 
 - [compsize](https://github.com/kilobyte/compsize), setcap wrapper for `compsize` package, a cli utility to to inspect compression type/ratio on BTRFS filesystems. Available as [programs.compsize](#opt-programs.compsize.enable)
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index e9931a91a6b2..0209e501faf6 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1884,6 +1884,7 @@
   ./services/web-servers/darkhttpd.nix
   ./services/web-servers/fcgiwrap.nix
   ./services/web-servers/garage.nix
+  ./services/web-servers/git-pages.nix
   ./services/web-servers/h2o/default.nix
   ./services/web-servers/hitch/default.nix
   ./services/web-servers/jboss/default.nix
diff --git a/nixos/modules/services/web-servers/git-pages.nix b/nixos/modules/services/web-servers/git-pages.nix
new file mode 100644
index 000000000000..dc61ae56ac51
--- /dev/null
+++ b/nixos/modules/services/web-servers/git-pages.nix
@@ -0,0 +1,293 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.git-pages;
+
+  settingsFormat = pkgs.formats.toml { };
+  configFile = settingsFormat.generate "git-pages.toml" cfg.settings;
+
+  # An endpoint is `<protocol>/<address>`, split on the first `/`, and the
+  # single dash `-` disables the listener. Give the TCP port when there is one,
+  # and `null` for a unix socket or a disabled listener.
+  endpointPort =
+    endpoint:
+    let
+      protocol = lib.head (lib.splitString "/" endpoint);
+      address = lib.concatStringsSep "/" (lib.tail (lib.splitString "/" endpoint));
+      port = lib.last (lib.splitString ":" address);
+    in
+    if
+      lib.elem protocol [
+        "tcp"
+        "tcp4"
+        "tcp6"
+      ]
+      && builtins.match "[0-9]+" port != null
+    then
+      lib.toInt port
+    else
+      null;
+
+  listenPorts = lib.filter (port: port != null) (
+    map endpointPort (lib.attrValues cfg.settings.server)
+  );
+  pagesPort = endpointPort cfg.settings.server.pages;
+  needsNetBindService = lib.any (port: port < 1024) listenPorts;
+in
+{
+  meta.maintainers = with lib.maintainers; [ kiara ];
+
+  options.services.git-pages = {
+    enable = lib.mkEnableOption "git-pages, a static site server for Git forges";
+
+    package = lib.mkPackageOption pkgs "git-pages" { };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Whether to open the firewall for the port of
+        {option}`services.git-pages.settings.server.pages`.
+
+        This has no effect while that listener keeps its default address, which
+        accepts connections from localhost only. The
+        {option}`services.git-pages.settings.server.caddy` and
+        {option}`services.git-pages.settings.server.metrics` endpoints stay
+        closed; they are for a reverse proxy and for a metrics scraper on the
+        same host.
+      '';
+    };
+
+    secretFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      example = "/run/secrets/git-pages.toml";
+      description = ''
+        Path to a TOML file, outside the world-readable Nix store, that is
+        layered over {option}`services.git-pages.settings`. It takes the same
+        keys, and the values in it win.
+
+        Use it for the credentials of an S3 storage backend. The file is passed
+        to the service as a systemd credential, so it is readable by root only.
+      '';
+    };
+
+    nginx.virtualHosts = lib.mkOption {
+      default = { };
+      # A deferred module gives the definitions to `services.nginx` unchanged.
+      # A submodule gives its evaluated value, which also contains the defaults
+      # and the options that have no value.
+      type = lib.types.attrsOf lib.types.deferredModule;
+      example = lib.literalExpression ''
+        {
+          "pages.example.org" = {
+            serverAliases = [ "*.pages.example.org" ];
+            enableACME = true;
+            forceSSL = true;
+          };
+        }
+      '';
+      description = ''
+        nginx virtual hosts that proxy to
+        {option}`services.git-pages.settings.server.pages`. Each one gets the
+        proxy configuration that git-pages needs, and you can add TLS and the
+        other virtual host settings here. Each value takes the options of
+        {option}`services.nginx.virtualHosts.<name>`. Set this and nginx replaces the Caddy
+        server that git-pages carries.
+
+        git-pages selects a site by the host name of the request, so a virtual
+        host serves the site of its own name. Add each site as a server alias,
+        or use one wildcard alias.
+
+        An upload goes through the same virtual host, so
+        {option}`services.nginx.clientMaxBodySize` must be as large as the
+        largest site.
+      '';
+    };
+
+    settings = lib.mkOption {
+      default = { };
+      description = ''
+        Configuration for git-pages, written to a TOML file. See
+        <https://git-pages.org/running-a-server/#configuration> for the
+        available settings.
+
+        git-pages rejects a key it does not know, so a typo stops the service
+        from starting.
+      '';
+      example = lib.literalExpression ''
+        {
+          server.pages = "tcp/:8080";
+          wildcard = [
+            {
+              domain = "pages.example.org";
+              clone-url = "https://git.example.org/<user>/<project>.git";
+              authorization = "forgejo";
+            }
+          ];
+        }
+      '';
+      type = lib.types.submodule {
+        freeformType = settingsFormat.type;
+
+        options.server = {
+          pages = lib.mkOption {
+            type = lib.types.str;
+            default = "tcp/localhost:3000";
+            example = "tcp/:8080";
+            description = ''
+              Endpoint that serves the static sites, as `<protocol>/<address>`.
+              Put a reverse proxy in front of it to terminate TLS. Set it to
+              `-` to disable the listener.
+            '';
+          };
+
+          caddy = lib.mkOption {
+            type = lib.types.str;
+            default = "tcp/localhost:3001";
+            description = ''
+              Endpoint that answers the `on_demand_tls` permission requests of
+              a Caddy reverse proxy. Set it to `-` to disable the listener.
+            '';
+          };
+
+          metrics = lib.mkOption {
+            type = lib.types.str;
+            default = "tcp/localhost:3002";
+            description = ''
+              Endpoint that serves Prometheus metrics under `/metrics`. Set it
+              to `-` to disable the listener.
+            '';
+          };
+        };
+
+        options.storage.fs.root = lib.mkOption {
+          type = lib.types.path;
+          default = "/var/lib/git-pages";
+          description = ''
+            Directory for the `fs` storage backend. The default is the state
+            directory that systemd creates for the service.
+
+            The service runs under a `DynamicUser`, so another directory must
+            be writable by the `git-pages` group, and must be listed in
+            {option}`systemd.services.git-pages.serviceConfig.ReadWritePaths`.
+          '';
+        };
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = cfg.nginx.virtualHosts != { } -> pagesPort != null;
+        message = ''
+          services.git-pages.nginx.virtualHosts needs a TCP endpoint in
+          services.git-pages.settings.server.pages to proxy to.
+        '';
+      }
+    ];
+
+    systemd.services.git-pages = {
+      description = "Static site server for Git forges";
+      documentation = [ "https://git-pages.org/running-a-server/" ];
+
+      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        ExecStart = lib.concatStringsSep " " (
+          [
+            (lib.getExe cfg.package)
+            "-config"
+            configFile
+          ]
+          ++ lib.optionals (cfg.secretFile != null) [
+            "-secrets"
+            "%d/secrets.toml"
+          ]
+        );
+        LoadCredential = lib.optional (cfg.secretFile != null) "secrets.toml:${cfg.secretFile}";
+
+        DynamicUser = true;
+
+        Restart = "always";
+        RestartSec = "10s";
+
+        StateDirectory = "git-pages";
+        # git-pages resolves a relative `[storage.fs] root` against the working
+        # directory, and unpacks an upload through `$TMPDIR`.
+        WorkingDirectory = "%S/git-pages";
+        PrivateTmp = true;
+
+        # systemd service hardening
+        AmbientCapabilities = lib.optional needsNetBindService "CAP_NET_BIND_SERVICE";
+        CapabilityBoundingSet = if needsNetBindService then [ "CAP_NET_BIND_SERVICE" ] else [ "" ];
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProtectSystem = "strict";
+        RemoveIPC = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        SystemCallErrorNumber = "EPERM";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+          "~@resources"
+        ];
+        UMask = "0077";
+      };
+    };
+
+    services.nginx = lib.mkIf (cfg.nginx.virtualHosts != { } && pagesPort != null) {
+      enable = lib.mkDefault true;
+      virtualHosts = lib.mapAttrs (
+        _name: vhost:
+        # A function, because the nginx virtual host submodule reads an
+        # attribute set as configuration only, and `imports` is not an option.
+        { ... }:
+        {
+          imports = [ vhost ];
+          locations."/" = {
+            proxyPass = "http://127.0.0.1:${toString pagesPort}";
+            # git-pages selects a site by the host name of the request, which
+            # these settings keep.
+            recommendedProxySettings = true;
+            # `git-pages-cli` does not accept an upload unless the `Server`
+            # response header reads `git-pages`. nginx sends its own name in
+            # that header if you do not pass the header of the upstream
+            # through.
+            extraConfig = "proxy_pass_header Server;";
+          };
+        }
+      ) cfg.nginx.virtualHosts;
+    };
+
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall (
+      lib.optional (pagesPort != null) pagesPort
+    );
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 17fc0e6c1173..a48dc7b6e4e1 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -739,6 +739,7 @@ in
   geth = runTest ./geth.nix;
   ghostunnel = runTest ./ghostunnel.nix;
   ghostunnel-modular = runTest ./ghostunnel-modular.nix;
+  git-pages = runTest ./git-pages.nix;
   git-pages-modular = runTest ./git-pages-modular.nix;
   gitdaemon = runTest ./gitdaemon.nix;
   gitea = import ./gitea.nix {
diff --git a/nixos/tests/git-pages.nix b/nixos/tests/git-pages.nix
new file mode 100644
index 000000000000..e4fe835a7682
--- /dev/null
+++ b/nixos/tests/git-pages.nix
@@ -0,0 +1,80 @@
+{ lib, pkgs, ... }:
+{
+  name = "git-pages";
+
+  meta.maintainers = with lib.maintainers; [ kiara ];
+
+  nodes.machine = {
+    environment.systemPackages = [ pkgs.curl ];
+
+    services.git-pages = {
+      enable = true;
+      openFirewall = true;
+      settings.server = {
+        # A privileged port, so the test covers the capability the module
+        # grants for one. nginx takes port 80 in front of it.
+        pages = "tcp/:81";
+        # A single dash disables a listener.
+        caddy = "-";
+      };
+      # The secrets file takes the same keys as `settings` and wins over it, so
+      # a moved metrics endpoint shows that git-pages read it.
+      secretFile = "/etc/git-pages-secrets.toml";
+      # git-pages serves the site of the host name of the request, and the test
+      # asks for `localhost`.
+      nginx.virtualHosts."localhost" = { };
+    };
+
+    # git-pages accepts an upload without a forge token only in this mode.
+    systemd.services.git-pages.environment.PAGES_INSECURE = "1";
+
+    environment.etc."git-pages-secrets.toml".text = ''
+      [server]
+      metrics = "tcp/localhost:3005"
+    '';
+  };
+
+  testScript =
+    let
+      testSite = pkgs.runCommand "git-pages-testsite.tar" { } ''
+        echo It works! > index.html
+        tar cf $out index.html
+      '';
+    in
+    ''
+      machine.wait_for_unit("git-pages.service")
+      machine.wait_for_open_port(81)
+      machine.wait_for_unit("nginx.service")
+      machine.wait_for_open_port(80)
+
+      with subtest("a dash disables a listener"):
+          machine.fail("curl -f --max-time 5 http://localhost:3001/")
+
+      with subtest("the secrets file overrides the generated config"):
+          machine.wait_for_open_port(3005)
+          machine.succeed("curl -f http://localhost:3005/metrics")
+          machine.fail("curl -f --max-time 5 http://localhost:3002/metrics")
+
+      with subtest("a site is unhealthy until it is uploaded"):
+          machine.fail("curl -f http://localhost/.git-pages/health")
+
+      with subtest("an uploaded site is served through nginx"):
+          machine.succeed(
+              "curl -f http://localhost/ -X PUT"
+              " --data-binary @${testSite}"
+              " --header 'Content-Type: application/x-tar'"
+          )
+          machine.wait_until_succeeds("test -f /var/lib/git-pages/site/localhost/.index")
+          machine.succeed("curl -f http://localhost/.git-pages/health")
+          machine.succeed("curl -f http://localhost/ | grep -F 'It works!'")
+
+      with subtest("nginx passes the Server header of git-pages through"):
+          # `git-pages-cli` does not accept an upload without it.
+          machine.succeed("curl -fsI http://localhost/ | grep -i '^server: *git-pages'")
+
+      with subtest("the site survives a restart"):
+          machine.systemctl("restart git-pages.service")
+          machine.wait_for_open_port(81)
+          machine.succeed("curl -f http://localhost/ | grep -F 'It works!'")
+    '';
+}
diff --git a/pkgs/by-name/gi/git-pages/package.nix b/pkgs/by-name/gi/git-pages/package.nix
index d51fd4513585..9f361cfa9d09 100644
--- a/pkgs/by-name/gi/git-pages/package.nix
+++ b/pkgs/by-name/gi/git-pages/package.nix
@@ -46,7 +46,9 @@ buildGoModule (finalAttrs: {
   versionCheckProgramArg = "-version";
 
   passthru = {
-    tests = { inherit (nixosTests) git-pages-modular; };
+    tests = {
+      inherit (nixosTests) git-pages git-pages-modular;
+    };
     updateScript = nix-update-script { };
     services.default = {
       imports = [
