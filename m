From: "Emery Hemingway" <emery@vfemail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polipo: update to 1.1.1, nixos service module
Date: Tue, 27 May 2014 03:57:13 +0000
Message-ID: <2766.patch.82d95318dd6b@nixpkgs.nixlore.dev>
In-Reply-To: <2766@nixpkgs.nixlore.dev>
References: <2766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2766/commits/82d95318dd6b3f16bb538874e1f5a053317ca7e1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix                   |  1 +
 nixos/modules/module-list.nix                |  1 +
 nixos/modules/services/networking/polipo.nix | 54 ++++++++++++++++++++
 pkgs/servers/polipo/default.nix              | 11 ++--
 4 files changed, 62 insertions(+), 5 deletions(-)
 create mode 100644 nixos/modules/services/networking/polipo.nix

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 207da2a39bfe..02f693a62223 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -131,6 +131,7 @@
       starbound = 120;
       hydra = 122;
       spiped = 123;
+      polipo = 124;
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index bc70770005c9..55e3f2bd28cb 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -209,6 +209,7 @@
   ./services/networking/oidentd.nix
   ./services/networking/openfire.nix
   ./services/networking/openvpn.nix
+  ./services/networking/polipo.nix
   ./services/networking/prayer.nix
   ./services/networking/privoxy.nix
   ./services/networking/quassel.nix
diff --git a/nixos/modules/services/networking/polipo.nix b/nixos/modules/services/networking/polipo.nix
new file mode 100644
index 000000000000..e54d260ceb65
--- /dev/null
+++ b/nixos/modules/services/networking/polipo.nix
@@ -0,0 +1,54 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  polipoConfig = pkgs.writeText "polipo.conf" config.services.polipo.config;
+
+in
+
+{
+
+  options = {
+
+    services.polipo = {
+
+      enable = mkOption {
+        default = false;
+	description = "Whether to run the polipo caching web proxy.";
+      };
+
+      config = mkOption {
+        type = types.lines;
+	default = "";
+	description = "Polipio configuration";
+      };  
+
+    };
+
+  };
+
+  config = mkIf config.services.polipo.enable {
+
+    users.extraUsers = singleton
+      { name = "polipo";
+        uid = config.ids.uids.polipo;
+	description = "Polipo caching proxy user";
+	home = "/var/cache/polipo";
+	createHome = true;
+      };
+
+    systemd.services.polipo = {
+      description = "caching web proxy";
+      after = [ "network.target" "nss-lookup.target" ];
+      wantedBy = [ "multi-user.target"];
+      reloadIfChanged = true;
+      serviceConfig = {
+        ExecStart  = "${pkgs.polipo}/bin/polipo -c ${polipoConfig}";
+        ExecReload = "${pkgs.coreutils}/bin/kill -USR1 $MAINPID";
+	User = config.ids.uids.polipo;
+      };
+    };
+  };
+}
\ No newline at end of file
diff --git a/pkgs/servers/polipo/default.nix b/pkgs/servers/polipo/default.nix
index 3e49715b94d1..55c2f4033451 100644
--- a/pkgs/servers/polipo/default.nix
+++ b/pkgs/servers/polipo/default.nix
@@ -1,12 +1,13 @@
 { stdenv, fetchurl, texinfo }:
+let
+  version = "1.1.1";
+in
 stdenv.mkDerivation rec {
-
   name = "polipo-${version}";
-  version = "1.0.4.1";
 
   src = fetchurl {
-    url = "http://freehaven.net/~chrisd/polipo/${name}.tar.gz";
-    sha256 = "1ykwkyvmdw6fsaj2hc40971pkwf60hvi9c43whijim00qvgbyvwd";
+    url = "http://www.pps.univ-paris-diderot.fr/~jch/software/files/polipo/polipo-${version}.tar.gz";
+    sha256 = "05g09sg9qkkhnc2mxldm1w1xkxzs2ylybkjzs28w8ydbjc3pand2";
   };
 
   buildInputs = [ texinfo ];
@@ -16,7 +17,7 @@ stdenv.mkDerivation rec {
     homepage = http://www.pps.jussieu.fr/~jch/software/polipo/;
     description = "A small and fast caching web proxy";
     license = licenses.mit;
-    maintainers = [ maintainers.phreedom ];
+    maintainers = [ maintainers.phreedom maintainers.emery ];
     platforms = platforms.all;
   };
 }
\ No newline at end of file
