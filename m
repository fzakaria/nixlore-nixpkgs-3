From: "Wei-Ming Yang" <rick68@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ostinato: Support Ostinato
Date: Fri, 01 Jan 2016 06:00:17 +0000
Message-ID: <12055.patch.34e8ead15c52@nixpkgs.nixlore.dev>
In-Reply-To: <12055@nixpkgs.nixlore.dev>
References: <12055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12055/commits/34e8ead15c5253c60e099580ba805170bfd319ce
X-GitHub-Login: rick68
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/networking/ostinato.nix  | 104 ++++++++++++++++++
 .../networking/ostinato/default.nix           |  59 ++++++++++
 .../networking/ostinato/drone_ini.patch       |  14 +++
 .../networking/ostinato/ostinato.png          | Bin 0 -> 18467 bytes
 pkgs/top-level/all-packages.nix               |   2 +
 6 files changed, 180 insertions(+)
 create mode 100644 nixos/modules/services/networking/ostinato.nix
 create mode 100644 pkgs/applications/networking/ostinato/default.nix
 create mode 100644 pkgs/applications/networking/ostinato/drone_ini.patch
 create mode 100644 pkgs/applications/networking/ostinato/ostinato.png

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 9fc1d54bd842..ed5719131311 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -328,6 +328,7 @@
   ./services/networking/openfire.nix
   ./services/networking/openntpd.nix
   ./services/networking/openvpn.nix
+  ./services/networking/ostinato.nix
   ./services/networking/polipo.nix
   ./services/networking/prayer.nix
   ./services/networking/privoxy.nix
diff --git a/nixos/modules/services/networking/ostinato.nix b/nixos/modules/services/networking/ostinato.nix
new file mode 100644
index 000000000000..47ee2dc30a99
--- /dev/null
+++ b/nixos/modules/services/networking/ostinato.nix
@@ -0,0 +1,104 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  pkg = pkgs.ostinato;
+  cfg = config.services.ostinato;
+  configFile = pkgs.writeText "drone.ini" ''
+    [General]
+    RateAccuracy=${cfg.rateAccuracy}
+
+    [RpcServer]
+    Address=${cfg.rpcServer.address}
+
+    [PortList]
+    Include=${concatStringsSep "," cfg.portList.include}
+    Exclude=${concatStringsSep "," cfg.portList.exclude}
+  '';
+
+in
+{
+
+  ###### interface
+
+  options = {
+
+    services.ostinato = {
+
+      enable = mkEnableOption "Ostinato agent-controller (Drone)";
+
+      port = mkOption {
+        type = types.int;
+        default = 7878;
+        description = ''
+          Port to listen on.
+        '';
+      };
+
+      rateAccuracy = mkOption {
+        type = types.enum [ "High" "Low" ];
+        default = "High";
+        description = ''
+          To ensure that the actual transmit rate is as close as possible to
+          the configured transmit rate, Drone runs a busy-wait loop.
+          While this provides the maximum accuracy possible, the CPU
+          utilization is 100% while the transmit is on. You can however,
+          sacrifice the accuracy to reduce the CPU load.
+        '';
+      };
+      
+      rpcServer = {
+        address = mkOption {
+          type = types.string;
+          default = "0.0.0.0";
+          description = ''
+            By default, the Drone RPC server will listen on all interfaces and
+            local IPv4 adresses for incoming connections from clients.  Specify
+            a single IPv4 or IPv6 address if you want to restrict that.
+            To listen on any IPv6 address, use ::
+          '';
+        };
+      };
+
+      portList = {
+        include = mkOption {
+          type = types.listOf types.string;
+          default = [];
+          example = ''[ "eth*" "lo*" ]'';
+          description = ''
+            For a port to pass the filter and appear on the port list managed
+            by drone, it be allowed by this include list.
+          '';
+        };
+        exclude = mkOption {
+          type = types.listOf types.str;
+          default = [];
+          example = ''[ "usbmon*" "eth0" ]'';
+          description = ''
+            A list of ports does not appear on the port list managed by drone.
+          '';
+        };
+      };
+
+    };
+
+  };
+
+  ###### implementation
+
+  config = mkIf cfg.enable {
+
+    environment.systemPackages = [ pkg ];
+
+    systemd.services.drone = {
+      description = "Ostinato agent-controller";
+      wantedBy = [ "multi-user.target" ];
+      script = ''
+        ${pkg}/bin/drone ${toString cfg.port} ${configFile}
+      '';
+    };
+
+  };
+
+}
diff --git a/pkgs/applications/networking/ostinato/default.nix b/pkgs/applications/networking/ostinato/default.nix
new file mode 100644
index 000000000000..28170b2563d4
--- /dev/null
+++ b/pkgs/applications/networking/ostinato/default.nix
@@ -0,0 +1,59 @@
+{ stdenv, fetchgit, fetchurl, writeText
+, qt4, protobuf, libpcap
+, wireshark, gzip, diffutils, gawk
+}:
+
+stdenv.mkDerivation {
+  name = "ostinato-2015-12-24";
+  src = fetchgit {
+    url = "https://github.com/pstavirs/ostinato.git";
+    rev = "414d89860de0987843295d149bcabeac7c6fd9e5";
+    sha256 = "0hb78bq51r93p0yr4l1z5xlf1i666v5pa3zkdj7jmpb879kj05dx";
+  };
+
+  buildInputs = [ qt4 protobuf libpcap ];
+
+  patches = [ ./drone_ini.patch ];
+
+  configurePhase = "qmake PREFIX=$out"
+    + stdenv.lib.optionalString stdenv.isDarwin " -spec macx-g++";
+
+  postInstall = ''
+    cat > $out/bin/ostinato.ini <<EOF
+    WiresharkPath=${wireshark}/bin/wireshark
+    TsharkPath=${wireshark}/bin/tshark
+    GzipPath=${gzip}/bin/gzip
+    DiffPath=${diffutils}/bin/diff
+    AwkPath=${gawk}/bin/awk
+    EOF
+
+    mkdir -p $out/share/pixmaps
+    install -D -m 644 ${./ostinato.png} $out/share/pixmaps/ostinato.png
+
+    # Create a desktop item.
+    mkdir -p $out/share/applications
+    cat > $out/share/applications/ostinato.desktop <<EOF
+    [Desktop Entry]
+    Type=Application
+    Encoding=UTF-8
+    Name=Ostinato
+    GenericName=Packet/Traffic Generator and Analyzer
+    GenericName[it]=Generatore ed Analizzatore di pacchetti di rete
+    Comment=Network packet and traffic generator and analyzer with a friendly GUI
+    Comment[it]=Generatore ed Analizzatore di pacchetti di rete con interfaccia amichevole
+    Icon=$out/share/pixmaps/ostinato.png
+    Exec=$out/bin/ostinato
+    Terminal=false
+    Categories=Network;
+    StartupNotify=true
+    EOF
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A packet traffic generator and analyzer";
+    homepage = http://ostinato.org;
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ rick68 ];
+    platforms = platforms.linux;  # also OS X and cygwin
+  };
+}
diff --git a/pkgs/applications/networking/ostinato/drone_ini.patch b/pkgs/applications/networking/ostinato/drone_ini.patch
new file mode 100644
index 000000000000..5818f4e94c30
--- /dev/null
+++ b/pkgs/applications/networking/ostinato/drone_ini.patch
@@ -0,0 +1,14 @@
+diff -Nru ostinato-414d89860de0987843295d149bcabeac7c6fd9e5/server/drone_main.cpp ostinato-414d89860de0987843295d149bcabeac7c6fd9e5.new/server/drone_main.cpp
+--- ostinato-414d89860de0987843295d149bcabeac7c6fd9e5/server/drone_main.cpp	2015-12-24 16:46:35.000000000 +0800
++++ ostinato-414d89860de0987843295d149bcabeac7c6fd9e5.new/server/drone_main.cpp	2015-12-30 20:59:04.319199699 +0800
+@@ -62,8 +62,8 @@
+     /* (Portable Mode) If we have a .ini file in the same directory as the 
+        executable, we use that instead of the platform specific location
+        and format for the settings */
+-    QString portableIni = QCoreApplication::applicationDirPath() 
+-            + "/drone.ini";
++    QString portableIni = argc > 2 ? argv[2] :
++            QCoreApplication::applicationDirPath() + "/drone.ini";
+     if (QFile::exists(portableIni))
+         appSettings = new QSettings(portableIni, QSettings::IniFormat);
+     else
diff --git a/pkgs/applications/networking/ostinato/ostinato.png b/pkgs/applications/networking/ostinato/ostinato.png
new file mode 100644
index 0000000000000000000000000000000000000000..6a03e6a7d5df5e244fec75af65a33f56736e4538
GIT binary patch
literal 18467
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

literal 0
HcmV?d00001

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 648d2963976a..8f042aad1201 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2581,6 +2581,8 @@ let
 
   ossec = callPackage ../tools/security/ossec {};
 
+  ostinato = callPackage ../applications/networking/ostinato { };
+
   ostree = callPackage ../tools/misc/ostree { };
 
   otpw = callPackage ../os-specific/linux/otpw { };
