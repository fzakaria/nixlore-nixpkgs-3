From: "Shaun Ren" <shaun.ren@linux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wireguard: add support for default routing
Date: Sat, 04 Nov 2017 15:18:56 +0000
Message-ID: <31250.patch.822521334809@nixpkgs.nixlore.dev>
In-Reply-To: <31250@nixpkgs.nixlore.dev>
References: <31250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31250/commits/822521334809acc196191ac782560f2b7f6b207e
X-GitHub-Login: shaunren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/wireguard.nix |  5 +-
 pkgs/os-specific/linux/wireguard/default.nix  |  6 ++-
 .../os-specific/linux/wireguard/wg-default.sh | 48 +++++++++++++++++++
 3 files changed, 56 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/os-specific/linux/wireguard/wg-default.sh

diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
index eb08e7f90c0d..3bbbf88e8f6f 100644
--- a/nixos/modules/services/networking/wireguard.nix
+++ b/nixos/modules/services/networking/wireguard.nix
@@ -227,13 +227,16 @@ let
 
             (optionals (values.allowedIPsAsRoutes != false) (map (peer:
             (map (allowedIP:
-            "${ipCommand} route replace ${allowedIP} dev ${name} table ${values.table}"
+            if (allowedIP == "0.0.0.0/0") || (builtins.match "[0:]+/0" allowedIP != null)
+            then "${pkgs.wireguard}/bin/wg-default add ${name} ${allowedIP}"
+            else "${ipCommand} route replace ${allowedIP} dev ${name} table ${values.table}"
             ) peer.allowedIPs)
             ) values.peers))
 
             values.postSetup
           ]);
           ExecStop = flatten([
+            "${pkgs.wireguard}/bin/wg-default rm ${name}"
             "${ipCommand} link del dev ${name}"
             values.postShutdown
           ]);
diff --git a/pkgs/os-specific/linux/wireguard/default.nix b/pkgs/os-specific/linux/wireguard/default.nix
index cc1890438f96..ddd12fe2e730 100644
--- a/pkgs/os-specific/linux/wireguard/default.nix
+++ b/pkgs/os-specific/linux/wireguard/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, libmnl, kernel ? null }:
+{ stdenv, fetchurl, libmnl, iproute, kernel ? null }:
 
 # module requires Linux >= 3.10 https://www.wireguard.io/install/#kernel-requirements
 assert kernel != null -> stdenv.lib.versionAtLeast kernel.version "3.10";
@@ -41,7 +41,7 @@ let
   };
 
   tools = stdenv.mkDerivation {
-    inherit src meta name;
+    inherit src meta name iproute;
 
     preConfigure = "cd src";
 
@@ -63,6 +63,8 @@ let
     postInstall = ''
       substituteInPlace $out/lib/systemd/system/wg-quick@.service \
         --replace /usr/bin $out/bin
+      substituteAll ${./wg-default.sh} "$out"/bin/wg-default
+      chmod a+x "$out"/bin/wg-default
     '';
   };
 
diff --git a/pkgs/os-specific/linux/wireguard/wg-default.sh b/pkgs/os-specific/linux/wireguard/wg-default.sh
new file mode 100644
index 000000000000..66e13bff804c
--- /dev/null
+++ b/pkgs/os-specific/linux/wireguard/wg-default.sh
@@ -0,0 +1,48 @@
+#! /usr/bin/env bash
+set -x
+WG="@out@/bin/wg"
+IP="@iproute@/bin/ip"
+
+if [[ $# -lt 2 ]] || [[ "$1" != "add" && "$1" != "rm" ]] || [[ "$1" == "add" && $# -ne 3 ]] || [[ "$1" == "rm" && $# -ne 2 ]]; then
+  echo "Usage: $0 [add|rm] interface [ipaddrToAdd]"
+  exit 1
+fi
+
+INTERFACE="$2"
+
+fwmark="$($WG show $INTERFACE fwmark)"
+DEFAULT_TABLE=0
+[[ $fwmark != off ]] && DEFAULT_TABLE=$(( fwmark ))
+
+if [[ "$1" == add ]]; then
+  # Add default route
+  if [[ $DEFAULT_TABLE -eq 0 ]]; then
+    DEFAULT_TABLE=51820
+    while [[ -n $($IP -4 route show table $DEFAULT_TABLE) || -n $($IP -6 route show table $DEFAULT_TABLE) ]]; do
+      ((DEFAULT_TABLE++))
+    done
+  fi
+  ipaddr="$3"
+  proto=-4
+  [[ "$ipaddr" == *:* ]] && proto=-6
+  $WG set "$INTERFACE" fwmark $DEFAULT_TABLE
+  $IP $proto route add "$ipaddr" dev "$INTERFACE" table $DEFAULT_TABLE
+  $IP $proto rule add not fwmark $DEFAULT_TABLE table $DEFAULT_TABLE
+  $IP $proto rule add table main suppress_prefixlength 0
+else
+  # Remove default routes
+  if [[ $DEFAULT_TABLE -ne 0 ]]; then
+    while [[ $($IP -4 rule show) == *"lookup $DEFAULT_TABLE"* ]]; do
+      $IP -4 rule delete table $DEFAULT_TABLE
+    done
+    while [[ $($IP -4 rule show) == *"from all lookup main suppress_prefixlength 0"* ]]; do
+      $IP -4 rule delete table main suppress_prefixlength 0
+    done
+    while [[ $($IP -6 rule show) == *"lookup $DEFAULT_TABLE"* ]]; do
+      $IP -6 rule delete table $DEFAULT_TABLE
+    done
+    while [[ $($IP -6 rule show) == *"from all lookup main suppress_prefixlength 0"* ]]; do
+      $IP -6 rule delete table main suppress_prefixlength 0
+    done
+  fi
+fi
