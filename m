From: "Emery Hemingway" <emery@vfemail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cjdns: bump
Date: Fri, 28 Mar 2014 22:10:49 +0000
Message-ID: <2053.patch.1c583cd1cf5c@nixpkgs.nixlore.dev>
In-Reply-To: <2053@nixpkgs.nixlore.dev>
References: <2053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2053/commits/1c583cd1cf5cdff96fa449b53bba335700453adb
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build system is now nodejs based
new nixos module to start cjdns on boot
---
 lib/maintainers.nix                         |  1 +
 nixos/modules/module-list.nix               |  1 +
 nixos/modules/services/networking/cjdns.nix | 38 +++++++++++++++++++++
 pkgs/tools/networking/cjdns/builder.sh      |  9 +++++
 pkgs/tools/networking/cjdns/default.nix     | 19 ++++-------
 5 files changed, 56 insertions(+), 12 deletions(-)
 create mode 100644 nixos/modules/services/networking/cjdns.nix
 create mode 100644 pkgs/tools/networking/cjdns/builder.sh

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index bcce04e4eba9..1337f4f78afd 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -28,6 +28,7 @@
   coroa = "Jonas Hörsch <jonas@chaoflow.net>";
   edwtjo = "Edward Tjörnhammar <ed@cflags.cc>";
   eelco = "Eelco Dolstra <eelco.dolstra@logicblox.com>";
+  emery = "Emery Hemingawy <emery@vfemail.net>";
   ertes = "Ertugrul Söylemez <es@ertes.de>";
   falsifian = "James Cook <james.cook@utoronto.ca>";
   garbas = "Rok Garbas <rok@garbas.si>";
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index e59b0ff5ac2c..065ff857d3a7 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -156,6 +156,7 @@
   ./services/networking/bind.nix
   ./services/networking/bitlbee.nix
   ./services/networking/btsync.nix
+  ./services/networking/cjdns.nix
   ./services/networking/connman.nix
   ./services/networking/cntlm.nix
   ./services/networking/chrony.nix
diff --git a/nixos/modules/services/networking/cjdns.nix b/nixos/modules/services/networking/cjdns.nix
new file mode 100644
index 000000000000..eb8f5faf75a0
--- /dev/null
+++ b/nixos/modules/services/networking/cjdns.nix
@@ -0,0 +1,38 @@
+{ config, pkgs, ... }:
+
+with pkgs.lib;
+
+{
+  options = {
+    services.cjdns.enable = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Enable this option to start a instance of the 
+	cjdns network encryption and and routing engine.
+	Configuration will be read from /etc/cjdroute.conf.
+      '';
+    };
+  };
+
+  config = mkIf config.services.cjdns.enable {
+
+    environment.systemPackages = [ pkgs.cjdns ];
+
+    systemd.services.cjdns = {
+      description = "encrypted networking for everybody";
+      wantedBy = [ "multi-user.target" ];
+      wants = [ "network.target" ];
+      before = [ "network.target" ];
+      path = [ pkgs.cjdns ];
+
+      serviceConfig = {
+        Type = "forking";
+	ExecStart = ''
+          /bin/sh -c "${pkgs.cjdns}/sbin/cjdroute < /etc/cjdroute.conf"
+	'';
+	Restart = "on-failure";
+      };
+    };
+  };
+}
diff --git a/pkgs/tools/networking/cjdns/builder.sh b/pkgs/tools/networking/cjdns/builder.sh
new file mode 100644
index 000000000000..a47792c53022
--- /dev/null
+++ b/pkgs/tools/networking/cjdns/builder.sh
@@ -0,0 +1,9 @@
+source $stdenv/setup
+
+unpackPhase
+cd git-export
+
+./do
+
+mkdir -p $out/sbin
+cp cjdroute $out/sbin
diff --git a/pkgs/tools/networking/cjdns/default.nix b/pkgs/tools/networking/cjdns/default.nix
index b42f202099b1..da8a8580c6a4 100644
--- a/pkgs/tools/networking/cjdns/default.nix
+++ b/pkgs/tools/networking/cjdns/default.nix
@@ -1,31 +1,26 @@
-{ stdenv, fetchgit, cmake }:
+{ stdenv, fetchgit, nodejs }:
 
 let
-  rev = "f7b02ac0cc";
+  rev = "58b49ac2149fa9c120beb35c7d665bd9bbb313d2";
 in
 stdenv.mkDerivation {
   name = "cjdns-20130620-${stdenv.lib.strings.substring 0 7 rev}";
 
   src = fetchgit {
-    url = "https://github.com/cjdelisle/cjdns.git";
+    url = "git://github.com/cjdelisle/cjdns.git";
     inherit rev;
-    sha256 = "1580a62yhph62nv7q2jdqrbkyk9a9g5i17snibkxyykc7rili5zq";
+    sha256 = "1bg46pswfv534z99dg515r4yz4icvzbc6lzva5my0z8w4frrh25a";
   };
 
-  preConfigure = ''
-    sed -i -e '/toolchain.*CACHE/d' CMakeLists.txt
-  '';
+  buildInputs = [ nodejs ];
 
-  doCheck = true;
-  checkPhase = "ctest";
-
-  buildInputs = [ cmake ];
+  builder = ./builder.sh;
 
   meta = {
     homepage = https://github.com/cjdelisle/cjdns;
     description = "Encrypted networking for regular people";
     license = "GPLv3+";
-    maintainers = with stdenv.lib.maintainers; [viric];
+    maintainers = with stdenv.lib.maintainers; [ viric emery ];
     platforms = with stdenv.lib.platforms; linux;
   };
 }
