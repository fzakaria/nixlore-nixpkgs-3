From: "paumr" <paum@bdisk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/bind: zonefiles can be declared with nix
Date: Sat, 16 May 2020 20:10:21 +0000
Message-ID: <87973.patch.e6048fe7ddf6@nixpkgs.nixlore.dev>
In-Reply-To: <87973@nixpkgs.nixlore.dev>
References: <87973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87973/commits/e6048fe7ddf657593112fa49c51757988f794c8b
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/bind.nix | 147 +++++++++++++++++++--
 nixos/tests/bind.nix                       |  70 ++++++++--
 2 files changed, 196 insertions(+), 21 deletions(-)

diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
index 20eef2c3455b..0e2149c2bc1f 100644
--- a/nixos/modules/services/networking/bind.nix
+++ b/nixos/modules/services/networking/bind.nix
@@ -18,15 +18,28 @@ let
         description = "Name of the zone.";
       };
       master = mkOption {
-        description = "Master=false means slave server";
         type = types.bool;
+        default = true;
+        description = ''
+          Flag to indicate that this zone is a master.
+          master=false indicates that this is a slave.
+        '';
       };
       file = mkOption {
-        type = types.either types.str types.path;
-        description = "Zone file resource records contain columns of data, separated by whitespace, that define the record.";
+        type = with types; nullOr (oneOf [ str path (submodule fileOpts) ]);
+        default = null;
+        description = ''
+          Path to a zonefile, or attrset to generate one.
+          Example:
+          { records = [
+                { name = "ns"; value = "192.168.1.1"; }
+              ];
+          };
+        '';
       };
       masters = mkOption {
         type = types.listOf types.str;
+        default = [ ];
         description = "List of servers for inclusion in stub and secondary zones.";
       };
       slaves = mkOption {
@@ -41,6 +54,22 @@ let
       };
     };
   };
+  zoneFile = { name, opts }: pkgs.writeText "zone-${name}.conf"
+    ''
+        $TTL ${opts.default_ttl}
+        @  IN  SOA  ${opts.name_primary}.${name}. ${opts.owner} (
+            ${builtins.toString opts.serial}  ; serial
+            ${opts.refresh}  ; refresh
+            ${opts.retry}  ; retry
+            ${opts.expire}  ; expire
+            ${opts.minimum_ttl})  ; minimum ttl
+            NS  ${opts.name_primary}.${name}.
+        ${concatMapStrings (
+        x: ''
+          ${x.name} ${if x.ttl == null then opts.default_ttl else x.ttl} IN ${x.type} ${x.value}
+        ''
+      ) opts.records}
+    '';
 
   confFile = pkgs.writeText "named.conf"
     ''
@@ -67,11 +96,13 @@ let
       ${cfg.extraConfig}
 
       ${ concatMapStrings
-          ({ name, file, master ? true, slaves ? [], masters ? [], extraConfig ? "" }:
-            ''
-              zone "${name}" {
-                type ${if master then "master" else "slave"};
-                file "${file}";
+      ({ name, file, master, slaves, masters, extraConfig }:
+        # generate zone-file if file is an attrset, else use file
+        # checks if the attrs isn't a derivation in case something like pkgs.writeText was assigned to the file.
+          ''
+            zone "${name}" {
+              type ${if master then "master" else "slave"};
+              file "${if (builtins.isAttrs file) && !(isDerivation file) then zoneFile { inherit name; opts = file; } else file}";
                 ${ if master then
                    ''
                      allow-transfer {
@@ -92,6 +123,99 @@ let
           (attrValues cfg.zones) }
     '';
 
+  fileOpts = {
+    options = {
+      owner = mkOption {
+        default = "admin.your-domain.org";
+        description = ''
+          Email address of the servers technical contact (the @ is replaced by a dot).
+        '';
+      };
+      name_primary = mkOption {
+        default = "ns";
+        example = "ns1";
+        description = ''
+          This will be used to generate the name of the primary DNS server.
+          The primary DNS server's name will be: <command>{fileSettings.name_primary}.{name}"</command>
+        '';
+      };
+      serial = mkOption {
+        default = 1;
+        type = types.ints.unsigned;
+        description = ''
+          Unsigned 32bit int, version-number of the zone, should be incremented with each change.
+        '';
+      };
+      refresh = mkOption {
+        default = "8H";
+        description = ''
+          Time interval between checks of the primary nameserver's serial number.
+        '';
+      };
+      retry = mkOption {
+        default = "2H";
+        description = ''
+          Time interval to wait prior to retrying a failed attempt to updated a zone.
+        '';
+      };
+      expire = mkOption {
+        default = "4W";
+        description = ''
+          Time interval to wait before considering the primary server unavailable.
+        '';
+      };
+      minimum_ttl = mkOption {
+        default = "1D";
+        description = ''
+          Time interval of caching a negative response.
+        '';
+      };
+      default_ttl = mkOption {
+        default = "3D";
+        description = ''
+          Default TTL.
+        '';
+      };
+
+      records = mkOption {
+        type = with types;
+          listOf (
+            submodule {
+              options = {
+                name = mkOption {
+                  type = str;
+                  example = "test";
+                  description = "Start of test.mydomain.local .";
+                };
+                type = mkOption {
+                  type = enum [ "A" "AAAA" "NS" "MX" "CNAME" "RP" "TXT" "SOA" "HINFO" "SRV" "DANE" "TLSA" "DS" "CAA" ];
+                  default = "A";
+                  example = "CNAME";
+                  description = "Type of records.";
+                };
+                value = mkOption {
+                  default = "127.0.0.1";
+                  type = str;
+                  example = "192.168.1.1";
+                  description = "Value of dns entry.";
+                };
+                ttl = mkOption {
+                  default = "3H";
+                  type = str;
+                  example = "3H";
+                  description = "TTL";
+                };
+              };
+            }
+          );
+        default = [ ];
+        example = [{ name = "ns"; value = "192.168.1.1"; type = "A"; }];
+        description = "List of dns-records, you should always set the primary DNS server.";
+      };
+
+    };
+  };
+
 in
 
 {
@@ -209,6 +333,13 @@ in
 
   config = mkIf cfg.enable {
 
+    assertions = [
+      {
+        assertion = (foldr (x: y: y && x.file != null) true (lib.flatten (attrValues cfg.zones)));
+        message = "Each zone specified in bind.zones requires a zone-file.";
+      }
+    ];
+
     networking.resolvconf.useLocalResolver = mkDefault true;
 
     users.users.${bindUser} =
diff --git a/nixos/tests/bind.nix b/nixos/tests/bind.nix
index 82de542703aa..b0f501600884 100644
--- a/nixos/tests/bind.nix
+++ b/nixos/tests/bind.nix
@@ -4,19 +4,52 @@ import ./make-test-python.nix {
   machine = { pkgs, lib, ... }: {
     services.bind.enable = true;
     services.bind.extraOptions = "empty-zones-enable no;";
-    services.bind.zones = lib.singleton {
-      name = ".";
-      master = true;
-      file = pkgs.writeText "root.zone" ''
-        $TTL 3600
-        . IN SOA ns.example.org. admin.example.org. ( 1 3h 1h 1w 1d )
-        . IN NS ns.example.org.
-
-        ns.example.org. IN A    192.168.0.1
-        ns.example.org. IN AAAA abcd::1
-
-        1.0.168.192.in-addr.arpa IN PTR ns.example.org.
-      '';
+    services.bind.zones = {
+      "." = {
+        master = true;
+        file = pkgs.writeText "root.zone" ''
+          $TTL 3600
+          . IN SOA ns.example.org. admin.example.org. ( 1 3h 1h 1w 1d )
+          . IN NS ns.example.org.
+
+          ns.example.org. IN A    192.168.0.1
+          ns.example.org. IN AAAA abcd::1
+
+          1.0.168.192.in-addr.arpa IN PTR ns.example.org.
+        '';
+      };
+      # "fail-with-assert" = {};
+      "minimal" = {
+        name = "minimal";
+        file = {
+          records = [
+            { name = "ns"; value = "192.168.1.1"; }
+          ];
+        };
+      };
+      "common" = {
+        file = {
+          serial = 12;
+          records = [
+            { name = "ns"; value = "192.168.1.1"; }
+            { name = "webserver"; value = "192.168.1.1"; }
+          ];
+        };
+      };
+      "maxconf" = {
+        file = {
+          serial = 1;
+          refresh = "3H";
+          retry = "1H";
+          expire = "1W";
+          minimum_ttl = "1D";
+          name_primary = "ns1";
+          records = [
+            { name = "ns1"; value = "192.168.1.1"; }
+            { name = "ns"; value = "192.168.1.1"; type = "A"; ttl = "3H"; }
+          ];
+        };
+      };
     };
   };
 
@@ -24,5 +57,16 @@ import ./make-test-python.nix {
     machine.wait_for_unit("bind.service")
     machine.wait_for_open_port(53)
     machine.succeed("host 192.168.0.1 127.0.0.1")
+
+    machine.succeed("host ns.example.org 127.0.0.1")
+    machine.fail("host notfound.example.org 127.0.0.1")
+
+    machine.succeed("host ns.common 127.0.0.1")
+    machine.succeed("host webserver.common 127.0.0.1")
+    machine.fail("host notfound.common 127.0.0.1")
+
+    machine.succeed("host ns.maxconf 127.0.0.1")
+
+    machine.succeed("host webserver.common 127.0.0.1")
   '';
 }
