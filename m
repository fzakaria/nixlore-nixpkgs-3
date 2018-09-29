From: =?utf-8?q?Edward_Tj=C3=B6rnhammar?= <ed@cflags.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/host-sink: init task module
Date: Sat, 29 Sep 2018 11:55:46 +0000
Message-ID: <47518.patch.e7da87c5fe95@nixpkgs.nixlore.dev>
In-Reply-To: <47518@nixpkgs.nixlore.dev>
References: <47518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47518/commits/e7da87c5fe954eb41058f6216598e27bac4d7d9c
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix     |  1 +
 nixos/modules/tasks/host-sink.nix | 70 +++++++++++++++++++++++++++++++
 2 files changed, 71 insertions(+)
 create mode 100644 nixos/modules/tasks/host-sink.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index dba2593bbef5..fb6cf4f00784 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -962,6 +962,7 @@
   ./tasks/filesystems/vfat.nix
   ./tasks/filesystems/xfs.nix
   ./tasks/filesystems/zfs.nix
+  ./tasks/host-sink.nix
   ./tasks/lvm.nix
   ./tasks/network-interfaces.nix
   ./tasks/network-interfaces-systemd.nix
diff --git a/nixos/modules/tasks/host-sink.nix b/nixos/modules/tasks/host-sink.nix
new file mode 100644
index 000000000000..4f9843260764
--- /dev/null
+++ b/nixos/modules/tasks/host-sink.nix
@@ -0,0 +1,70 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  cfg = config.networking.hostSink;
+
+  sources = [
+    https://raw.githubusercontent.com/StevenBlack/hosts/master/hosts
+    https://mirror1.malwaredomains.com/files/justdomains
+    http://sysctl.org/cameleon/hosts
+    https://zeustracker.abuse.ch/blocklist.php?download=domainblocklist
+    https://s3.amazonaws.com/lists.disconnect.me/simple_tracking.txt
+    https://s3.amazonaws.com/lists.disconnect.me/simple_ad.txt
+    https://hosts-file.net/ad_servers.txt
+    http://winhelp2002.mvps.org/hosts.txt
+  ];
+
+  sinkParser = pkgs.writeText "sinkholes.awk" ''
+    BEGIN { sinkhole="" }
+
+    !/^#/ && $1 ~ /^0.0.0.0||^127.0.0.1/ && $2 ~ !/localhost/ {
+        if (NF == 2) { sinkhole = sinkhole "\n" $2 }
+    }
+
+    END { print sinkhole }
+  '';
+
+  hostFmt = pkgs.writeText "hosts.awk" ''
+    // { print "0.0.0.0 " $1 }
+  '';
+  unboundFmt = pkgs.writeText "unbound-localdata.awk" ''
+    // { print "local-data: \"" $1 " A 0.0.0.0\"" }
+  '';
+
+  upstreams = map builtins.fetchurl sources;
+
+  inputHosts = pkgs.stdenv.mkDerivation {
+    name = "host-blacklists";
+    phases = [ "installPhase" ];
+    installPhase = ''
+       for up in ${lib.concatStringsSep " " upstreams};do
+         awk -f ${sinkParser} $up >> allHosts
+       done
+       sed -i -e '/^$/d' -e 's/\r$//g' allHosts
+       mkdir -p $out
+       awk -f ${hostFmt} allHosts | sort -u > $out/hosts
+       awk -f ${unboundFmt} allHosts | sort -u > $out/unbound-localdata.conf
+    '';
+  };
+
+in
+
+{
+
+  options.networking.hostSink.enable =
+    mkEnableOption "Tracker and Ad host sinkhole";
+
+  config = mkIf cfg.enable {
+
+    networking.extraHosts =
+      builtins.readFile (inputHosts + "/hosts");
+
+    services.unbound.extraConfig = mkIf (services.unbound.enable)
+      builtins.readFile (inputHosts + "/unbound-localdata.conf");
+
+  };
+
+}
