From: "Michael Raitza" <spacefrogg-github@meterriblecrew.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] services.tinydns: Improve module and test; Add functions to generate records
Date: Wed, 21 Nov 2018 20:45:26 +0000
Message-ID: <50891.patch.90f0ce0d60fb@nixpkgs.nixlore.dev>
In-Reply-To: <50891@nixpkgs.nixlore.dev>
References: <50891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50891/commits/90f0ce0d60fbfdb69f764496d6e497c9e386acfd
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 Module improvements:
 - Multiple instances:
   - Create one instance per listening IP address
 - Availability:
   - Generate database at startup and not at evaluation time. In case of a
     hazard, the database can be modified while tinydns is running
   - Service is no longer stopped on configuration change but just its database
     is reloaded
 - Add support to answer long queries via TCP using axfrdns
 - Add support for database propagation and secondary DNS servers:
   - Propagate DNS updates via SSH
 - Failover:
   - In case of a hazard a secondary DNS server can be momentarily promoted to
     primary maintaining uninterrupted service without the need for a working
     NixOS infrastructure

 Extend the nixos test; also tests database propagation via SSH and TCP queries.

 Add functions that generate DNS records suitable for tinydns-data(8), i.e.
 converting null-terminated strings to 256-byte short strings, octal encoding of
 typed data fields and special characters, TAI64 timestamp generation.
---
 lib/default.nix                               |   1 +
 nixos/modules/misc/ids.nix                    |   2 +
 nixos/modules/module-list.nix                 |   2 +-
 nixos/modules/services/networking/tinydns.nix |  55 ----
 .../services/networking/tinydns/default.nix   | 310 ++++++++++++++++++
 .../services/networking/tinydns/lib.nix       |  91 +++++
 nixos/tests/tinydns.nix                       |  82 ++++-
 7 files changed, 469 insertions(+), 74 deletions(-)
 delete mode 100644 nixos/modules/services/networking/tinydns.nix
 create mode 100644 nixos/modules/services/networking/tinydns/default.nix
 create mode 100644 nixos/modules/services/networking/tinydns/lib.nix

diff --git a/lib/default.nix b/lib/default.nix
index e7f59a67abbd..95c442249b6b 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -49,6 +49,7 @@ let
 
     # domain-specific
     fetchers = callLibs ./fetchers.nix;
+    tinydns = callLibs ./tinydns.nix;
 
     # Eval-time filesystem handling
     filesystem = callLibs ./filesystem.nix;
diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 3409e7ba22ea..067ed9e2354b 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -345,6 +345,7 @@ in
       zoneminder = 314;
       paperless = 315;
       #mailman = 316;  # removed 2019-08-30
+      tinydns = 316;
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
@@ -645,6 +646,7 @@ in
       zoneminder = 314;
       paperless = 315;
       #mailman = 316;  # removed 2019-08-30
+      tinydns = 316;
 
       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 448d432853d3..276de783feba 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -745,7 +745,7 @@
   ./services/networking/tedicross.nix
   ./services/networking/thelounge.nix
   ./services/networking/tinc.nix
-  ./services/networking/tinydns.nix
+  ./services/networking/tinydns/default.nix
   ./services/networking/tftpd.nix
   ./services/networking/trickster.nix
   ./services/networking/tox-bootstrapd.nix
diff --git a/nixos/modules/services/networking/tinydns.nix b/nixos/modules/services/networking/tinydns.nix
deleted file mode 100644
index 79507b2ebcdd..000000000000
--- a/nixos/modules/services/networking/tinydns.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-{
-  ###### interface
-
-  options = {
-    services.tinydns = {
-      enable = mkOption {
-        default = false;
-        type = types.bool;
-        description = "Whether to run the tinydns dns server";
-      };
-
-      data = mkOption {
-        type = types.lines;
-        default = "";
-        description = "The DNS data to serve, in the format described by tinydns-data(8)";
-      };
-
-      ip = mkOption {
-        default = "0.0.0.0";
-        type = types.str;
-        description = "IP address on which to listen for connections";
-      };
-    };
-  };
-
-  ###### implementation
-
-  config = mkIf config.services.tinydns.enable {
-    environment.systemPackages = [ pkgs.djbdns ];
-
-    users.users.tinydns.isSystemUser = true;
-
-    systemd.services.tinydns = {
-      description = "djbdns tinydns server";
-      wantedBy = [ "multi-user.target" ];
-      after = [ "network.target" ];
-      path = with pkgs; [ daemontools djbdns ];
-      preStart = ''
-        rm -rf /var/lib/tinydns
-        tinydns-conf tinydns tinydns /var/lib/tinydns ${config.services.tinydns.ip}
-        cd /var/lib/tinydns/root/
-        ln -sf ${pkgs.writeText "tinydns-data" config.services.tinydns.data} data
-        tinydns-data
-      '';
-      script = ''
-        cd /var/lib/tinydns
-        exec ./run
-      '';
-    };
-  };
-}
diff --git a/nixos/modules/services/networking/tinydns/default.nix b/nixos/modules/services/networking/tinydns/default.nix
new file mode 100644
index 000000000000..d524d63659ca
--- /dev/null
+++ b/nixos/modules/services/networking/tinydns/default.nix
@@ -0,0 +1,310 @@
+{ config, lib, pkgs, ... }:
+
+let
+  inherit (lib) any concatStrings getBin id literalExample mapAttrs'
+    mapAttrsToList mkDefault mkEnableOption mkIf mkMerge mkOption nameValuePair
+    optionalString types;
+  inherit (builtins) elemAt head isFunction isList isString length tail;
+
+  dnsLib = rec {
+    parseRecord = f: l: if isFunction f
+                        then if (length l) > 0
+                             then parseRecord (f (head l)) (tail l)
+                             else parseRecord (f "") []
+                        else f;
+
+    dataFlagsSet = record: ttl: ts: location: record // { inherit ttl ts location; };
+
+    Flag = parseRecord dataFlagsSet;
+    AFSDB = parseRecord (cell: server: dataFlagsSet
+      { inherit cell server; });
+    SRV = parseRecord (service: priority: weight: port: target: dataFlagsSet
+      { inherit service priority weight port target; });
+    TXT = parseRecord (service: txt: dataFlagsSet { inherit service txt; });
+    URI = parseRecord (service: priority: weight: payload: dataFlagsSet { inherit service priority weight payload; });
+  };
+
+  convRec = r: if isList r
+               then let type = elemAt r 0;
+                    in { inherit type; } // (dnsLib.${type} (tail r))
+               else (if isString r
+                     then { type = "DATA"; data = r; }
+                     else r);
+  libTinydns = import ./tinydns/lib.nix { inherit lib; };
+in {
+  ###### interface
+
+  options = {
+    services.tinydns = mkOption {
+      description = "An attribute set of tinydns service configurations. Each Attribute must name the IP address this server will listen on.";
+      example = literalExample ''
+        services.tinydns = {
+          "128.1.2.3" = {
+            enable = true;
+            data = "=host.on.network.a:128.1.2.3";
+          };
+          "10.0.0.1" = {
+            enable = true;
+            data = "=host.on.network.b:10.0.0.1";
+          };
+        }
+      '';
+      default = {};
+      type = types.attrsOf (types.submodule (
+      { config, name, ... }:
+      {
+        options = {
+          enable = mkOption {
+            default = false;
+            type = types.bool;
+            description = ''
+              Whether to run the tinydns DNS server on the IP address given as
+              the submodule's name. To answer queries larger than 512 bytes,
+              make sure to also enable <literal>listenTCP</literal>.
+            '';
+          };
+
+          data = mkOption {
+            default = [];
+            type = with types; listOf unspecified;
+            apply = map convRec;
+            description = ''
+              DNS records, one per line, in the format described in
+              <citerefentry><refentrytitle>tinydns-data</refentrytitle><manvolnum>8</manvolnum></citerefentry>.
+              Many advanced records need special encoding when appearing inside this
+              file. Use the functions from <literal>lib.tinydns</literal> to
+              generate various kinds of records. All record-building functions
+              accept a variable amount of arguments with unspecified arguments
+              filled up with the empty string. See also the example below.
+
+              The following record-building functions are implemented in
+              <literal>lib.tinydns</literal>:
+
+              <literal>Flag</literal> has one mandatory argument; a DNS
+              record in the format described in
+              <citerefentry><refentrytitle>tinydns-data</refentrytitle><manvolnum>8</manvolnum></citerefentry>;
+              adds up to three additional flags to the DNS record, TTL, timestamp
+              from which this record becomes valid and the location it is valid in.
+              All other record-building functions also respect these flags as their
+              last three arguments in addition to the arguments that are relevant
+              for their particular type. TTL must be an integer. If timestamp is
+              given as an integer, it is taken as a UNIX timestamp, otherwise it
+              must be a string and is taken to be a hex-encoded TAI64 timestamp.
+              Location must be a string.
+
+              <literal>AFSDB</literal> has two mandatory arguments;
+              the requested AFS cell and the database server.
+
+              <literal>SRV</literal> has five mandatory arguments; the
+              requested service, a priority (int), a weight (int), a port (int), and
+              a target.
+
+              <literal>TXT</literal> has two mandatory arguments; the
+              requested service and a data field in the format that the service
+              requires.
+
+              <literal>URI</literal> has four mandatory arguments; the
+              requested service, a priority (int), a weight (int), and a target.
+            '';
+            # example = literalExample ''
+            #   ['''
+            #   %ex
+            #   %in:10.0.0
+            #   .example.com:127.0.0.2:b
+            #   =server.example.com:1.2.3.4:::ex
+            #   =server.example.com:10.0.0.1:3600:400000005c0f6e84:in
+            #   +future.example.com:127.0.0.127
+            #   '''
+            #   ''${TXT [ "_kerberos.example.com" "EXAMPLE.COM" 360 ]}
+            #   ''${SRV [ "_kerberos._udp.example.com" 10 100 88 "current.example.com." ]}
+            #   ''${URIs [ [ "_kerberos.EXAMPLE.COM" 10 1 "krb5srv:m:udp:current.example.com" "" 1542812577 ]
+            #           [ "_kerberos.EXAMPLE.COM" 10 1 "krb5srv:m:udp:future.example.com"  "" "410000005c6bd4d3" ] ]}
+            #   ]
+            # '';
+          };
+
+          listenTCP = mkOption {
+            type = types.bool;
+            default = false;
+            description = ''
+              Also answer queries via TCP. You need this to answer queries whose
+              responses are larger than 512 bytes and for zone transfers via AXFR
+              (not supported, use <literal>secondaries</literal> instead).
+            '';
+          };
+
+          rootPath = mkOption {
+            internal = true;
+            type = types.str;
+            default = "/run/tinydns-${name}";
+            description = ''
+              Set this to an on-disk location to permanently store the DNS record database.
+            '';
+          };
+
+          secondaries = mkOption {
+            type = types.attrsOf (types.submodule (
+            { config, name, ... }:
+            {
+              options = {
+                uri = mkOption {
+                  type = types.str;
+                  example = "tinydns@secondary.example.com";
+                  description = ''
+                    SSH connection uri to the secondary server. On zone updates the
+                    new set of DNS records is transferred to this secondary server
+                    via SSH. Make sure to add the secondary's SSH host key to
+                    programs.ssh.knownHosts!
+                  '';
+                };
+                sshKey = mkOption {
+                  type = types.str;
+                  example = "/some/secure/location";
+                  description = ''
+                    File location of the private SSH key to authenticate zone
+                    updates to the secondary server.
+                  '';
+                };
+              };
+              config = {};
+            }));
+            default = {};
+            description = ''
+              Set of secondary DNS servers. Updates to this server's DNS records are
+              sent to secondaries via SSH.
+            '';
+          };
+
+          secondary.enable = mkEnableOption "Configure this tinydns instance as a secondary server receiving its data via SSH.";
+
+          secondary.sshKey = mkOption {
+            type = types.str;
+            description = "SSH key to authenticate zone transfers to the secondary DNS server.";
+            default = "";
+          };
+        };
+      }));
+    };
+  };
+
+  ###### implementation
+
+  config = mkMerge [
+    (mkIf ((any id (mapAttrsToList (_: v: v.enable) config.services.tinydns))
+           && (any id (mapAttrsToList (_: v: v.secondaries != {}) config.services.tinydns))) {
+      # Restrict to a single session at a time
+      services.openssh.extraConfig = ''
+        Match User tinydns
+        MaxSessions=1
+        Match All
+      '';
+    })
+
+    (mkIf (any id (mapAttrsToList (_: v: v.enable) config.services.tinydns)) {
+
+      environment.systemPackages = [ pkgs.djbdns ];
+
+      users.users.tinydns = {
+        isSystemUser = true;
+        uid = config.ids.uids.tinydns;
+        group = "tinydns";
+        shell = "/run/current-system/sw/bin/bash";
+        openssh.authorizedKeys.keys = mapAttrsToList (name: cfg: let
+          # Expects tinydns data on standard input
+          tinydnsReceive = pkgs.writeScript "tinydns-receive" ''
+        #!${pkgs.stdenv.shell} -e
+        cd ${lib.escapeShellArg cfg.rootPath}
+        (
+          flock -n 5 || exit 1
+          mv data data.backup
+          cat >data
+          if ${getBin pkgs.djbdns}/bin/tinydns-data ; then
+            rm data.backup
+          else
+            mv data.backup data
+          fi
+          # Do not allow zone transfers to run more often than once per second due to
+          # minimum DNS record time resolution.
+          sleep 1
+        ) 5>data-lock
+        '';
+        in optionalString (cfg.secondary.sshKey != "") ''
+        restrict,command="${tinydnsReceive}" ${cfg.secondary.sshKey}
+      '') config.services.tinydns;
+      };
+      users.groups.tinydns = {
+        gid = config.ids.gids.tinydns;
+      };
+
+      systemd.services = (mapAttrs' (ip: cfg: nameValuePair "tinydns-${ip}" {
+        enable = cfg.enable;
+        description = "djbdns tinydns server";
+        wantedBy = [ "multi-user.target" ];
+        after = [ "network-online.target" ];
+        requires = [ "network-online.target" ];
+        environment = {
+          IP = ip;
+          ROOT = cfg.rootPath;
+          UID = "${toString config.users.users.tinydns.uid}";
+          GID = "${toString config.users.groups.tinydns.gid}";
+          AXFR_JOBS = "2"; # Number of concurrent zone transfers to secondary servers.
+        };
+        path = with pkgs; [ coreutils djbdns ];
+        serviceConfig = {
+          # Drops privileges and chroots to ROOT by itself
+          ExecStart = "${getBin pkgs.djbdns}/bin/tinydns";
+          LimitDATA = mkDefault "40000000";
+          RestartSec = 1;
+          Restart = "always";
+        };
+        preStart = ''
+        rm -rf "$ROOT"
+        mkdir -m750 -p "$ROOT"
+        chown ''${UID}:''${GID} "$ROOT"
+        cd "$ROOT"
+        ${if cfg.secondary.enable then "touch data" else "ln -sf ${pkgs.writeText "tinydns-data" (libTinydns.toTxt cfg.data)} data"}
+        tinydns-data
+      '';
+        reload = let
+          tinydnsSend = pkgs.writeText "tinydns-send.mk"
+            (concatStrings
+              (mapAttrsToList (k: v: "-a -x -S none -T -i ${v.sshKey} ${v.uri}")
+                cfg.secondaries));
+        in ''
+        cd "$ROOT"
+        ${optionalString (!cfg.secondary.enable) "ln -sf ${pkgs.writeText "tinydns-data" (libTinydns.toTxt cfg.data)} data"}
+        tinydns-data
+        ${optionalString (cfg.secondaries != {})
+          "${getBin pkgs.findutils}/bin/xargs -L $AXFR_JOBS -P $AXFR_JOBS -a ${tinydnsSend} ${getBin pkgs.openssh}/bin/ssh <data"}
+      '';
+        reloadIfChanged = true;
+      }) config.services.tinydns) // (mapAttrs' (ip: cfg: nameValuePair "axfrdns-${ip}@" {
+        enable = cfg.enable;
+        description = "axfrdns tcp dns server";
+        after = [ "tinydns-${ip}.service" ];
+        requires = [ "tinydns-${ip}.service" ];
+        environment = {
+          IP = ip;
+          ROOT = cfg.rootPath;
+          AXFR = ""; # Do not allow any zone transfers!
+          UID = "${toString config.users.users.tinydns.uid}";
+          GID = "${toString config.users.groups.tinydns.gid}";
+        };
+        serviceConfig = {
+          StandardInput = "socket";
+          StandardError = "journal";
+          ExecStart = "${getBin pkgs.djbdns}/bin/axfrdns";
+          LimitDATA = mkDefault "15000000";
+        };
+      }) config.services.tinydns);
+
+      systemd.sockets = mapAttrs' (ip: cfg: nameValuePair "axfrdns-${ip}" {
+        enable = cfg.enable;
+        wantedBy = [ "sockets.target" ];
+        description = "axfrdns socket";
+        listenStreams = [ "${ip}:53" ];
+        socketConfig.Accept = true;
+      }) config.services.tinydns;
+    })
+  ];
+}
diff --git a/nixos/modules/services/networking/tinydns/lib.nix b/nixos/modules/services/networking/tinydns/lib.nix
new file mode 100644
index 000000000000..8b7cf5607425
--- /dev/null
+++ b/nixos/modules/services/networking/tinydns/lib.nix
@@ -0,0 +1,91 @@
+{ lib }:
+let
+  inherit (lib) concatStrings concatMapStringsSep mod splitString;
+  inherit (builtins) genList head isString replaceStrings stringLength
+  substring;
+
+  _lib = rec {
+
+    # Convert a number base 10 to another number base k (k <= 16)
+    # l determins the 0 prefixed length of the output.
+    # Returns the output as a string
+    klconv = k: l: num:
+      let
+        snum = { base = k; d = num; c = 0; result = ""; };
+        replaceDigit = d: replaceStrings [ "10" "11" "12" "13" "14" "15" ]
+          [  "a"  "b"  "c"  "d"  "e"  "f" ] d;
+        kconvDigit = { d, ... }@args:
+          args // { d = args.d / args.base;
+                    result = replaceDigit (toString (d - ((d / args.base) * args.base))) + args.result;
+                  };
+        kconv' = snum:
+          if snum.d == 0
+          then if stringLength snum.result < l
+               then (concatStrings (genList (_: "0") (l - stringLength snum.result))) + snum.result
+               else snum.result
+          else kconv' (kconvDigit snum);
+      in kconv' snum;
+
+    # Convert integer to octal code string of 16 or 8 bits
+    octconv16 = x: let
+      low = mod x 256;
+      high = (mod x 65536) / 256;
+    in "\\" + (substring 0 3 (klconv 8 3 high)) + "\\" + (substring 0 3 (klconv 8 3 low));
+    octconv8 = x: let s =(klconv 8 3 x); in "\\" + (substring 0 3 s);
+
+    # Convert seconds since Epoch to TAI64 into hex-coded string external format
+    epochToTAI64 = epoch: klconv 16 0 (4611686018427387904 + epoch);
+
+    # Quote special characters with octal replacements to suit tinydns-data
+    quoteDATA = s: replaceStrings
+      [ " "     "#"     ":"     ]
+      [ "\\040" "\\043" "\\072" ] s;
+
+    # Convert string into fixed-length string
+    # abcd -> \004abcd
+    fixedString = s: let
+      prefixShort = short: (octconv8 (stringLength short)) + (quoteDATA short);
+      fixedString' = s:
+        if stringLength s > 255
+        then (prefixShort (substring 0 255 s))+ (fixedString' (substring 255 (stringLength s) s))
+        else prefixShort s;
+    in
+      if stringLength s <= 65280 then fixedString' s
+      else abort "String payload too big, must be less than 65281 bytes";
+
+    # Split target at '.' into a length-prefixed string list suitable for tinydns-data
+    # abcd.ef. -> \004abcd\002ef\000
+    splitTarget = target:
+      concatStrings (map fixedString (splitString "." target));
+
+    # Make a DNS record by taking a prefabricated record and parsing the
+    # additional flags ttl, timestamp and location
+    dataFlags = { ttl ? "", ts ? "", location ? "", ... }:
+      ":${if ttl == null then "" else if isString ttl then ttl else toString ttl}"
+      + ":${if ts == null then "" else if isString ts then ts else epochToTAI64 ts}"
+      + ":" + location;
+
+    # Verbatim record. Take data as is.
+    DATA = { data, ...}@args: data;
+
+    # Make an AFSDB DNS record
+    AFSDB = { cell, server, ... }@args:
+      ":${cell}:18:" + (octconv16 1) + (splitTarget server) + (dataFlags args);
+
+    # Make a SRV DNS record
+    SRV = { service, priority, weight, port, target, ... }@args:
+      ":${service}:33:" + (concatStrings (map octconv16 [ priority weight port ])) + (splitTarget target) + dataFlags args;
+
+    # Make a TXT DNS record
+    TXT = { service, txt, ... }@args:
+      ":${service}:16:" + (fixedString txt) + (dataFlags args);
+
+    # Make a URI DNS record
+    URI = { service, priority, weight, payload, ... }@args:
+      ":${service}:256:" + "${octconv16 priority}${octconv16 weight}" + (quoteDATA payload) + (dataFlags args);
+  }; # _lib
+
+# Update the documentation of services.tinydns.*.data when adding new record-building functions, here!
+in {
+  toTxt = concatMapStringsSep "\n" (record: _lib.${record.type} record);
+}
diff --git a/nixos/tests/tinydns.nix b/nixos/tests/tinydns.nix
index b80e3451700a..eb37d1bdefc1 100644
--- a/nixos/tests/tinydns.nix
+++ b/nixos/tests/tinydns.nix
@@ -1,26 +1,72 @@
-import ./make-test-python.nix ({ lib, ...} : {
+import ./make-test.nix ({ pkgs, lib, ... }:
+let
+  keys = import ./ssh-keys.nix pkgs;
+in {
   name = "tinydns";
-  meta = {
-    maintainers = with lib.maintainers; [ basvandijk ];
-  };
+  meta.maintainers = with lib.maintainers; [ basvandijk spacefrogg ];
+
   nodes = {
-    nameserver = { config, lib, ... } : let
-      ip = (lib.head config.networking.interfaces.eth1.ipv4.addresses).address;
-    in {
-      networking.nameservers = [ ip ];
-      services.tinydns = {
-        enable = true;
-        inherit ip;
-        data = ''
-          .foo.bar:${ip}
-          +.bla.foo.bar:1.2.3.4:300
-        '';
+    authority = { lib, ... }: {
+      services.tinydns."0.0.0.0".enable = true;
+      services.tinydns."0.0.0.0".listenTCP = true;
+      services.tinydns."0.0.0.0".data = [
+        ''
+        .example.com:127.0.0.2:b
+        =current.example.com:127.0.0.127
+        +future.example.com:127.0.0.127''
+        [ "TXT" "_kerberos.example.com" "EXAMPLE.COM" 360 ]
+        [ "SRV" "_kerberos._udp.example.com" 10 100 88 "current.example.com." ]
+        [ "URI" "_kerberos.EXAMPLE.COM" 10 1 "krb5srv:m:udp:current.example.com" null 1542812577]
+        [ "URI" "_kerberos.EXAMPLE.COM" 10 1 "krb5srv:m:udp:future.example.com"  "" "410000005c6bd4d3"]
+        [ "TXT" "verylong.example.com" "loooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooong"]
+      ];
+      services.tinydns."0.0.0.0".secondaries.subordinate = {
+        # Inject ssh options
+        uri = "-o StrictHostKeyChecking=no tinydns@192.168.1.2";
+        sshKey = "/run/tinydns-0.0.0.0/key";
       };
     };
+    subordinate = { ... }: {
+      networking.firewall.enable = false;
+      services.openssh.enable = true;
+      services.tinydns."0.0.0.0".enable = true;
+      services.tinydns."0.0.0.0".secondary.enable = true;
+      services.tinydns."0.0.0.0".secondary.sshKey = keys.snakeOilPublicKey;
+    };
   };
+
   testScript = ''
-    nameserver.start()
-    nameserver.wait_for_unit("tinydns.service")
-    nameserver.succeed("host bla.foo.bar 192.168.1.1 | grep '1\.2\.3\.4'")
+    startAll;
+
+    $authority->waitForUnit('tinydns-0.0.0.0.service');
+    $authority->execute('cp ${keys.snakeOilPrivateKey} /run/tinydns-0.0.0.0/key; chmod 600 /run/tinydns-0.0.0.0/key; chown tinydns /run/tinydns-0.0.0.0/key');
+    $authority->execute('systemctl stop axfrdns-0.0.0.0.socket');
+    $subordinate->waitForUnit('tinydns-0.0.0.0.service');
+    $subordinate->waitForUnit('sshd.service');
+
+    # Authority-local tests
+    # NS
+    $authority->succeed('dnsq NS example.com 127.0.0.1 | grep -qF "answer: example.com 259200 NS b.ns.example.com"');
+    # TXT
+    $authority->succeed('dnsq TXT _kerberos.example.com 127.0.0.1 | grep -qF "answer: _kerberos.example.com 360 16 \013EXAMPLE.COM"');
+
+    # Long record. Must fail, as TCP service is not running.
+    $authority->succeed('dnsq TXT verylong.example.com 127.0.0.1 | grep -qF "connection refused"');
+    # Start TCP service and repeat
+    $authority->execute('systemctl start axfrdns-0.0.0.0.socket');
+    $authority->waitForUnit('axfrdns-0.0.0.0.socket');
+    $authority->succeed('dnsq TXT verylong.example.com 127.0.0.1 | grep -qF "568 bytes, 1+1+0+0 records"');
+    # SRV
+    $authority->succeed('dnsq 33 _kerberos._udp.example.com 127.0.0.1 | grep -qF "answer: _kerberos._udp.example.com 86400 33 \000\012\000d\000X\007current\007example\003com\000"');
+    # URI, expect 'current.example.com' but not 'future.example.com'
+    $authority->succeed('dnsq 256 _kerberos.example.com 127.0.0.1 | grep -qF "answer: _kerberos.example.com 86400 256 \000\012\000\001krb5srv:m:udp:current.example.com"');
+    $authority->fail('dnsq 256 _kerberos.example.com 127.0.0.1 | grep -qF "answer: _kerberos.example.com 86400 256 \000\012\000\001krb5srv:m:udp:future.example.com"');
+
+    # Must fail, database was not transferred to subordinate, yet.
+    $authority->fail('dnsq NS example.com 192.168.1.2 | grep -qF "answer: example.com 259200 NS b.ns.example.com"');
+    # Transfer database and retry
+    $authority->succeed('systemctl reload tinydns-0.0.0.0.service');
+    $subordinate->succeed('dnsq NS example.com 127.0.0.1 | grep -qF "answer: example.com 259200 NS b.ns.example.com"');
+    $authority->succeed('dnsq NS example.com 192.168.1.2 | grep -qF "answer: example.com 259200 NS b.ns.example.com"');
   '';
 })
