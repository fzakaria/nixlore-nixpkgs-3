From: "rembo10" <rembo10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sickgear: init at 0.17.5
Date: Tue, 11 Sep 2018 18:52:33 +0000
Message-ID: <46538.patch.08e688c8791d@nixpkgs.nixlore.dev>
In-Reply-To: <46538@nixpkgs.nixlore.dev>
References: <46538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46538/commits/08e688c8791d076a003cd8fa9740e5450793f6b8
X-GitHub-Login: rembo10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix                    |  2 +
 nixos/modules/module-list.nix                 |  1 +
 .../modules/services/networking/sickgear.nix  | 72 +++++++++++++++++++
 pkgs/servers/sickgear/default.nix             | 36 ++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 5 files changed, 113 insertions(+)
 create mode 100644 nixos/modules/services/networking/sickgear.nix
 create mode 100644 pkgs/servers/sickgear/default.nix

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index aafeb997c326..82fe632b3fde 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -329,6 +329,7 @@
       # kvm = 302; # unused
       # render = 303; # unused
       zeronet = 304;
+      sickgear = 306;
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
@@ -618,6 +619,7 @@
       kvm = 302; # default udev rules from systemd requires these
       render = 303; # default udev rules from systemd requires these
       zeronet = 304;
+      sickgear = 306;
 
       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f51a30aec2e9..c67feae3d76c 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -588,6 +588,7 @@
   ./services/networking/skydns.nix
   ./services/networking/shadowsocks.nix
   ./services/networking/shairport-sync.nix
+  ./services/networking/sickgear.nix
   ./services/networking/shout.nix
   ./services/networking/sniproxy.nix
   ./services/networking/smokeping.nix
diff --git a/nixos/modules/services/networking/sickgear.nix b/nixos/modules/services/networking/sickgear.nix
new file mode 100644
index 000000000000..9fd38024229a
--- /dev/null
+++ b/nixos/modules/services/networking/sickgear.nix
@@ -0,0 +1,72 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  cfg = config.services.sickgear;
+
+in
+
+{
+
+  ###### interface
+
+  options = {
+    services.sickgear = {
+      enable = mkOption {
+        default = false;
+        description = "Whether to enable the sickgear server.";
+      };
+      dataDir = mkOption {
+        default = "/var/lib/sickgear";
+        description = "Path where to store data files.";
+      };
+      configFile = mkOption {
+        default = "/var/lib/sickgear/config.ini";
+        description = "Path to config file.";
+      };
+      port = mkOption {
+        default = 8081;
+        description = "Port to bind to.";
+      };
+      user = mkOption {
+        default = "sickgear";
+        description = "User to run the service as";
+      };
+      group = mkOption {
+        default = "sickgear";
+        description = "Group to run the service as";
+      };
+    };
+  };
+
+
+  ###### implementation
+
+  config = mkIf cfg.enable {
+
+    users.users.sickgear = {
+          uid = config.ids.uids.sickgear;
+          group = "sickgear";
+          description = "sickgear user";
+          home = "/var/lib/sickgear/";
+          createHome = true;
+    };
+
+    users.groups.sickgear = {
+      gid = config.ids.gids.sickgear;
+    };
+
+    systemd.services.sickgear = {
+        description = "sickgear server";
+        wantedBy    = [ "multi-user.target" ];
+        after = [ "network.target" ];
+        serviceConfig = {
+          User = "${cfg.user}";
+          Group = "${cfg.group}";
+          ExecStart = "${pkgs.sickgear}/bin/sickgear --datadir ${cfg.dataDir} --config ${cfg.configFile} --port ${toString cfg.port}";
+        };
+    };
+  };
+}
diff --git a/pkgs/servers/sickgear/default.nix b/pkgs/servers/sickgear/default.nix
new file mode 100644
index 000000000000..081feba6b653
--- /dev/null
+++ b/pkgs/servers/sickgear/default.nix
@@ -0,0 +1,36 @@
+{ stdenv, fetchFromGitHub, python2, makeWrapper }:
+
+let
+  pythonEnv = python2.withPackages(ps: with ps; [ cheetah ]);
+in python2.pkgs.buildPythonApplication rec {
+  name = "sickgear-${version}";
+  version = "0.17.5";
+
+  src = fetchFromGitHub {
+    owner = "SickGear";
+    repo = "SickGear";
+    rev = "release_${version}";
+    sha256 = "1lx060klgxz8gjanfjvya6p6kd8842qbpp1qhhiw49a25r8gyxpk";
+  };
+
+  dontBuild = true;
+  doCheck = false;
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ pythonEnv ];
+
+  installPhase = ''
+    mkdir -p $out
+    cp -R * $out/
+
+    mkdir -p $out/bin
+    makeWrapper $out/SickBeard.py $out/bin/sickgear
+  '';
+
+  meta = with stdenv.lib; {
+    description = "The most reliable stable TV fork of the great Sick-Beard to fully automate TV enjoyment with innovation";
+    license     = licenses.gpl3;
+    homepage    = https:/github.com/SickGear/SickGear;
+    maintainers = with stdenv.lib.maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 26b4789ea030..0a034b081d17 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13523,6 +13523,8 @@ with pkgs;
       # see also openssl, which has/had this same trick
   };
 
+  sickgear = callPackage ../servers/sickgear {};
+
   sipcmd = callPackage ../applications/networking/sipcmd { };
 
   sipwitch = callPackage ../servers/sip/sipwitch { };
