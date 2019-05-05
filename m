From: "Yorick van Pelt" <yorick@yorickvanpelt.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wireguard: add 'namespace' option to set interface netns
Date: Sun, 05 May 2019 11:47:54 +0000
Message-ID: <60983.patch.0d0a7c4fb289@nixpkgs.nixlore.dev>
In-Reply-To: <60983@nixpkgs.nixlore.dev>
References: <60983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60983/commits/0d0a7c4fb2895e0cef4b262816fdeea1192df868
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/wireguard.nix | 32 +++++++++++++++----
 1 file changed, 26 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
index dd3cb1af2716..444bb1c88ceb 100644
--- a/nixos/modules/services/networking/wireguard.nix
+++ b/nixos/modules/services/networking/wireguard.nix
@@ -112,6 +112,19 @@ let
           Determines whether to add allowed IPs as routes or not.
         '';
       };
+
+      namespace = mkOption {
+        default = null;
+        type = with types; nullOr str;
+        example = "container";
+        description = ''
+          Advanced: move the created wireguard interface into a network namespace,
+          as described in the first part of https://www.wireguard.com/netns/ .
+          This allows you to use <command>ip netns exec $namespace COMMAND</command> to execute
+          COMMAND in a network namespace with only this interface available, routing
+          all traffic over the wireguard tunnel.
+        '';
+      };
     };
 
   };
@@ -234,6 +247,8 @@ let
     # exactly one way to specify the private key must be set
     #assert (values.privateKey != null) != (values.privateKeyFile != null);
     let privKey = if values.privateKeyFile != null then values.privateKeyFile else pkgs.writeText "wg-key" values.privateKey;
+        ipns = if !(isNull values.namespace) then ''ip -n "${values.namespace}"'' else "ip";
+        wgns = if !(isNull values.namespace) then ''ip netns exec "${values.namespace}" wg'' else "wg";
     in
     nameValuePair "wireguard-${name}"
       {
@@ -255,30 +270,34 @@ let
           ${values.preSetup}
 
           ip link add dev ${name} type wireguard
+          ${lib.optionalString (!isNull values.namespace) ''
+            ip netns add "${values.namespace}"
+            ip link set ${name} netns "${values.namespace}"
+          ''}
 
           ${concatMapStringsSep "\n" (ip:
-            "ip address add ${ip} dev ${name}"
+            "${ipns} address add ${ip} dev ${name}"
           ) values.ips}
 
-          wg set ${name} private-key ${privKey} ${
+          ${wgns} set ${name} private-key ${privKey} ${
             optionalString (values.listenPort != null) " listen-port ${toString values.listenPort}"}
 
           ${concatMapStringsSep "\n" (peer:
             assert (peer.presharedKeyFile == null) || (peer.presharedKey == null); # at most one of the two must be set
             let psk = if peer.presharedKey != null then pkgs.writeText "wg-psk" peer.presharedKey else peer.presharedKeyFile;
             in
-              "wg set ${name} peer ${peer.publicKey}" +
+              "${wgns} set ${name} peer ${peer.publicKey}" +
               optionalString (psk != null) " preshared-key ${psk}" +
               optionalString (peer.endpoint != null) " endpoint ${peer.endpoint}" +
               optionalString (peer.persistentKeepalive != null) " persistent-keepalive ${toString peer.persistentKeepalive}" +
               optionalString (peer.allowedIPs != []) " allowed-ips ${concatStringsSep "," peer.allowedIPs}"
             ) values.peers}
 
-          ip link set up dev ${name}
+          ${ipns} link set up dev ${name}
 
           ${optionalString (values.allowedIPsAsRoutes != false) (concatStringsSep "\n" (concatMap (peer:
               (map (allowedIP:
-                "ip route replace ${allowedIP} dev ${name} table ${values.table}"
+                "${ipns} route replace ${allowedIP} dev ${name} table ${values.table}"
               ) peer.allowedIPs)
             ) values.peers))}
 
@@ -286,7 +305,8 @@ let
         '';
 
         postStop = ''
-          ip link del dev ${name}
+          ${ipns} link del dev ${name}
+          ${lib.optionalString (!isNull values.namespace) ''ip netns del "${values.namespace}"''}
           ${values.postShutdown}
         '';
       };
