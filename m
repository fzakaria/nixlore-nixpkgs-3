From: "David Terry" <me@xwvvvvwx.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/containers: allow spawning containers in an existing netns
Date: Fri, 18 Oct 2019 10:46:12 +0000
Message-ID: <71328.patch.b6d0a66bb15f@nixpkgs.nixlore.dev>
In-Reply-To: <71328@nixpkgs.nixlore.dev>
References: <71328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71328/commits/b6d0a66bb15ffced619c832148d6c43b22642535
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow nixos containers to be launched in a pre-existing named network
namespace
---
 nixos/modules/virtualisation/containers.nix | 27 +++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
index 09678ce9ea71..df0cdcd9c71c 100644
--- a/nixos/modules/virtualisation/containers.nix
+++ b/nixos/modules/virtualisation/containers.nix
@@ -89,6 +89,10 @@ let
         extraFlags+=" --private-network"
       fi
 
+      if [ -n "$NETWORK_NAMESPACE" ]; then
+        extraFlags+=" --network-namespace-path=/run/netns/$NETWORK_NAMESPACE"
+      fi
+
       if [ -n "$HOST_ADDRESS" ]  || [ -n "$LOCAL_ADDRESS" ] ||
          [ -n "$HOST_ADDRESS6" ] || [ -n "$LOCAL_ADDRESS6" ]; then
         extraFlags+=" --network-veth"
@@ -490,6 +494,12 @@ in
                                 This might be fixed in the future. See https://github.com/NixOS/nixpkgs/issues/38509
                               '';
                             }
+                            {
+                              assertion =  (config.privateNetwork || length config.interfaces != 0) -> config.networkNamespace == null;
+                              message = ''
+                                `networkNamespace` cannot be set if `privateNetwork` is enabled, or if `interfaces` is not empty
+                              '';
+                            }
                           ];
                         };
                       };
@@ -564,6 +574,20 @@ in
               '';
             };
 
+            networkNamespace = mkOption {
+              type = types.nullOr types.str;
+              default = null;
+              example = "physical";
+              description = ''
+                The name of the network namespace that the container will be
+                run in. The namespace must have already been created (e.g. with
+                <option>networking.namespaces</option> or <literal>ip netns
+                add</literal>. Note that this option is incompatible with
+                <option>containers.&lt;name&gt;.privateNetwork</option> and
+                <option>containers.&lt;name&gt;.interfaces</option>.
+              '';
+            };
+
             interfaces = mkOption {
               type = types.listOf types.str;
               default = [];
@@ -799,6 +823,9 @@ in
                 LOCAL_ADDRESS6=${cfg.localAddress6}
               ''}
             ''}
+            ${optionalString (cfg.networkNamespace != null) ''
+              NETWORK_NAMESPACE="${cfg.networkNamespace}"
+            ''}
             INTERFACES="${toString cfg.interfaces}"
             MACVLANS="${toString cfg.macvlans}"
             ${optionalString cfg.autoStart ''
