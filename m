From: "Gabriel Santos" <git@gs-101.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/zotero-translation-server: init module
Date: Mon, 21 Dec 2026 20:31:27 +0000
Message-ID: <605698.patch.675a080694b7@nixpkgs.nixlore.dev>
In-Reply-To: <605698@nixpkgs.nixlore.dev>
References: <605698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605698/commits/675a080694b7fe92592699a1e10e791526259525
X-GitHub-Login: gs-101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini Neon)
---
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../web-apps/zotero-translation-server.nix    | 147 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/zotero-translation-server.nix     | 135 ++++++++++++++++
 .../zo/zotero-translation-server/package.nix  |   5 +
 6 files changed, 291 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/zotero-translation-server.nix
 create mode 100644 nixos/tests/zotero-translation-server.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 03a4254d5017..9ede680ada1a 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -18,6 +18,8 @@
 
 - [LiberaForms](https://liberaforms.org), a libre software tool for creating online forms. Available as [services.liberaforms](#opt-services.liberaforms.enable).
 
+- [Zotero translation server](https://github.com/zotero/translation-server), a Node.js-based server to run Zotero translators. Available as [services.zotero-translation-server](#opt-services.zotero-translation-server.enable).
+
 - [Musivault](https://github.com/Jeanball/Musivault), a web application to catalog and explore your vinyl and CD collection. Available as [services.musivault](#opt-services.musivault.enable).
 
 - [RPCS3](https://rpcs3.net), a PlayStation 3 emulator and debugger. Available as [programs.rpcs3](#opt-programs.rpcs3.enable). It also raises the hard `memlock` limit so RPCS3 can lock the 2 GiB it requests on startup.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 9aa75d68218f..2f19da9f77cb 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1928,6 +1928,7 @@
   ./services/web-apps/zerobyte.nix
   ./services/web-apps/zipline.nix
   ./services/web-apps/zitadel.nix
+  ./services/web-apps/zotero-translation-server.nix
   ./services/web-servers/agate.nix
   ./services/web-servers/apache-httpd/default.nix
   ./services/web-servers/caddy/default.nix
diff --git a/nixos/modules/services/web-apps/zotero-translation-server.nix b/nixos/modules/services/web-apps/zotero-translation-server.nix
new file mode 100644
index 000000000000..8604330586b9
--- /dev/null
+++ b/nixos/modules/services/web-apps/zotero-translation-server.nix
@@ -0,0 +1,147 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.zotero-translation-server;
+  settingsFormat = pkgs.formats.json { };
+  configFile = settingsFormat.generate "zotero-translation-server-config.json" cfg.settings;
+  configDir = pkgs.linkFarm "zotero-translation-server-config" [
+    {
+      name = "default.json5";
+      path = "${cfg.package}/share/zotero-translation-server/config/default.json5";
+    }
+    {
+      name = "custom-environment-variables.json";
+      path = "${cfg.package}/share/zotero-translation-server/config/custom-environment-variables.json";
+    }
+    {
+      name = "local.json";
+      path = configFile;
+    }
+  ];
+in
+{
+  options.services.zotero-translation-server = {
+    enable = lib.mkEnableOption "Zotero translation server";
+
+    package = lib.mkPackageOption pkgs "zotero-translation-server" { };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Whether to open the firewall for the port specified in
+        {option}`services.zotero-translation-server.settings.port`.
+      '';
+    };
+
+    settings = lib.mkOption {
+      type = lib.types.submodule {
+        freeformType = settingsFormat.type;
+
+        options = {
+          host = lib.mkOption {
+            type = lib.types.str;
+            default = "127.0.0.1";
+            example = "0.0.0.0";
+            description = "The address the Zotero translation server listens on.";
+          };
+
+          port = lib.mkOption {
+            type = lib.types.port;
+            default = 1969;
+            example = 8080;
+            description = "The port the Zotero translation server listens on.";
+          };
+        };
+      };
+      default = { };
+      example = lib.literalExpression ''
+        {
+          host = "0.0.0.0";
+          port = 1969;
+          allowedOrigins = [ "https://example.com" ];
+          trustProxyHeaders = true;
+          userAgent = "my-translation-server/1.0 (me@example.com)";
+          translators."CrossrefREST.email" = "me@example.com";
+        }
+      '';
+      description = ''
+        Configuration for the Zotero translation server, merged on top of
+        upstream defaults using `node-config`.
+
+        See upstream [config/default.json5](https://github.com/zotero/translation-server/blob/master/config/default.json5)
+        for available options.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.settings.port ];
+
+    systemd.services.zotero-translation-server = {
+      description = "Zotero translation server";
+      documentation = [ "https://github.com/zotero/translation-server" ];
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      environment = {
+        NODE_ENV = "production";
+        NODE_CONFIG_DIR = configDir;
+        NODE_EXTRA_CA_CERTS = config.security.pki.caBundle;
+      };
+
+      serviceConfig = {
+        ExecStart = lib.getExe cfg.package;
+        Restart = "on-failure";
+
+        DynamicUser = true;
+
+        # Hardening
+        AmbientCapabilities = "";
+        CapabilityBoundingSet = "";
+        DevicePolicy = "closed";
+        LockPersonality = true;
+        # V8 JIT requires writable and executable memory
+        MemoryDenyWriteExecute = false;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateTmp = true;
+        PrivateUsers = true;
+        ProcSubset = "pid";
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
+        SystemCallFilter = [
+          "@system-service"
+          "@pkey"
+          "~@privileged"
+          "~@resources"
+        ];
+        UMask = "0077";
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ gs-101 ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d428fc904590..75b5405699f2 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -2119,6 +2119,7 @@ in
   zoneminder = runTest ./zoneminder.nix;
   zookeeper = runTest ./zookeeper.nix;
   zoom-us = import ./zoom-us { inherit runTest; };
+  zotero-translation-server = runTest ./zotero-translation-server.nix;
   zram-generator = runTest ./zram-generator.nix;
   zrepl = runTest ./zrepl.nix;
   zwave-js = runTest ./zwave-js.nix;
diff --git a/nixos/tests/zotero-translation-server.nix b/nixos/tests/zotero-translation-server.nix
new file mode 100644
index 000000000000..07fc49427065
--- /dev/null
+++ b/nixos/tests/zotero-translation-server.nix
@@ -0,0 +1,135 @@
+{ lib, ... }:
+
+{
+  name = "zotero-translation-server";
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.zotero-translation-server.enable = true;
+
+      systemd.services.test-http = {
+        description = "Local HTTP server for /web translation tests";
+        after = [ "network.target" ];
+        wantedBy = [ "multi-user.target" ];
+        serviceConfig = {
+          ExecStart =
+            let
+              script = pkgs.writeText "test-http.py" ''
+                import http.server
+                import pathlib
+
+                HTML = b"""<!doctype html>
+                <html>
+                  <head>
+                    <title>NixOS Test Article</title>
+                    <meta name="citation_title" content="NixOS Test Article" />
+                    <meta name="citation_author" content="Doe, Jane" />
+                    <meta name="citation_publication_date" content="2026/01/01" />
+                  </head>
+                  <body><p>Test content</p></body>
+                </html>
+                """
+
+                class Handler(http.server.BaseHTTPRequestHandler):
+                    def do_GET(self):
+                        pathlib.Path("/tmp/last-user-agent").write_text(
+                            self.headers.get("User-Agent", "")
+                        )
+                        self.send_response(200)
+                        self.send_header("Content-Type", "text/html; charset=utf-8")
+                        self.end_headers()
+                        self.wfile.write(HTML)
+
+                http.server.HTTPServer(("127.0.0.1", 8081), Handler).serve_forever()
+              '';
+            in
+            "${lib.getExe pkgs.python3} ${script}";
+        };
+      };
+
+      specialisation.customSettings.configuration = {
+        services.zotero-translation-server.settings = {
+          port = 1970;
+          allowPrivateAddresses = true;
+          allowedOrigins = [ "https://example.org" ];
+          userAgent = "nixos-test-translation-server/1.0";
+        };
+      };
+    };
+
+  testScript =
+    { nodes, ... }:
+    ''
+      import json
+
+      machine.start()
+      machine.wait_for_unit("zotero-translation-server.service")
+      machine.wait_for_open_port(1969)
+      machine.wait_for_unit("test-http.service")
+      machine.wait_for_open_port(8081)
+
+      with subtest("Listens on localhost only by default"):
+          machine.succeed("ss -tlnH 'sport = :1969' | grep -F '127.0.0.1:1969'")
+          machine.fail("ss -tlnH 'sport = :1969' | grep -vF '127.0.0.1:1969'")
+
+      with subtest("Exports Zotero JSON to BibTeX"):
+          payload = json.dumps([
+              {
+                  "key": "JZMIXKUW",
+                  "version": 0,
+                  "itemType": "webpage",
+                  "url": "http://example.com/",
+                  "title": "Example Page",
+                  "accessDate": "2026-01-01T00:00:00Z",
+              }
+          ])
+          bibtex = machine.succeed(
+              f"curl -fsS -X POST -H 'Content-Type: application/json' -d '{payload}' 'http://127.0.0.1:1969/export?format=bibtex'"
+          )
+          assert "@misc{" in bibtex, f"Unexpected BibTeX output: {bibtex}"
+          assert "Example {Page}" in bibtex, f"Title missing from BibTeX output: {bibtex}"
+          assert "urldate = {2026-01-01}" in bibtex, f"Access date missing from BibTeX output: {bibtex}"
+
+      with subtest("Imports BibTeX to Zotero JSON"):
+          bib = "@article{doe2026, author={Jane Doe}, title={NixOS Test}, year={2026}}"
+          imported = json.loads(
+              machine.succeed(
+                  f"curl -fsS -X POST -H 'Content-Type: text/plain' --data-raw '{bib}' http://127.0.0.1:1969/import"
+              )
+          )
+          assert len(imported) == 1, f"Unexpected import count: {imported}"
+          assert imported[0]["title"] == "NixOS Test", f"Unexpected title: {imported}"
+
+      with subtest("Blocks private addresses by default on /web"):
+          machine.fail(
+              "curl -fsS -X POST -H 'Content-Type: text/plain' -d 'http://127.0.0.1:8081/' http://127.0.0.1:1969/web"
+          )
+
+      with subtest("Applies custom settings via node-config"):
+          machine.succeed(
+              "${nodes.machine.system.build.toplevel}/specialisation/customSettings/bin/switch-to-configuration test"
+          )
+          machine.wait_for_unit("zotero-translation-server.service")
+          machine.wait_for_open_port(1970)
+
+          headers = machine.succeed(
+              "curl -fsSI -X OPTIONS -H 'Origin: https://example.org' http://127.0.0.1:1970/web"
+          )
+          assert "access-control-allow-origin: https://example.org" in headers.lower(), (
+              f"Missing CORS header: {headers}"
+          )
+
+          translated = json.loads(
+              machine.succeed(
+                  "curl -fsS -X POST -H 'Content-Type: text/plain' -d 'http://127.0.0.1:8081/' http://127.0.0.1:1970/web"
+              )
+          )
+          assert len(translated) == 1, f"Unexpected web translation result: {translated}"
+          assert translated[0]["title"] == "NixOS Test Article", f"Unexpected title: {translated}"
+          ua = machine.succeed("cat /tmp/last-user-agent").strip()
+          assert ua == "nixos-test-translation-server/1.0", f"Unexpected User-Agent: {ua}"
+    '';
+
+  meta.maintainers = with lib.maintainers; [ gs-101 ];
+}
diff --git a/pkgs/by-name/zo/zotero-translation-server/package.nix b/pkgs/by-name/zo/zotero-translation-server/package.nix
index 51e45882359f..daab9c18910b 100644
--- a/pkgs/by-name/zo/zotero-translation-server/package.nix
+++ b/pkgs/by-name/zo/zotero-translation-server/package.nix
@@ -3,6 +3,7 @@
   buildNpmPackage,
   fetchFromGitHub,
   nodejs,
+  nixosTests,
 }:
 
 buildNpmPackage {
@@ -31,6 +32,10 @@ buildNpmPackage {
     ln -s $out/lib/node_modules/translation-server/modules $out/share/zotero-translation-server/modules
   '';
 
+  passthru.tests = {
+    inherit (nixosTests) zotero-translation-server;
+  };
+
   meta = {
     description = "Node.js-based server to run Zotero translators";
     homepage = "https://github.com/zotero/translation-server";
