From: "Aristid Breitkreuz" <aristidb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] wireguard: reorganise according to review comments
Date: Sun, 16 Jul 2017 20:23:26 +0000
Message-ID: <27433.patch.8f21825facd5@nixpkgs.nixlore.dev>
In-Reply-To: <27433@nixpkgs.nixlore.dev>
References: <27433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27433/commits/8f21825facd5fe2666846153754a24e83cf2e5e2
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/wireguard.nix | 83 +++++++++----------
 1 file changed, 38 insertions(+), 45 deletions(-)

diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
index ec42c6bb3d37..edca5eb7fcab 100644
--- a/nixos/modules/services/networking/wireguard.nix
+++ b/nixos/modules/services/networking/wireguard.nix
@@ -164,66 +164,59 @@ let
 
   };
 
-  generateConf = name: values: ''
-    [Interface]
-    PrivateKey = ${if values.privateKeyFile != null then "$(cat ${values.privateKeyFile})" else values.privateKey}
-    ${optionalString (values.listenPort != null)   "ListenPort = ${toString values.listenPort}"}
-
-    ${concatStringsSep "\n\n" (map (peer:
-    assert (peer.presharedKeyFile != null) != (peer.presharedKey != null);
-    ''
-    [Peer]
-    PublicKey = ${peer.publicKey}
-    ${optionalString (peer.presharedKeyFile != null) "PresharedKey = $(cat ${peer.presharedKeyFile})"}
-    ${optionalString (peer.presharedKey != null) "PresharedKey = ${peer.presharedKey}"}
-    ${optionalString (peer.allowedIPs != []) "AllowedIPs = ${concatStringsSep ", " peer.allowedIPs}"}
-    ${optionalString (peer.endpoint != null) "Endpoint = ${peer.endpoint}"}
-    ${optionalString (peer.persistentKeepalive != null) "PersistentKeepalive = ${toString peer.persistentKeepalive}"}
-    '') values.peers)}
-  '';
-
   ipCommand = "${pkgs.iproute}/bin/ip";
   wgCommand = "${pkgs.wireguard}/bin/wg";
 
   generateUnit = name: values:
     # exactly one way to specify the private key must be set
     assert (values.privateKey != null) != (values.privateKeyFile != null);
+    let privKey = if values.privateKeyFile != null then values.privateKeyFile else "<(echo ${values.privateKey})";
+    in
     nameValuePair "wireguard-${name}"
       {
         description = "WireGuard Tunnel - ${name}";
         after = [ "network.target" ];
         wantedBy = [ "multi-user.target" ];
-        script = builtins.concatStringsSep "\n" (lib.flatten([
-          values.preSetup
-
-          ''
-          ${ipCommand} link del dev "${name}" || true
-          ${ipCommand} link add dev ${name} type wireguard
-          ${wgCommand} setconf ${name} /dev/stdin <<EOF
-          ${generateConf name values}
-          EOF
-          ''
-
-          (map (ip:
-          ''${ipCommand} address add ${ip} dev ${name}''
-          ) values.ips)
-
-          "${ipCommand} link set up dev ${name}"
-
-          (flatten (map (peer: (map (ip:
-          "${ipCommand} route add ${ip} dev ${name}"
-          ) peer.allowedIPs)) values.peers))
-
-          values.postSetup
-        ]));
-        preStop = builtins.concatStringsSep "\n" (lib.flatten([
-          ''${ipCommand} link del dev "${name}"''
-          values.postShutdown
-        ]));
 
         serviceConfig = {
           Type = "oneshot";
           RemainAfterExit = true;
+          ExecStart = flatten([
+            values.preSetup
+
+            ''-${ipCommand} link del dev "${name}"''
+            ''${ipCommand} link add dev ${name} type wireguard''
+
+            (map (ip:
+            ''${ipCommand} address add ${ip} dev ${name}''
+            ) values.ips)
+
+            ("${wgCommand} set ${name} private-key ${privKey}" +
+            optionalString (values.listenPort != null) " listen-port ${values.listenPort}")
+
+            (flatten (map (peer:
+            assert (peer.presharedKeyFile == null) || (peer.presharedKey == null); # at most one of the two must be set
+            let psk = if peer.presharedKey != null then "<(echo ${peer.presharedKey})" else peer.presharedKeyFile;
+            in
+            "${wgCommand} set ${name} peer ${peer.publicKey}" +
+            optionalString (psk != null) " preshared-key ${psk}" +
+            optionalString (peer.endpoint != null) " endpoint ${peer.endpoint}" +
+            optionalString (peer.persistentKeepalive != null) " persistent-keepalive ${toString peer.persistentKeepalive}" +
+            optionalString (peer.allowedIPs != []) " allowed-ips ${concatStringsSep "," peer.allowedIPs}"
+            ) values.peers))
+
+            "${ipCommand} link set up dev ${name}"
+
+            (flatten (map (peer: (map (ip:
+            "${ipCommand} route add ${ip} dev ${name}"
+            ) peer.allowedIPs)) values.peers))
+
+            values.postSetup
+          ]);
+          ExecStop = flatten([
+            ''${ipCommand} link del dev "${name}"''
+            values.postShutdown
+          ]);
         };
       };
 
