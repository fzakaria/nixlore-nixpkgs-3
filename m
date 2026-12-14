From: "timhae" <timhae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aria2: fix aria2 module listen-port and firewall settings
Date: Mon, 14 Dec 2026 14:30:18 +0000
Message-ID: <600585.c7702425444@nixpkgs.nixlore.dev>
In-Reply-To: <600585@nixpkgs.nixlore.dev>
References: <600585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600585#issuecomment-7702425444
X-GitHub-Login: timhae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for fixing it, why did you close the pr again? do you want to re-open? Please also add release notes regarding the breaking change. And I would also include some backwards compatibility measures like so:
```diff
diff --git a/nixos/modules/services/networking/aria2.nix b/nixos/modules/services/networking/aria2.nix
--- a/nixos/modules/services/networking/aria2.nix
+++ b/nixos/modules/services/networking/aria2.nix
@@ -18,6 +18,55 @@
       map (x: if x.from == x.to then toString x.from else toString x.from + "-" + toString x.to) ranges
     );
 
+  portRangesType = lib.types.listOf (lib.types.attrsOf lib.types.port);
+
+  parsePort =
+    s:
+    if builtins.match "[0-9]+" s == null then
+      throw "services.aria2.settings.dht-listen-port: invalid port '${s}'"
+    else
+      lib.toIntBase10 s;
+
+  parsePortRange =
+    s:
+    let
+      parts = lib.splitString "-" s;
+    in
+    if builtins.length parts == 1 then
+      let
+        p = parsePort (builtins.elemAt parts 0);
+      in
+      {
+        from = p;
+        to = p;
+      }
+    else if builtins.length parts == 2 then
+      let
+        from = parsePort (builtins.elemAt parts 0);
+        to = parsePort (builtins.elemAt parts 1);
+      in
+      if from > to then
+        throw "services.aria2.settings.dht-listen-port: invalid range '${s}'"
+      else
+        {
+          inherit from to;
+        }
+    else
+      throw "services.aria2.settings.dht-listen-port: invalid range '${s}'";
+
+  parsePortRanges = value: map parsePortRange (lib.splitString "," value);
+
+  # Old freeform values were int or singleLineStr such as
+  # "6881", "6881-6999" or "6881,6885".
+  dhtListenPortType = lib.types.coercedTo lib.types.singleLineStr parsePortRanges (
+    lib.types.coercedTo lib.types.port (p: [
+      {
+        from = p;
+        to = p;
+      }
+    ]) portRangesType
+  );
+
   customToKeyValue = lib.generators.toKeyValue {
     mkKeyValue = lib.generators.mkKeyValueDefault {
       mkValueString =
@@ -70,8 +119,8 @@
         type = lib.types.bool;
         default = false;
         description = ''
-          Open listen and RPC ports found in `settings.listen-port` and
-          `settings.rpc-listen-port` options in the firewall.
+          Open TCP, UDP and RPC ports configured by `settings.listen-port`,
+          `settings.dht-listen-port`, and `settings.rpc-listen-port`.
         '';
       };
       rpcSecretFile = lib.mkOption {
@@ -156,7 +205,22 @@
                   to = 6999;
                 }
               ];
-              description = "Set UDP listening port range used by DHT(IPv4, IPv6) and UDP tracker.";
+              description = "Set TCP port number for BitTorrent downloads.";
+            };
+            dht-listen-port = lib.mkOption {
+              type = dhtListenPortType;
+              default = [
+                {
+                  from = 6881;
+                  to = 6999;
+                }
+              ];
+              description = ''
+                Set UDP listening port range used by DHT(IPv4, IPv6) and UDP tracker.
+                Accepts a list of port ranges; for backwards compatibility, a single
+                port or an aria2-style port range string such as `"6881-6999"` is also
+                accepted.
+              '';
             };
             rpc-listen-port = lib.mkOption {
               type = lib.types.port;
@@ -183,7 +247,8 @@
 
     # Need to open ports for proper functioning
     networking.firewall = lib.mkIf cfg.openPorts {
-      allowedUDPPortRanges = config.services.aria2.settings.listen-port;
+      allowedTCPPortRanges = config.services.aria2.settings.listen-port;
+      allowedUDPPortRanges = config.services.aria2.settings.dht-listen-port;
       allowedTCPPorts = [ config.services.aria2.settings.rpc-listen-port ];
     };
 ```
