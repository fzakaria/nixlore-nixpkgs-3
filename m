From: "Satoshi Shishiku" <satoshi.shishiku@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] initrd-network service: stop networking before stage-2
Date: Fri, 31 May 2019 09:10:38 +0000
Message-ID: <62297.patch.1dcb5becf8af@nixpkgs.nixlore.dev>
In-Reply-To: <62297@nixpkgs.nixlore.dev>
References: <62297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62297/commits/1dcb5becf8afcb9f057384ad37234a05416d7083
X-GitHub-Login: sshisk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2003.xml   |  8 +-
 nixos/modules/system/boot/initrd-network.nix | 92 ++++++++++++--------
 2 files changed, 63 insertions(+), 37 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
index bdf56acd5451..a46bebb81113 100644
--- a/nixos/doc/manual/release-notes/rl-2003.xml
+++ b/nixos/doc/manual/release-notes/rl-2003.xml
@@ -72,7 +72,13 @@
 
   <itemizedlist>
    <listitem>
-    <para />
+    <para>
+     Initrd networking now stops after successful mount so that OS networking
+     can take over. This behaviour is introduced only on new setups with
+     <literal>system.stateVersion</literal> greater or equal to 20.03,
+     so that existing network configurations don't break. You can enable the new
+     behaviour with <literal>boot.initrd.network.stopAfter</literal> option.
+    </para>
    </listitem>
   </itemizedlist>
  </section>
diff --git a/nixos/modules/system/boot/initrd-network.nix b/nixos/modules/system/boot/initrd-network.nix
index cb8fc957a990..69307caa5f30 100644
--- a/nixos/modules/system/boot/initrd-network.nix
+++ b/nixos/modules/system/boot/initrd-network.nix
@@ -43,45 +43,58 @@ in
 
   options = {
 
-    boot.initrd.network.enable = mkOption {
-      type = types.bool;
-      default = false;
-      description = ''
-        Add network connectivity support to initrd. The network may be
-        configured using the <literal>ip</literal> kernel parameter,
-        as described in <link
-        xlink:href="https://www.kernel.org/doc/Documentation/filesystems/nfs/nfsroot.txt">the
-        kernel documentation</link>.  Otherwise, if
-        <option>networking.useDHCP</option> is enabled, an IP address
-        is acquired using DHCP.
-
-        You should add the module(s) required for your network card to
-        boot.initrd.availableKernelModules.
-        <literal>lspci -v | grep -iA8 'network\|ethernet'</literal>
-        will tell you which.
-      '';
-    };
-
-    boot.initrd.network.udhcpc.extraArgs = mkOption {
-      default = [];
-      type = types.listOf types.str;
-      description = ''
-        Additional command-line arguments passed verbatim to udhcpc if
-        <option>boot.initrd.network.enable</option> and <option>networking.useDHCP</option>
-        are enabled.
-      '';
-    };
+    boot.initrd.network = {
+
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Add network connectivity support to initrd. The network may be
+          configured using the <literal>ip</literal> kernel parameter,
+          as described in <link
+          xlink:href="https://www.kernel.org/doc/Documentation/filesystems/nfs/nfsroot.txt">the
+          kernel documentation</link>.  Otherwise, if
+          <option>networking.useDHCP</option> is enabled, an IP address
+          is acquired using DHCP.
+
+          You should add the module(s) required for your network card to
+          boot.initrd.availableKernelModules.
+          <literal>lspci -v | grep -iA8 'network\|ethernet'</literal>
+          will tell you which.
+        '';
+      };
+
+      udhcpc.extraArgs = mkOption {
+        default = [];
+        type = types.listOf types.str;
+        description = ''
+          Additional command-line arguments passed verbatim to udhcpc if
+          <option>boot.initrd.network.enable</option> and <option>networking.useDHCP</option>
+          are enabled.
+        '';
+      };
+
+      postCommands = mkOption {
+        default = "";
+        type = types.lines;
+        description = ''
+          Shell commands to be executed after stage 1 of the
+          boot has initialised the network.
+        '';
+      };
+
+      stopAfter = mkOption {
+        default = versionAtLeast config.system.stateVersion "20.03";
+        type = types.bool;
+        description = ''
+          Whether to stop initrd networking after a successful mount so that main OS networking
+          can take over. Disable this only for compatibility with older setups that rely on
+          previous behaviour. This option might be removed in future releases.
+        '';
+      };
 
-    boot.initrd.network.postCommands = mkOption {
-      default = "";
-      type = types.lines;
-      description = ''
-        Shell commands to be executed after stage 1 of the
-        boot has initialised the network.
-      '';
     };
 
-
   };
 
   config = mkIf cfg.enable {
@@ -133,6 +146,13 @@ in
         fi
       '');
 
+    boot.initrd.postMountCommands = mkIf cfg.stopAfter (mkAfter ''
+      # Stop networking on all interfaces.
+      for iface in $(cd /sys/class/net && ls); do
+        ip link set "$iface" down
+      done
+    '');
+
   };
 
 }
