From: "Wei-Ming Yang" <rick68@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] softether: support SoftEther VPN 4.18
Date: Wed, 19 Aug 2015 07:53:46 +0000
Message-ID: <9334.patch.7ed8b98a08b2@nixpkgs.nixlore.dev>
In-Reply-To: <9334@nixpkgs.nixlore.dev>
References: <9334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9334/commits/7ed8b98a08b24deff2a765c1e179718b5d6f9e58
X-GitHub-Login: rick68
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                           |   1 +
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/networking/softether.nix | 163 ++++++++++++++++++
 pkgs/servers/softether/default.nix            |  53 ++++++
 pkgs/top-level/all-packages.nix               |   2 +
 5 files changed, 220 insertions(+)
 create mode 100644 nixos/modules/services/networking/softether.nix
 create mode 100644 pkgs/servers/softether/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index d42d81399cff..ea37c41af92d 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -210,6 +210,7 @@
   refnil = "Martin Lavoie <broemartino@gmail.com>";
   relrod = "Ricky Elrod <ricky@elrod.me>";
   renzo = "Renzo Carbonara <renzocarbonara@gmail.com>";
+  rick68 = "Wei-Ming Yang <rick68@gmail.com>";
   rickynils = "Rickard Nilsson <rickynils@gmail.com>";
   rob = "Rob Vermaas <rob.vermaas@gmail.com>";
   robberer = "Longrin Wischnewski <robberer@freakmail.de>";
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 733f3c5d853d..b21bccc2e90e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -330,6 +330,7 @@
   ./services/networking/seeks.nix
   ./services/networking/skydns.nix
   ./services/networking/shout.nix
+  ./services/networking/softether.nix
   ./services/networking/spiped.nix
   ./services/networking/sslh.nix
   ./services/networking/ssh/lshd.nix
diff --git a/nixos/modules/services/networking/softether.nix b/nixos/modules/services/networking/softether.nix
new file mode 100644
index 000000000000..dc6d67042f15
--- /dev/null
+++ b/nixos/modules/services/networking/softether.nix
@@ -0,0 +1,163 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  pkg = pkgs.softether;
+  cfg = config.services.softether;
+
+in
+{
+
+  ###### interface
+
+  options = {
+
+    services.softether = {
+
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Whether to enable the SoftEther VPN services.
+        '';
+      };
+
+      vpnserver.enable = mkOption {
+          type = types.bool;
+          default = false;
+          description = ''
+            Whether to enable the SoftEther VPN Bridge.
+          '';
+      };
+
+      vpnbridge.enable = mkOption {
+          type = types.bool;
+          default = false;
+          description = ''
+            Whether to enable the SoftEther VPN Bridge.
+          '';
+      };
+
+      vpnclient = {
+        enable = mkOption {
+            type = types.bool;
+            default = false;
+            description = ''
+              Whether to enable the SoftEther VPN Client.
+            '';
+        };
+
+        up = mkOption {
+          type = types.lines;
+          default = "";
+          description = ''
+            Shell commands executed when the Virtual Network Adapter(s) is/are starting.
+          '';
+        };
+
+        down = mkOption {
+          type = types.lines;
+          default = "";
+          description = ''
+            Shell commands executed when the Virtual Network Adapter(s) is/are shutting down.
+          '';
+        };
+      };
+
+      dataDir = mkOption {
+          type = types.string;
+          default = "${pkg.dataDir}";
+          description = ''
+            Data directory for SoftEther VPN.
+          '';
+      };
+
+    };
+
+  };
+
+  ###### implementation
+
+  config = mkIf cfg.enable (
+
+    mkMerge [{
+      environment.systemPackages = [
+        (pkgs.lib.overrideDerivation pkg (attrs: {
+          dataDir = cfg.dataDir;
+        }))
+      ];
+
+      jobs.softether = {
+        description = "SoftEther VPN services initail job";
+        startOn = "started network-interfaces";
+        preStart = ''
+          for d in vpnserver vpnbridge vpnclient vpncmd; do
+            if ! test -e ${cfg.dataDir}/$d; then
+              ${pkgs.coreutils}/bin/mkdir -m0700 -p ${cfg.dataDir}/$d
+              install -m0600 ${pkg}${cfg.dataDir}/$d/hamcore.se2 ${cfg.dataDir}/$d/hamcore.se2
+              install -m0700 ${pkg}${cfg.dataDir}/$d/$d ${cfg.dataDir}/$d/$d
+            fi
+          done
+        '';
+        exec = "true";
+      };
+    }
+
+    (mkIf (cfg.vpnserver.enable) {
+      systemd.services.vpnserver = {
+        description = "SoftEther VPN Server";
+        after = [ "network-interfaces.target" ];
+        wantedBy = [ "multi-user.target" ];
+        serviceConfig = {
+          ExecStart = "${pkg}/bin/vpnserver start";
+          ExecStop = "${pkg}/bin/vpnserver stop";
+          Type = "forking";
+        };
+      };
+    })
+
+    (mkIf (cfg.vpnbridge.enable) {
+      systemd.services.vpnbridge = {
+        description = "SoftEther VPN Bridge";
+        after = [ "network-interfaces.target" ];
+        wantedBy = [ "multi-user.target" ];
+        serviceConfig = {
+          ExecStart = "${pkg}/bin/vpnbridge start";
+          ExecStop = "${pkg}/bin/vpnbridge stop";
+          Type = "forking";
+        };
+      };
+    })
+
+    (mkIf (cfg.vpnclient.enable) {
+      systemd.services.vpnclient = {
+        description = "SoftEther VPN Client";
+
+        after = [ "network-interfaces.target" ];
+
+        wantedBy = [ "multi-user.target" ];
+
+        serviceConfig = {
+          ExecStart = "${pkg}/bin/vpnclient start";
+          ExecStop = "${pkg}/bin/vpnclient stop";
+          Type = "forking";
+        };
+
+        postStart = ''
+          sleep 1
+          ${cfg.vpnclient.up}
+        '';
+
+        postStop = ''
+          sleep 1
+          ${cfg.vpnclient.down}
+        '';
+      };
+
+      boot.kernelModules = [ "tun" ];
+    })
+
+  ]);
+
+}
diff --git a/pkgs/servers/softether/default.nix b/pkgs/servers/softether/default.nix
new file mode 100644
index 000000000000..4e6c460a804f
--- /dev/null
+++ b/pkgs/servers/softether/default.nix
@@ -0,0 +1,53 @@
+{ stdenv, fetchurl
+, openssl, readline, ncurses, zlib }:
+
+let
+    os = if stdenv.isLinux then "1"
+         else if stdenv.isFreeBSD then "2"
+         else if stdenv.isSunOS then "3"
+         else if stdenv.isDarwin then "4"
+         else if stdenv.isOpenBSD then "5"
+         else "";
+    cpuBits = if stdenv.is64bit then "2" else "1";
+
+in
+
+stdenv.mkDerivation rec {
+  name = "softether-${version}";
+  version = "4.18";
+  revision = "9570";
+  releaseDate = "2015.07.26";
+  dataDir = "/var/lib/softether";
+
+  src = fetchurl {
+    url = "http://www.softether-download.com/files/softether/v${version}-${revision}-rtm-${releaseDate}-tree/Source_Code/softether-src-v${version}-${revision}-rtm.tar.gz";
+    sha256 = "585d61e524d3cad90806cbeb52ebe54b5144359e6c44676e8e7fb5683ffd4574";
+  };
+
+  buildInputs = [ openssl readline ncurses zlib ];
+
+  preConfigure = ''
+    echo "${os}
+      ${cpuBits}
+    " | ./configure
+    rm configure
+  '';
+
+  buildPhase = ''
+    mkdir -p $out/bin
+    sed -i \
+      -e "/INSTALL_BINDIR=/s|/usr/bin|/bin|g" \
+      -e "/_DIR=/s|/usr|${dataDir}|g" \
+      -e "s|\$(INSTALL|$out/\$(INSTALL|g" \
+      -e "/echo/s|echo $out/|echo |g" \
+      Makefile
+  '';
+
+  meta = with stdenv.lib; {
+    description = "An Open-Source Free Cross-platform Multi-protocol VPN Program";
+    homepage = https://www.softether.org/;
+    license = licenses.gpl2;
+    maintainers = [ maintainers.rick68 ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 47bc0bb85b87..152e099502d1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3031,6 +3031,8 @@ let
 
   socat2pre = lowPrio (callPackage ../tools/networking/socat/2.x.nix { });
 
+  softether = callPackage ../servers/softether { };
+
   sourceHighlight = callPackage ../tools/text/source-highlight { };
 
   spaceFM = callPackage ../applications/misc/spacefm { };
