From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/quad9: init
Date: Mon, 21 Dec 2026 11:40:15 +0000
Message-ID: <605461.patch.c4f97dd187fb@nixpkgs.nixlore.dev>
In-Reply-To: <605461@nixpkgs.nixlore.dev>
References: <605461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605461/commits/c4f97dd187fbe54c374971e998247568ff6b7303
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/networking/quad9.nix   | 159 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/quad9.nix                         | 135 +++++++++++++++
 5 files changed, 298 insertions(+)
 create mode 100644 nixos/modules/services/networking/quad9.nix
 create mode 100644 nixos/tests/quad9.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 01a6fca7eee8..78fbea6ba1e2 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -98,6 +98,8 @@
 
 - [gocron](https://github.com/flohoss/gocron), a task scheduler with web interface. Available as [services.gocron](#opt-services.gocron.enable).
 
+- [Quad9](https://quad9.net), a public DNS resolver that blocks malicious domains, can now be set as the system resolver with DNS-over-TLS through systemd-resolved. Available as [services.quad9](#opt-services.quad9.enable).
+
 - [gophernicus](https://github.com/gophernicus/gophernicus), a modern gopher daemon. Available at [services.gophernicus](#opt-services.gophernicus.enable).
 
 - [Unpackerr](https://unpackerr.zip), extracts downloads for Radarr, Sonarr, Lidarr, Readarr, and/or a Watch folder. Available as [services.unpackerr](#opt-services.unpackerr.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 4ddc2a59fa5f..f7833f93968c 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1411,6 +1411,7 @@
   ./services/networking/pptpd.nix
   ./services/networking/privoxy.nix
   ./services/networking/prosody.nix
+  ./services/networking/quad9.nix
   ./services/networking/quassel.nix
   ./services/networking/quicktun.nix
   ./services/networking/r53-ddns.nix
diff --git a/nixos/modules/services/networking/quad9.nix b/nixos/modules/services/networking/quad9.nix
new file mode 100644
index 000000000000..e582db8348be
--- /dev/null
+++ b/nixos/modules/services/networking/quad9.nix
@@ -0,0 +1,159 @@
+{ config, lib, ... }:
+
+let
+  cfg = config.services.quad9;
+
+  # Quad9 service variants: addresses and the TLS hostname (SNI) for each
+  variants = {
+    secure = {
+      sni = "dns.quad9.net";
+      ipv4 = [
+        "9.9.9.9"
+        "149.112.112.112"
+      ];
+      ipv6 = [
+        "2620:fe::fe"
+        "2620:fe::9"
+      ];
+    };
+    unfiltered = {
+      sni = "dns10.quad9.net";
+      ipv4 = [
+        "9.9.9.10"
+        "149.112.112.10"
+      ];
+      ipv6 = [
+        "2620:fe::10"
+        "2620:fe::fe:10"
+      ];
+    };
+    ecs = {
+      sni = "dns11.quad9.net";
+      ipv4 = [
+        "9.9.9.11"
+        "149.112.112.11"
+      ];
+      ipv6 = [
+        "2620:fe::11"
+        "2620:fe::fe:11"
+      ];
+    };
+  };
+
+  variant = variants.${cfg.variant};
+
+  addresses = variant.ipv4 ++ lib.optionals cfg.ipv6 variant.ipv6;
+
+  # Append "#hostname" to the addresses of Quad9 so systemd-resolved can verify
+  # the certificate.  Other modules read networking.nameservers as well, so the
+  # suffix only goes into the configuration of systemd-resolved.
+  withSni = a: if lib.elem a addresses then "${a}#${variant.sni}" else a;
+
+  resolved = config.services.resolved.enable;
+in
+{
+  options.services.quad9 = {
+    enable = lib.mkEnableOption "Quad9 as the system DNS resolver";
+
+    variant = lib.mkOption {
+      type = lib.types.enum (lib.attrNames variants);
+      default = "secure";
+      description = ''
+        Which Quad9 service to use:
+
+        - `secure`: malware blocking and DNSSEC validation (9.9.9.9)
+        - `unfiltered`: no malware blocking and no DNSSEC validation (9.9.9.10)
+        - `ecs`: malware blocking, DNSSEC validation and EDNS Client Subnet (9.9.9.11)
+
+        See <https://quad9.net/service/service-addresses-and-features>.
+      '';
+    };
+
+    ipv6 = lib.mkOption {
+      type = lib.types.bool;
+      default = config.networking.enableIPv6;
+      defaultText = lib.literalExpression "config.networking.enableIPv6";
+      description = "Whether to include the IPv6 addresses of Quad9.";
+    };
+
+    dnsOverTls = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      description = ''
+        Whether to encrypt DNS queries with DNS-over-TLS.  This enables
+        systemd-resolved, which also verifies the certificate of Quad9.
+
+        The setting becomes the default for every DNS server, so other entries
+        of {option}`networking.nameservers` and DNS servers obtained through
+        DHCP are contacted over TLS as well.  Names that only such a server
+        knows, for example hosts on the local network, therefore do not
+        resolve unless DNS-over-TLS is disabled for that link.
+
+        Name resolution fails wherever the certificate cannot be verified.
+        This includes the initrd when
+        {option}`boot.initrd.services.resolved.enable` is set, since the
+        initrd lacks a CA bundle.  It also includes machines without a
+        battery-backed real-time clock until the clock is set, and as NTP
+        servers are usually given by name, such a machine may never set its
+        clock unless {option}`networking.timeServers` lists addresses.
+      '';
+    };
+
+    dnssec = lib.mkOption {
+      type = lib.types.enum [
+        "true"
+        "allow-downgrade"
+        "false"
+      ];
+      default = "allow-downgrade";
+      description = ''
+        Local DNSSEC validation mode of systemd-resolved, see `DNSSEC=` in
+        {manpage}`resolved.conf(5)`.  Only applies when systemd-resolved is
+        enabled.
+      '';
+    };
+
+    overrideDhcp = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      description = ''
+        Whether to prevent DNS servers provided by DHCP or NetworkManager from
+        taking over.
+
+        With systemd-resolved, Quad9 becomes the preferred route for all
+        domains, and per-link DNS servers only answer for their own search
+        domains.  Otherwise, dhcpcd and NetworkManager are kept from rewriting
+        {file}`/etc/resolv.conf`.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable (
+    lib.mkMerge [
+      {
+        networking.nameservers = addresses;
+
+        # DNS-over-TLS is implemented by systemd-resolved
+        services.resolved.enable = lib.mkIf cfg.dnsOverTls true;
+      }
+
+      (lib.mkIf resolved {
+        services.resolved.settings.Resolve = {
+          DNS = lib.mkIf cfg.dnsOverTls (map withSni config.networking.nameservers);
+          DNSOverTLS = lib.mkIf cfg.dnsOverTls (lib.mkDefault true);
+          DNSSEC = lib.mkDefault cfg.dnssec;
+          # Prefer the global servers over per-link ones for every domain
+          Domains = lib.mkIf cfg.overrideDhcp (config.networking.search ++ [ "~." ]);
+        };
+      })
+
+      # Without systemd-resolved, keep DHCP clients from rewriting /etc/resolv.conf
+      (lib.mkIf (cfg.overrideDhcp && !resolved) {
+        networking.networkmanager.dns = lib.mkDefault "none";
+        networking.dhcpcd.extraConfig = "nohook resolv.conf";
+      })
+    ]
+  );
+
+  meta.maintainers = with lib.maintainers; [ yiyu ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index c14e4b206fea..f1af492e6b4b 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1585,6 +1585,7 @@ in
   qownnotes = runTest ./qownnotes.nix;
   qtile = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./qtile/default.nix;
   qtile-extras = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./qtile-extras/default.nix;
+  quad9 = runTest ./quad9.nix;
   quake3 = runTest ./quake3.nix;
   qui = runTest ./qui.nix;
   quicktun = runTest ./quicktun.nix;
diff --git a/nixos/tests/quad9.nix b/nixos/tests/quad9.nix
new file mode 100644
index 000000000000..63febaf71595
--- /dev/null
+++ b/nixos/tests/quad9.nix
@@ -0,0 +1,135 @@
+{ lib, pkgs, ... }:
+let
+  # Throwaway CA and a certificate for the DNS-over-TLS hostname of Quad9
+  certs = pkgs.runCommand "quad9-test-certs" { nativeBuildInputs = [ pkgs.openssl ]; } ''
+    mkdir $out
+    openssl req -x509 -newkey ec -pkeyopt ec_paramgen_curve:prime256v1 -nodes -days 36500 \
+      -subj '/CN=Test CA' -keyout ca.key -out $out/ca.crt
+    openssl req -newkey ec -pkeyopt ec_paramgen_curve:prime256v1 -nodes \
+      -subj '/CN=dns.quad9.net' -keyout $out/server.key -out server.csr
+    echo 'subjectAltName = DNS:dns.quad9.net' > server.ext
+    openssl x509 -req -in server.csr -CA $out/ca.crt -CAkey ca.key -days 36500 \
+      -extfile server.ext -out $out/server.crt
+  '';
+
+  # Address, default route and DNS server all come from the router
+  dhcpClient = {
+    networking.useDHCP = false;
+    networking.interfaces.eth1 = {
+      useDHCP = true;
+      ipv4.addresses = lib.mkForce [ ];
+    };
+  };
+in
+{
+  name = "quad9";
+  meta.maintainers = with lib.maintainers; [ yiyu ];
+
+  nodes = {
+    # Home router that offers its own DNS server over DHCP.  As the default
+    # gateway, it also stands in for Quad9 on its anycast addresses.
+    router =
+      { config, ... }:
+      {
+        networking.firewall.enable = false;
+        networking.interfaces.eth1.ipv4.addresses = [
+          {
+            address = "9.9.9.9";
+            prefixLength = 32;
+          }
+          {
+            address = "149.112.112.112";
+            prefixLength = 32;
+          }
+        ];
+
+        # Quad9 stand-in, reachable over DNS-over-TLS only
+        services.unbound = {
+          enable = true;
+          enableRootTrustAnchor = false;
+          resolveLocalQueries = false;
+          settings.server = {
+            interface = [
+              "9.9.9.9@853"
+              "149.112.112.112@853"
+            ];
+            access-control = [ "192.168.1.0/24 allow" ];
+            tls-service-pem = "${certs}/server.crt";
+            tls-service-key = "${certs}/server.key";
+            local-zone = [ ''"." static'' ];
+            # Unsigned, hence under .test, which systemd-resolved does not validate
+            local-data = [ ''"example.test. A 192.0.2.9"'' ];
+          };
+        };
+
+        # Router's own resolver, which answers differently
+        services.dnsmasq = {
+          enable = true;
+          resolveLocalQueries = false;
+          settings = {
+            listen-address = config.networking.primaryIPAddress;
+            bind-dynamic = true;
+            dhcp-range = "192.168.1.100,192.168.1.199";
+            domain = "lan";
+            no-resolv = true;
+            address = "/example.test/192.0.2.53";
+            host-record = "printer.lan,192.168.1.50";
+            log-queries = true;
+          };
+        };
+      };
+
+    client = {
+      imports = [ dhcpClient ];
+      services.quad9.enable = true;
+      security.pki.certificateFiles = [ "${certs}/ca.crt" ];
+      # Lets dhcpcd hand the DNS server from DHCP to systemd-resolved
+      security.polkit.enable = true;
+    };
+
+    plain = {
+      imports = [ dhcpClient ];
+      services.quad9 = {
+        enable = true;
+        dnsOverTls = false;
+      };
+    };
+  };
+
+  testScript =
+    { nodes, ... }:
+    let
+      routerAddress = nodes.router.networking.primaryIPAddress;
+    in
+    ''
+      start_all()
+      router.wait_for_unit("unbound.service")
+      router.wait_for_open_port(853, "9.9.9.9")
+      router.wait_for_unit("dnsmasq.service")
+
+      with subtest("Queries go to Quad9 over DNS-over-TLS"):
+          client.wait_for_unit("systemd-resolved.service")
+          # dhcpcd hands the DNS server of the router to systemd-resolved
+          client.wait_until_succeeds("resolvectl dns eth1 | grep -F '${routerAddress}'")
+          out = client.succeed("resolvectl query --cache=no example.test")
+          t.assertIn("192.0.2.9", out)
+          t.assertIn("encrypted transport: yes", out)
+          # Strict mode, which verifies the certificate, not opportunistic
+          client.succeed("resolvectl status | grep -F +DNSOverTLS")
+          client.succeed("getent hosts example.test | grep -F 192.0.2.9")
+
+      with subtest("Quad9 is preferred over the DNS server from DHCP"):
+          # Router lacks DNS-over-TLS, so turn it off for its link
+          client.succeed("resolvectl dnsovertls eth1 no")
+          client.succeed("resolvectl query --cache=no example.test | grep -F 192.0.2.9")
+          # Search domains from DHCP still go to the router
+          client.succeed("resolvectl query printer.lan | grep -F 192.168.1.50")
+          router.wait_until_succeeds("journalctl -u dnsmasq | grep -F 'query[A] printer.lan'")
+          router.fail("journalctl -u dnsmasq | grep -F example.test")
+
+      with subtest("Plain DNS leaves out the DNS server from DHCP"):
+          plain.wait_until_succeeds("dhcpcd -U eth1 | grep -F 'domain_name_servers=' | grep -F '${routerAddress}'")
+          plain.succeed("grep -Fx 'nameserver 9.9.9.9' /etc/resolv.conf")
+          plain.fail("grep -F '${routerAddress}' /etc/resolv.conf")
+    '';
+}
