From: "danbst" <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: introduce `foreach`, `combined` and `combined map` idioms
Date: Fri, 08 Mar 2019 21:44:21 +0000
Message-ID: <57091.patch.cda6d115a6ae@nixpkgs.nixlore.dev>
In-Reply-To: <57091@nixpkgs.nixlore.dev>
References: <57091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57091/commits/cda6d115a6ae6ec87ec935a38dcd12b8207f5fd8
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds `foreach` and `combined` functions. They are repainted
versions of following standard lib functions:
- `foreach        == flip map`
- `foreach        == flip mapAttrs` when applied to attrset
- `combined       == concatString`
- `combined "sep" == concatStringSep "sep"`
- `combined map   == flip concatMapStrings`
- `combined "sep" map == flip (concatMapStringsSep "sep")`

The idea behind this rename is to encourage flipped usage of functions
in templaters and other script generators.

Flipped version are often easier to read. They are also more consistent with
existing usage of `optional`, `optionalAttrs`, `mkIf` in sense that
*usually* first argument is shorter (syntatically) than second.
---
 lib/default.nix                               |   4 +-
 lib/lists.nix                                 |  22 ++
 lib/strings.nix                               |  46 ++++
 .../services/web-servers/nginx/default.nix    |  85 +++----
 .../tasks/network-interfaces-scripted.nix     | 210 ++++++++++--------
 5 files changed, 235 insertions(+), 132 deletions(-)

diff --git a/lib/default.nix b/lib/default.nix
index 688c117d52b4..2b4182c2c8f4 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -76,9 +76,9 @@ let
       optional optionals toList range partition zipListsWith zipLists
       reverseList listDfs toposort sort naturalSort compareLists take
       drop sublist last init crossLists unique intersectLists
-      subtractLists mutuallyExclusive groupBy groupBy';
+      subtractLists mutuallyExclusive groupBy groupBy' foreach;
     inherit (strings) concatStrings concatMapStrings concatImapStrings
-      intersperse concatStringsSep concatMapStringsSep
+      intersperse concatStringsSep concatMapStringsSep combined
       concatImapStringsSep makeSearchPath makeSearchPathOutput
       makeLibraryPath makeBinPath optionalString
       hasPrefix hasSuffix stringToCharacters stringAsChars escape
diff --git a/lib/lists.nix b/lib/lists.nix
index be541427c247..1d94c599cb73 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -21,6 +21,28 @@ rec {
   */
   singleton = x: [x];
 
+  /*  Flipped map.
+
+      Type: foreach :: a -> [a]
+
+      Example:
+        foreach [ 1 2 ] (x:
+          toString x
+        )
+        => [ "1" "2" ]
+
+        foreach { a = 1; b = 2; } (n: v:
+          toString v
+        )
+        => { a = "1"; b = "2"; }
+  */
+  foreach = xs: f:
+    if builtins.isList xs
+      then map f xs
+    else if builtins.isAttrs xs
+      then lib.mapAttrs f xs
+    else throw "Wrong arguments supplied to 'foreach'. It supports only lists and attrsets. Make sure argument order is correct";
+
   /* “right fold” a binary function `op` between successive elements of
      `list` with `nul' as the starting value, i.e.,
      `foldr op nul [x_1 x_2 ... x_n] == op x_1 (op x_2 ... (op x_n nul))`.
diff --git a/lib/strings.nix b/lib/strings.nix
index 47c881cfbc7c..55c2184bb629 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -104,6 +104,52 @@ rec {
     # List of input strings
     list: concatStringsSep sep (lib.imap1 f list);
 
+  /*  Sophisticated concatStrings, concatStringsSep, concatMapString and concatMapStringSep.
+      It has 4 forms, depending on supplied arguments:
+      - list of strings: concatenates elements to one string;
+      - string and list of strings: concatenates elements to one string
+            with separator;
+      - function of arity 2: calls that function with remaining args and
+            concatenates result;
+      - string and function of arity 2: calls that function with remaining
+            args and concatenates result with separator;
+
+      First two properties make `combined` a direct replacement
+      for `concatStrings` and `concatStringsSep`
+
+      Rest properties, when supplied with `map` function, make a
+      replacement for `flip concatMapStrings` and `flip (concatMapStringsSep sep)`.
+
+      Other functions of arity 2, which can return list of strings, may be used:
+      - filter
+      - concatMap
+      - mapAttrsToList
+      - ...
+
+      Type: combined :: [String] -> String
+            combined :: String -> [String] -> String
+            combined :: (F(a, String) -> Container a -> [String])
+                          -> Container a -> F(a, String) -> String
+            combined :: String
+                          -> (F(a, String) -> Container a -> [String])
+                          -> Container a -> F(a, String) -> String
+
+      Example:
+  */
+  combined = x:
+    if builtins.isFunction x
+      then arg1: arg2: builtins.concatStringsSep "" (x arg2 arg1)
+    else if builtins.isList x
+      then builtins.concatStringsSep "" x
+    else if builtins.isString x
+      # then this is a separator
+      then y:
+        if builtins.isFunction y
+          then arg1: arg2: builtins.concatStringsSep x (y arg2 arg1)
+          # otherwise this must be a list
+          else builtins.concatStringsSep x y
+    else throw "'combined' called with unexpected arguments";
+
   /* Construct a Unix-style, colon-separated search path consisting of
      the given `subDir` appended to each of the given paths.
 
diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 1c9fbe048f84..343965d1412d 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -4,8 +4,7 @@ with lib;
 
 let
   cfg = config.services.nginx;
-  virtualHosts = mapAttrs (vhostName: vhostConfig:
-    let
+  virtualHosts = foreach cfg.virtualHosts (vhostName: vhostConfig: let
       serverName = if vhostConfig.serverName != null
         then vhostConfig.serverName
         else vhostName;
@@ -22,7 +21,7 @@ let
       sslCertificateKey = "${acmeDirectory}/${vhostConfig.useACMEHost}/key.pem";
       sslTrustedCertificate = "${acmeDirectory}/${vhostConfig.useACMEHost}/full.pem";
     })
-  ) cfg.virtualHosts;
+  );
   enableIPv6 = config.networking.enableIPv6;
 
   recommendedProxyConfig = pkgs.writeText "nginx-recommended-proxy-headers.conf" ''
@@ -35,14 +34,14 @@ let
     proxy_set_header        Accept-Encoding "";
   '';
 
-  upstreamConfig = toString (flip mapAttrsToList cfg.upstreams (name: upstream: ''
+  upstreamConfig = combined mapAttrsToList cfg.upstreams (name: upstream: ''
     upstream ${name} {
-      ${toString (flip mapAttrsToList upstream.servers (name: server: ''
+      ${combined mapAttrsToList upstream.servers (name: server: ''
         server ${name} ${optionalString server.backup "backup"};
-      ''))}
+      '')}
       ${upstream.extraConfig}
     }
-  ''));
+  '');
 
   awkFormat = builtins.toFile "awkFormat-nginx.awk" ''
     awk -f
@@ -75,9 +74,12 @@ let
       include ${cfg.package}/conf/fastcgi.conf;
       include ${cfg.package}/conf/uwsgi_params;
 
-      ${optionalString (cfg.resolver.addresses != []) ''
-        resolver ${toString cfg.resolver.addresses} ${optionalString (cfg.resolver.valid != "") "valid=${cfg.resolver.valid}"};
-      ''}
+      ${optionalString (cfg.resolver.addresses != []) (combined " " (
+          ["resolver"]
+        ++ cfg.resolver.addresses
+        ++ optional (cfg.resolver.valid != "")
+          "valid=${cfg.resolver.valid}"
+      ))}
       ${upstreamConfig}
 
       ${optionalString (cfg.recommendedOptimisation) ''
@@ -174,7 +176,7 @@ let
     ${cfg.appendConfig}
   '';
 
-  vhosts = concatStringsSep "\n" (mapAttrsToList (vhostName: vhost:
+  vhosts = combined "\n" mapAttrsToList virtualHosts (vhostName: vhost:
     let
         onlySSL = vhost.onlySSL || vhost.enableSSL;
         hasSSL = onlySSL || vhost.addSSL || vhost.forceSSL;
@@ -199,7 +201,7 @@ let
           + optionalString ssl "ssl "
           + optionalString (ssl && vhost.http2) "http2 "
           + optionalString vhost.default "default_server "
-          + optionalString (extraParameters != []) (concatStringsSep " " extraParameters)
+          + optionalString (extraParameters != []) (combined " " extraParameters)
           + ";";
 
         redirectListen = filter (x: !x.ssl) defaultListen;
@@ -221,9 +223,9 @@ let
       in ''
         ${optionalString vhost.forceSSL ''
           server {
-            ${concatMapStringsSep "\n" listenString redirectListen}
+            ${combined "\n" map redirectListen listenString}
 
-            server_name ${vhost.serverName} ${concatStringsSep " " vhost.serverAliases};
+            server_name ${vhost.serverName} ${combined " " vhost.serverAliases};
             ${acmeLocation}
             location / {
               return 301 https://$host$request_uri;
@@ -232,8 +234,8 @@ let
         ''}
 
         server {
-          ${concatMapStringsSep "\n" listenString hostListen}
-          server_name ${vhost.serverName} ${concatStringsSep " " vhost.serverAliases};
+          ${combined "\n" map hostListen listenString}
+          server_name ${vhost.serverName} ${combined " " vhost.serverAliases};
           ${acmeLocation}
           ${optionalString (vhost.root != null) "root ${vhost.root};"}
           ${optionalString (vhost.globalRedirect != null) ''
@@ -257,8 +259,10 @@ let
           ${vhost.extraConfig}
         }
       ''
-  ) virtualHosts);
-  mkLocations = locations: concatStringsSep "\n" (map (config: ''
+  );
+  mkLocations = locations: let
+    locations' = sortProperties (mapAttrsToList (k: v: v // { location = k; }) locations);
+  in combined "\n" map locations' (config: ''
     location ${config.location} {
       ${optionalString (config.proxyPass != null && !cfg.proxyResolveWhileRunning)
         "proxy_pass ${config.proxyPass};"
@@ -279,12 +283,12 @@ let
       ${config.extraConfig}
       ${optionalString (config.proxyPass != null && cfg.recommendedProxySettings) "include ${recommendedProxyConfig};"}
     }
-  '') (sortProperties (mapAttrsToList (k: v: v // { location = k; }) locations)));
+  '');
   mkBasicAuth = vhostName: authDef: let
     htpasswdFile = pkgs.writeText "${vhostName}.htpasswd" (
-      concatStringsSep "\n" (mapAttrsToList (user: password: ''
+      combined "\n" mapAttrsToList authDef (user: password: ''
         ${user}:{PLAIN}${password}
-      '') authDef)
+      '')
     );
   in ''
     auth_basic secured;
@@ -292,9 +296,9 @@ let
   '';
 
   mkHtpasswd = vhostName: authDef: pkgs.writeText "${vhostName}.htpasswd" (
-    concatStringsSep "\n" (mapAttrsToList (user: password: ''
+    combined "\n" mapAttrsToList authDef (user: password: ''
       ${user}:{PLAIN}${password}
-    '') authDef)
+    '')
   );
 in
 
@@ -373,7 +377,7 @@ in
       preStart =  mkOption {
         type = types.lines;
         default = ''
-          test -d ${cfg.stateDir}/logs || mkdir -m 750 -p ${cfg.stateDir}/logs  
+          test -d ${cfg.stateDir}/logs || mkdir -m 750 -p ${cfg.stateDir}/logs
           test `stat -c %a ${cfg.stateDir}` = "750" || chmod 750 ${cfg.stateDir}
           test `stat -c %a ${cfg.stateDir}/logs` = "750" || chmod 750 ${cfg.stateDir}/logs
           chown -R ${cfg.user}:${cfg.group} ${cfg.stateDir}
@@ -662,22 +666,23 @@ in
       };
     };
 
-    security.acme.certs = filterAttrs (n: v: v != {}) (
-      let
-        vhostsConfigs = mapAttrsToList (vhostName: vhostConfig: vhostConfig) virtualHosts;
-        acmeEnabledVhosts = filter (vhostConfig: vhostConfig.enableACME && vhostConfig.useACMEHost == null) vhostsConfigs;
-        acmePairs = map (vhostConfig: { name = vhostConfig.serverName; value = {
-            user = cfg.user;
-            group = lib.mkDefault cfg.group;
-            webroot = vhostConfig.acmeRoot;
-            extraDomains = genAttrs vhostConfig.serverAliases (alias: null);
-            postRun = ''
-              systemctl reload nginx
-            '';
-          }; }) acmeEnabledVhosts;
-      in
-        listToAttrs acmePairs
-    );
+    security.acme.certs =
+      listToAttrs (let
+          vhosts = attrValues virtualHosts;
+          vhostFilter = vhost: vhost.enableACME && vhost.useACMEHost == null;
+        in foreach (filter vhostFilter vhosts) (vhostConfig: {
+            name = vhostConfig.serverName;
+            value = {
+              user = cfg.user;
+              group = lib.mkDefault cfg.group;
+              webroot = vhostConfig.acmeRoot;
+              extraDomains = genAttrs vhostConfig.serverAliases (alias: null);
+              postRun = ''
+                systemctl reload nginx
+              '';
+            };
+          })
+        );
 
     users.users = optionalAttrs (cfg.user == "nginx") (singleton
       { name = "nginx";
diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
index 93dfefdce902..c5cadb636235 100644
--- a/nixos/modules/tasks/network-interfaces-scripted.nix
+++ b/nixos/modules/tasks/network-interfaces-scripted.nix
@@ -8,11 +8,15 @@ let
   cfg = config.networking;
   interfaces = attrValues cfg.interfaces;
 
-  slaves = concatMap (i: i.interfaces) (attrValues cfg.bonds)
-    ++ concatMap (i: i.interfaces) (attrValues cfg.bridges)
-    ++ concatMap (i: i.interfaces) (attrValues cfg.vswitches)
-    ++ concatMap (i: [i.interface]) (attrValues cfg.macvlans)
-    ++ concatMap (i: [i.interface]) (attrValues cfg.vlans);
+  slaves = let
+    subConfigs = with cfg; [ bonds bridges vswitches macvlans vlans ];
+  in flatten (
+      foreach subConfigs (configSet:
+        foreach (attrValues configSet) (i:
+          i.interfaces or [i.interface]
+        )
+      )
+  );
 
   # We must escape interfaces due to the systemd interpretation
   subsystemDevice = interface:
@@ -40,18 +44,17 @@ let
   # Should be removed in the release after next
   bondDeprecation = rec {
     deprecated = [ "lacp_rate" "miimon" "mode" "xmit_hash_policy" ];
-    filterDeprecated = bond: (filterAttrs (attrName: attr:
-                         elem attrName deprecated && attr != null) bond);
+    isDeprecated = name: opt: elem name deprecated && opt != null;
+    filter = bond: filterAttrs bondDeprecation.isDeprecated bond;
   };
 
-  bondWarnings =
-    let oneBondWarnings = bondName: bond:
-          mapAttrsToList (bondText bondName) (bondDeprecation.filterDeprecated bond);
-        bondText = bondName: optName: _:
-          "${bondName}.${optName} is deprecated, use ${bondName}.driverOptions";
-    in {
-      warnings = flatten (mapAttrsToList oneBondWarnings cfg.bonds);
-    };
+  bondWarnings.warnings = flatten (
+    foreach (attrNames cfg.bonds) (bondName:
+      foreach (attrNames (bondDeprecation.filter cfg.bonds.${bondName})) (optName:
+        "${bondName}.${optName} is deprecated, use ${bondName}.driverOptions"
+      )
+    )
+  );
 
   normalConfig = {
 
@@ -101,49 +104,72 @@ let
 
             unitConfig.DefaultDependencies = false;
 
-            script =
-              ''
-                # Set the static DNS configuration, if given.
+            script = let
+              resolvContent = combined "\n" (
+                 optional (cfg.nameservers != [] && cfg.domain != null)
+                  "domain ${cfg.domain}"
+              ++ optional (cfg.search != [])
+                  "search ${combined " " cfg.search}"
+              ++ foreach cfg.nameservers (ns:
+                  "nameserver ${ns}"
+                )
+              );
+              ipRoute = { replace, gw, windowSize ? null, six ? ""
+                        , via ? false, dev ? false, proto ? null }:
+                combined " " ([
+                  "ip ${six} route"
+                  "replace ${replace}"
+                ] ++ optional (gw.metric != null)
+                  "metric ${toString gw.metric}"
+                ++ optional via
+                  ''via "${gw.address}"''
+                ++ optional (windowSize != null)
+                  "window ${toString windowSize}"
+                ++ optional (dev && gw.interface != null)
+                  "dev ${gw.interface}"
+                ++ optional (proto != null)
+                  "proto ${proto}"
+                );
+
+            in combined (
+              # Set the static DNS configuration, if given.
+              singleton ''
                 ${pkgs.openresolv}/sbin/resolvconf -m 1 -a static <<EOF
-                ${optionalString (cfg.nameservers != [] && cfg.domain != null) ''
-                  domain ${cfg.domain}
-                ''}
-                ${optionalString (cfg.search != []) ("search " + concatStringsSep " " cfg.search)}
-                ${flip concatMapStrings cfg.nameservers (ns: ''
-                  nameserver ${ns}
-                '')}
+                ${resolvContent}
                 EOF
-
-                # Set the default gateway.
-                ${optionalString (cfg.defaultGateway != null && cfg.defaultGateway.address != "") ''
-                  ${optionalString (cfg.defaultGateway.interface != null) ''
-                    ip route replace ${cfg.defaultGateway.address} dev ${cfg.defaultGateway.interface} ${optionalString (cfg.defaultGateway.metric != null)
-                      "metric ${toString cfg.defaultGateway.metric}"
-                    } proto static
-                  ''}
-                  ip route replace default ${optionalString (cfg.defaultGateway.metric != null)
-                      "metric ${toString cfg.defaultGateway.metric}"
-                    } via "${cfg.defaultGateway.address}" ${
-                    optionalString (cfg.defaultGatewayWindowSize != null)
-                      "window ${toString cfg.defaultGatewayWindowSize}"} ${
-                    optionalString (cfg.defaultGateway.interface != null)
-                      "dev ${cfg.defaultGateway.interface}"} proto static
-                ''}
-                ${optionalString (cfg.defaultGateway6 != null && cfg.defaultGateway6.address != "") ''
-                  ${optionalString (cfg.defaultGateway6.interface != null) ''
-                    ip -6 route replace ${cfg.defaultGateway6.address} dev ${cfg.defaultGateway6.interface} ${optionalString (cfg.defaultGateway6.metric != null)
-                      "metric ${toString cfg.defaultGateway6.metric}"
-                    } proto static
-                  ''}
-                  ip -6 route replace default ${optionalString (cfg.defaultGateway6.metric != null)
-                      "metric ${toString cfg.defaultGateway6.metric}"
-                    } via "${cfg.defaultGateway6.address}" ${
-                    optionalString (cfg.defaultGatewayWindowSize != null)
-                      "window ${toString cfg.defaultGatewayWindowSize}"} ${
-                    optionalString (cfg.defaultGateway6.interface != null)
-                      "dev ${cfg.defaultGateway6.interface}"} proto static
-                ''}
-              '';
+              ''
+              # Set the default gateway.
+            ++ optional (cfg.defaultGateway != null && cfg.defaultGateway.address != "") ''
+                ${ipRoute {
+                  replace = cfg.defaultGateway.address;
+                  gw = cfg.defaultGateway;
+                }}
+                ${ipRoute {
+                  replace = "default";
+                  gw = cfg.defaultGateway;
+                  windowSize = cfg.defaultGatewayWindowSize;
+                  via = true;
+                  dev = true;
+                  proto = "static";
+                }}
+              ''
+            ++ optional (cfg.defaultGateway6 != null && cfg.defaultGateway6.address != "") ''
+                ${ipRoute {
+                  six = "-6";
+                  replace = cfg.defaultGateway6.address;
+                  gw = cfg.defaultGateway6;
+                }}
+                ${ipRoute {
+                  six = "-6";
+                  replace = "default";
+                  gw = cfg.defaultGateway6;
+                  windowSize = cfg.defaultGatewayWindowSize;
+                  via = true;
+                  dev = true;
+                  proto = "static";
+                }}
+              ''
+            );
           };
 
         # For each interface <foo>, create a job ‘network-addresses-<foo>.service"
@@ -181,11 +207,9 @@ let
                 state="/run/nixos/network/addresses/${i.name}"
                 mkdir -p $(dirname "$state")
 
-                ${flip concatMapStrings ips (ip:
-                  let
+                ${combined map ips (ip: let
                     cidr = "${ip.address}/${toString ip.prefixLength}";
-                  in
-                  ''
+                  in ''
                     echo "${cidr}" >> $state
                     echo -n "adding address ${cidr}... "
                     if out=$(ip addr add "${cidr}" dev "${i.name}" 2>&1); then
@@ -200,11 +224,13 @@ let
                 state="/run/nixos/network/routes/${i.name}"
                 mkdir -p $(dirname "$state")
 
-                ${flip concatMapStrings (i.ipv4.routes ++ i.ipv6.routes) (route:
+                ${combined map (i.ipv4.routes ++ i.ipv6.routes) (route:
                   let
                     cidr = "${route.address}/${toString route.prefixLength}";
                     via = optionalString (route.via != null) ''via "${route.via}"'';
-                    options = concatStrings (mapAttrsToList (name: val: "${name} ${val} ") route.options);
+                    options = combined " " mapAttrsToList route.options (name: val:
+                      "${name} ${val}"
+                    );
                   in
                   ''
                      echo "${cidr}" >> $state
@@ -255,16 +281,21 @@ let
             '';
           };
 
-        createBridgeDevice = n: v: nameValuePair "${n}-netdev"
-          (let
-            deps = concatLists (map deviceDependency v.interfaces);
+        createBridgeDevice = n: v: nameValuePair "${n}-netdev" (
+          let
+            deps = concatMap deviceDependency v.interfaces;
           in
           { description = "Bridge Interface ${n}";
             wantedBy = [ "network-setup.service" (subsystemDevice n) ];
             bindsTo = deps ++ optional v.rstp "mstpd.service";
             partOf = [ "network-setup.service" ] ++ optional v.rstp "mstpd.service";
-            after = [ "network-pre.target" ] ++ deps ++ optional v.rstp "mstpd.service"
-              ++ concatMap (i: [ "network-addresses-${i}.service" "network-link-${i}.service" ]) v.interfaces;
+            after = [ "network-pre.target" ]
+              ++ deps
+              ++ optional v.rstp "mstpd.service"
+              ++ flatten (foreach v.interfaces (i: [
+                  "network-addresses-${i}.service"
+                  "network-link-${i}.service"
+              ]));
             before = [ "network-setup.service" ];
             serviceConfig.Type = "oneshot";
             serviceConfig.RemainAfterExit = true;
@@ -278,14 +309,12 @@ let
               ip link add name "${n}" type bridge
 
               # Enslave child interfaces
-              ${flip concatMapStrings v.interfaces (i: ''
+              ${combined map v.interfaces (i: ''
                 ip link set "${i}" master "${n}"
                 ip link set "${i}" up
               '')}
               # Save list of enslaved interfaces
-              echo "${flip concatMapStrings v.interfaces (i: ''
-                ${i}
-              '')}" > /run/${n}.interfaces
+              echo "${combined "\n" v.interfaces}" > /run/${n}.interfaces
 
               ${optionalString config.virtualisation.libvirtd.enable ''
                   # Enslave dynamically added interfaces which may be lost on nixos-rebuild
@@ -317,14 +346,12 @@ let
               done
 
               # Enslave child interfaces (new list of interfaces)
-              ${flip concatMapStrings v.interfaces (i: ''
+              ${combined map v.interfaces (i: ''
                 ip link set "${i}" master "${n}"
                 ip link set "${i}" up
               '')}
               # Save list of enslaved interfaces
-              echo "${flip concatMapStrings v.interfaces (i: ''
-                ${i}
-              '')}" > /run/${n}.interfaces
+              echo "${combined "\n" v.interfaces}" > /run/${n}.interfaces
 
               # (Un-)set stp on the bridge
               echo ${if v.rstp then "2" else "0"} > /sys/class/net/${n}/bridge/stp_state
@@ -334,7 +361,7 @@ let
 
         createVswitchDevice = n: v: nameValuePair "${n}-netdev"
           (let
-            deps = concatLists (map deviceDependency v.interfaces);
+            deps = concatMap deviceDependency v.interfaces;
             ofRules = pkgs.writeText "vswitch-${n}-openFlowRules" v.openFlowRules;
           in
           { description = "Open vSwitch Interface ${n}";
@@ -351,9 +378,9 @@ let
               ovs-vsctl --if-exists del-br ${n}
 
               echo "Adding Open vSwitch ${n}..."
-              ovs-vsctl -- add-br ${n} ${concatMapStrings (i: " -- add-port ${n} ${i}") v.interfaces} \
-                ${concatMapStrings (x: " -- set-controller ${n} " + x)  v.controllers} \
-                ${concatMapStrings (x: " -- " + x) (splitString "\n" v.extraOvsctlCmds)}
+              ovs-vsctl -- add-br ${n} ${combined map v.interfaces (i: " -- add-port ${n} ${i}")} \
+                ${combined map v.controllers (x: " -- set-controller ${n} ${x}")} \
+                ${combined map (splitString "\n" v.extraOvsctlCmds) (x: " -- ${x}")}
 
               echo "Adding OpenFlow rules for Open vSwitch ${n}..."
               ovs-ofctl add-flows ${n} ${ofRules}
@@ -367,13 +394,14 @@ let
 
         createBondDevice = n: v: nameValuePair "${n}-netdev"
           (let
-            deps = concatLists (map deviceDependency v.interfaces);
+            deps = concatMap deviceDependency v.interfaces;
           in
           { description = "Bond Interface ${n}";
             wantedBy = [ "network-setup.service" (subsystemDevice n) ];
             bindsTo = deps;
             partOf = [ "network-setup.service" ];
-            after = [ "network-pre.target" ] ++ deps
+            after = [ "network-pre.target" ]
+              ++ deps
               ++ concatMap (i: [ "network-addresses-${i}.service" "network-link-${i}.service" ]) v.interfaces;
             before = [ "network-setup.service" ];
             serviceConfig.Type = "oneshot";
@@ -385,11 +413,12 @@ let
 
               echo "Creating new bond ${n}..."
               ip link add name "${n}" type bond \
-              ${let opts = (mapAttrs (const toString)
-                             (bondDeprecation.filterDeprecated v))
-                           // v.driverOptions;
-                 in concatStringsSep "\n"
-                      (mapAttrsToList (set: val: "  ${set} ${val} \\") opts)}
+              ${let
+                  bondOpts = bondDeprecation.filter v // v.driverOptions;
+                in combined " " mapAttrsToList bondOpts (name: val:
+                      "${name} ${toString val}"
+                   )
+              }
 
               # !!! There must be a better way to wait for the interface
               while [ ! -d "/sys/class/net/${n}" ]; do sleep 0.1; done;
@@ -474,9 +503,9 @@ let
               # Remove Dead Interfaces
               ip link show "${n}" >/dev/null 2>&1 && ip link delete "${n}"
               ip link add link "${v.interface}" name "${n}" type vlan id "${toString v.id}"
-              
-              # We try to bring up the logical VLAN interface. If the master 
-              # interface the logical interface is dependent upon is not up yet we will 
+
+              # We try to bring up the logical VLAN interface. If the master
+              # interface the logical interface is dependent upon is not up yet we will
               # fail to immediately bring up the logical interface. The resulting logical
               # interface will brought up later when the master interface is up.
               ip link set "${n}" up || true
@@ -488,7 +517,8 @@ let
 
       in listToAttrs (
            map configureAddrs interfaces ++
-           map createTunDevice (filter (i: i.virtual) interfaces))
+           map createTunDevice (filter (i: i.virtual) interfaces)
+         )
          // mapAttrs' createBridgeDevice cfg.bridges
          // mapAttrs' createVswitchDevice cfg.vswitches
          // mapAttrs' createBondDevice cfg.bonds
