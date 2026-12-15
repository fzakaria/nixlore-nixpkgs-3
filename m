From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xen: drop bridge-utils dependency
Date: Tue, 15 Dec 2026 00:39:43 +0000
Message-ID: <602587.patch.91345c83df6a@nixpkgs.nixlore.dev>
In-Reply-To: <602587@nixpkgs.nixlore.dev>
References: <602587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602587/commits/91345c83df6a54ff91932931cab8ac9c8211fc6f
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215003943.FvW8J8bPDjafTZCyIZ4BOddnsw9bEJTDyPfa4msamT0@z>

Use the existing iproute2 branches in the Linux hotplug scripts.

Assisted-by: Codex, GPT-6.3-Astra medium
---
 ...02-scripts-external-executable-calls.patch | 100 ++++++++----------
 pkgs/by-name/xe/xen/package.nix               |   2 -
 2 files changed, 42 insertions(+), 60 deletions(-)

diff --git a/pkgs/by-name/xe/xen/0002-scripts-external-executable-calls.patch b/pkgs/by-name/xe/xen/0002-scripts-external-executable-calls.patch
index a93f34e297d4..b9482e5a5fbd 100644
--- a/pkgs/by-name/xe/xen/0002-scripts-external-executable-calls.patch
+++ b/pkgs/by-name/xe/xen/0002-scripts-external-executable-calls.patch
@@ -409,7 +409,7 @@ index 95970a61f6..a03a36f8b6 100755
              if [ -n "$f" ] && [ "$file" = "$f" ] ; then
                  if [ "$mode" = 'w' ] ; then
 diff --git a/tools/hotplug/Linux/colo-proxy-setup b/tools/hotplug/Linux/colo-proxy-setup
-index d709146c47..e0f44364cc 100755
+index d709146c47..eae66287ec 100755
 --- a/tools/hotplug/Linux/colo-proxy-setup
 +++ b/tools/hotplug/Linux/colo-proxy-setup
 @@ -1,6 +1,6 @@
@@ -420,7 +420,7 @@ index d709146c47..e0f44364cc 100755
  . "$dir/xen-hotplug-common.sh"
  . "$dir/hotplugpath.sh"
  
-@@ -37,84 +37,84 @@
+@@ -37,84 +37,70 @@ fi
  
  function setup_primary()
  {
@@ -485,27 +485,23 @@ index d709146c47..e0f44364cc 100755
 -        do_without_error brctl addbr $forwardbr
 -        do_without_error brctl addif $forwardbr $vifname
 -        do_without_error brctl addif $forwardbr $forwarddev
-+    if @which@ @brctl@ >&/dev/null; then
-+        do_without_error @brctl@ delif $bridge $vifname
-+        do_without_error @brctl@ addbr $forwardbr
-+        do_without_error @brctl@ addif $forwardbr $vifname
-+        do_without_error @brctl@ addif $forwardbr $forwarddev
-     else
+-    else
 -        do_without_error ip link set $vifname nomaster
 -        do_without_error ip link add name $forwardbr type bridge
 -        do_without_error ip link set $vifname master $forwardbr
 -        do_without_error ip link set $forwarddev master $forwardbr
-+        do_without_error @ip@ link set $vifname nomaster
-+        do_without_error @ip@ link add name $forwardbr type bridge
-+        do_without_error @ip@ link set $vifname master $forwardbr
-+        do_without_error @ip@ link set $forwarddev master $forwardbr
-     fi
+-    fi
 -    do_without_error ip link set dev $forwardbr up
 -    do_without_error modprobe xt_SECCOLO
+-
+-    iptables -t mangle -I PREROUTING -m physdev --physdev-in \
++    do_without_error @ip@ link set $vifname nomaster
++    do_without_error @ip@ link add name $forwardbr type bridge
++    do_without_error @ip@ link set $vifname master $forwardbr
++    do_without_error @ip@ link set $forwarddev master $forwardbr
 +    do_without_error @ip@ link set dev $forwardbr up
 +    do_without_error @modprobe@ xt_SECCOLO
- 
--    iptables -t mangle -I PREROUTING -m physdev --physdev-in \
++
 +    @iptables@ -t mangle -I PREROUTING -m physdev --physdev-in \
          $vifname -j SECCOLO --index $index
 -    ip6tables -t mangle -I PREROUTING -m physdev --physdev-in \
@@ -520,23 +516,19 @@ index d709146c47..e0f44364cc 100755
 -        do_without_error brctl delif $forwardbr $vifname
 -        do_without_error brctl delbr $forwardbr
 -        do_without_error brctl addif $bridge $vifname
-+    if @which@ @brctl@ >&/dev/null; then
-+        do_without_error @brctl@ delif $forwardbr $forwarddev
-+        do_without_error @brctl@ delif $forwardbr $vifname
-+        do_without_error @brctl@ delbr $forwardbr
-+        do_without_error @brctl@ addif $bridge $vifname
-     else
+-    else
 -        do_without_error ip link set $forwarddev nomaster
 -        do_without_error ip link set $vifname nomaster
 -        do_without_error ip link delete $forwardbr type bridge
 -        do_without_error ip link set $vifname master $bridge
-+        do_without_error @ip@ link set $forwarddev nomaster
-+        do_without_error @ip@ link set $vifname nomaster
-+        do_without_error @ip@ link delete $forwardbr type bridge
-+        do_without_error @ip@ link set $vifname master $bridge
-     fi
- 
+-    fi
+-
 -    do_without_error iptables -t mangle -D PREROUTING -m physdev --physdev-in \
++    do_without_error @ip@ link set $forwarddev nomaster
++    do_without_error @ip@ link set $vifname nomaster
++    do_without_error @ip@ link delete $forwardbr type bridge
++    do_without_error @ip@ link set $vifname master $bridge
++
 +    do_without_error @iptables@ -t mangle -D PREROUTING -m physdev --physdev-in \
          $vifname -j SECCOLO --index $index
 -    do_without_error ip6tables -t mangle -D PREROUTING -m physdev --physdev-in \
@@ -980,10 +972,10 @@ index 261077dc92..7daf7369b8 100644
  
  [Install]
 diff --git a/tools/hotplug/Linux/vif-bridge b/tools/hotplug/Linux/vif-bridge
-index 6164c7a52f..e219ae1b47 100644
+index 6164c7a52f..562c45e93b 100644
 --- a/tools/hotplug/Linux/vif-bridge
 +++ b/tools/hotplug/Linux/vif-bridge
-@@ -25,17 +25,17 @@
+@@ -25,18 +25,14 @@
  # rules for its ip addresses (if any).
  #============================================================================
  
@@ -997,15 +989,14 @@ index 6164c7a52f..e219ae1b47 100644
  if [ -z "$bridge" ]; then
 -    if which brctl >&/dev/null; then
 -        bridge=$(brctl show | awk 'NR==2{print$1}')
-+    if @which@ @brctl@ >&/dev/null; then
-+        bridge=$(@brctl@ show | @awk@ 'NR==2{print$1}')
-     else
+-    else
 -        bridge=$(bridge link | cut -d" " -f7)
-+        bridge=$(@bridge@ link | @cut@ -d" " -f7)
-     fi
+-    fi
++  bridge=$(@bridge@ link | @cut@ -d" " -f7)
    if [ -z "$bridge" ]
    then
-@@ -70,7 +70,7 @@
+      fatal "Could not find bridge, and none was specified"
+@@ -70,7 +66,7 @@ else
  fi
  
  RET=0
@@ -1481,7 +1472,7 @@ index 8c2cb9e25a..e9c64efcb0 100644
  fatal() {
    _xenstore_write "$XENBUS_PATH/hotplug-error" "$*" \
 diff --git a/tools/hotplug/Linux/xen-network-common.sh b/tools/hotplug/Linux/xen-network-common.sh
-index 0150a4840e..c5a2bbe749 100644
+index 0150a4840e..eafdc52f65 100644
 --- a/tools/hotplug/Linux/xen-network-common.sh
 +++ b/tools/hotplug/Linux/xen-network-common.sh
 @@ -26,7 +26,7 @@
@@ -1493,7 +1484,7 @@ index 0150a4840e..c5a2bbe749 100644
  then
    preiftransfer()
    {
-@@ -83,16 +83,16 @@
+@@ -83,16 +83,16 @@ setup_bridge_port() {
      local dev="$1"
  
      # take interface down ...
@@ -1513,7 +1504,7 @@ index 0150a4840e..c5a2bbe749 100644
  }
  
  # Usage: create_bridge bridge
-@@ -101,12 +101,12 @@
+@@ -101,12 +101,6 @@ create_bridge () {
  
      # Don't create the bridge if it already exists.
      if [ ! -e "/sys/class/net/${bridge}/bridge" ]; then
@@ -1521,28 +1512,22 @@ index 0150a4840e..c5a2bbe749 100644
 -            brctl addbr ${bridge}
 -            brctl stp ${bridge} off
 -            brctl setfd ${bridge} 0
-+        if @which@ @brctl@ >&/dev/null; then
-+            @brctl@ addbr ${bridge}
-+            @brctl@ stp ${bridge} off
-+            @brctl@ setfd ${bridge} 0
-         else
+-        else
 -            ip link add name ${bridge} type bridge stp_state 0 forward_delay 0
-+            @ip@ link add name ${bridge} type bridge stp_state 0 forward_delay 0
-         fi
+-        fi
++        @ip@ link add name ${bridge} type bridge stp_state 0 forward_delay 0
      fi
  }
-@@ -119,31 +119,31 @@
+@@ -119,32 +113,24 @@ add_to_bridge () {
      # Don't add $dev to $bridge if it's already on the bridge.
      if [ ! -e "/sys/class/net/${bridge}/brif/${dev}" ]; then
          log debug "adding $dev to bridge $bridge"
 -        if which brctl >&/dev/null; then
 -            brctl addif ${bridge} ${dev}
-+        if @which@ @brctl@ >&/dev/null; then
-+            @brctl@ addif ${bridge} ${dev}
-         else
+-        else
 -            ip link set ${dev} master ${bridge}
-+            @ip@ link set ${dev} master ${bridge}
-         fi
+-        fi
++        @ip@ link set ${dev} master ${bridge}
      else
          log debug "$dev already on bridge $bridge"
      fi
@@ -1563,15 +1548,14 @@ index 0150a4840e..c5a2bbe749 100644
          log debug "removing $dev from bridge $bridge"
 -        if which brctl >&/dev/null; then
 -            do_without_error brctl delif ${bridge} ${dev}
-+        if @which@ @brctl@ >&/dev/null; then
-+            do_without_error @brctl@ delif ${bridge} ${dev}
-         else
+-        else
 -            do_without_error ip link set ${dev} nomaster
-+            do_without_error @ip@ link set ${dev} nomaster
-         fi
+-        fi
++        do_without_error @ip@ link set ${dev} nomaster
      else
          log debug "$dev not on bridge $bridge"
-@@ -161,7 +161,7 @@
+     fi
+@@ -161,7 +147,7 @@ set_mtu () {
      local mtu=$(xenstore_read_default "$XENBUS_PATH/mtu" "")
      if [ -z "$mtu" ]
      then
@@ -1580,7 +1564,7 @@ index 0150a4840e..c5a2bbe749 100644
          if [ -n "$mtu" ]
          then
              log debug "$bridge MTU is $mtu"
-@@ -170,7 +170,7 @@
+@@ -170,7 +156,7 @@ set_mtu () {
      if [ -n "$mtu" ] && [ "$mtu" -gt 0 ]
      then
          log debug "setting $dev MTU to $mtu"
diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
index 63a1ff5b463e..2a9a1ff8154c 100644
--- a/pkgs/by-name/xe/xen/package.nix
+++ b/pkgs/by-name/xe/xen/package.nix
@@ -46,7 +46,6 @@
 
   # Scripts
   bash,
-  bridge-utils,
   coreutils,
   diffutils,
   drbd,
@@ -173,7 +172,6 @@ let
     ])
     // {
       awk = getExe' gawk "awk";
-      brctl = getExe bridge-utils;
       diff = getExe' diffutils "diff";
       ifconfig = getExe' inetutils "ifconfig";
       iscsiadm = getExe' openiscsi "iscsiadm";
