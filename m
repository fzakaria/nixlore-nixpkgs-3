From: "ndowens" <ndowens04@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Hiawatha: Init at 10.5
Date: Fri, 17 Feb 2017 20:07:23 +0000
Message-ID: <22916.patch.3409165b9704@nixpkgs.nixlore.dev>
In-Reply-To: <22916@nixpkgs.nixlore.dev>
References: <22916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22916/commits/3409165b97045026ed4cedb74c7a48bd7cdb67da
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hiawatha: Fixed missing pkg tag

	new file:   pkgs/servers/http/hiawatha/default.nix

hiawatha: 10.5 module

	modified:   nixos/modules/misc/ids.nix
	modified:   pkgs/servers/http/hiawatha/default.nix

	modified:   nixos/modules/misc/ids.nix
	modified:   nixos/modules/module-list.nix
	new file:   nixos/modules/services/web-servers/hiawatha.nix
	new file:   pkgs/servers/http/hiawatha/default.nix
	modified:   pkgs/top-level/all-packages.nix
---
 nixos/modules/misc/ids.nix                    |  3 +-
 nixos/modules/module-list.nix                 |  1 +
 .../modules/services/web-servers/hiawatha.nix | 54 +++++++++++++++++++
 pkgs/servers/http/hiawatha/default.nix        | 41 ++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 5 files changed, 100 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/web-servers/hiawatha.nix
 create mode 100644 pkgs/servers/http/hiawatha/default.nix

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index d51b29b99dae..0ef7cb2c6b56 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -288,6 +288,7 @@
       kresd = 270;
       rpc = 271;
       geoip = 272;
+      hiawatha = 273;
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
@@ -545,7 +546,7 @@
       kresd = 270;
       #rpc = 271; # unused
       #geoip = 272; # unused
-
+      hiawatha = 273;
       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
       # uids and gids. Also, don't use gids above 399!
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 2195a828a1ee..d7da2d31a6b6 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -541,6 +541,7 @@
   ./services/web-servers/apache-httpd/default.nix
   ./services/web-servers/caddy.nix
   ./services/web-servers/fcgiwrap.nix
+  ./services/web-servers/hiawatha.nix
   ./services/web-servers/jboss/default.nix
   ./services/web-servers/lighttpd/cgit.nix
   ./services/web-servers/lighttpd/default.nix
diff --git a/nixos/modules/services/web-servers/hiawatha.nix b/nixos/modules/services/web-servers/hiawatha.nix
new file mode 100644
index 000000000000..5a1c66d60d48
--- /dev/null
+++ b/nixos/modules/services/web-servers/hiawatha.nix
@@ -0,0 +1,54 @@
+{ config, lib, pkgs, ...}:
+with lib;
+let
+  cfg = config.services.hiawatha;
+ 
+  ###### Interface
+in
+{
+  options = {
+    services.hiawatha = {
+      enable = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Enable the Hiawatha server";
+   };
+
+     configDir = mkOption {
+     default = "${pkgs.hiawatha}/etc/hiawatha";
+     type = types.path;
+     example = "/etc/hiawatha";
+     description = ''Location of configs
+                     Note: Must create directory manually
+                   '';};
+       };
+    };
+
+
+  
+
+#### Implementation
+
+config = mkIf cfg.enable {
+
+     systemd.services.hiawatha = {
+       description = "Hiawatha";
+       wantedBy = [ "multi-user.target" ];
+      
+     serviceConfig = {
+       ExecStart = "${pkgs.hiawatha}/bin/hiawatha -c ${cfg.configDir}";
+       Type = "forking";
+       User = "hiawatha";
+       Group = "hiawatha";
+       
+      };
+     };
+       environment.systemPackages = [ pkgs.hiawatha ];
+
+       users.extraUsers.hiawatha = {
+         group = "hiawatha";
+         uid = config.ids.uids.hiawatha;
+         };
+       users.extraGroups.hiawatha.gid = config.ids.uids.hiawatha;
+};
+}
diff --git a/pkgs/servers/http/hiawatha/default.nix b/pkgs/servers/http/hiawatha/default.nix
new file mode 100644
index 000000000000..3c2bc7f5091b
--- /dev/null
+++ b/pkgs/servers/http/hiawatha/default.nix
@@ -0,0 +1,41 @@
+{ stdenv, fetchurl, cmake,
+  pkgs, libxslt, zlib, libxml2,
+enableSSL ? false,
+enableMonitor ? false,
+enableRproxy ? true,
+enableTomahawk ? false,
+enableXSLT ? true,
+enableToolkit ? true
+}:
+
+assert enableSSL -> pkgs.openssl !=null;
+
+stdenv.mkDerivation rec {
+  name = "hiawatha-${version}";
+  version = "10.5";
+
+src = fetchurl {
+  url = "https://github.com/hsleisink/hiawatha/archive/v${version}.tar.gz";
+  sha256 = "11nqdmmhq1glgsiza8pfh69wmpgwl51vb3xijmpcxv63a7ywp4fj";
+  };
+
+buildInputs =  [ cmake libxslt zlib libxml2 ] ++ stdenv.lib.optional enableSSL pkgs.openssl ;
+
+buildPhase =  "cmake";
+cmakeFlags = [  
+               ( if enableSSL then "-DENABLE_TLS=on" else "-DENABLE_TLS=off" )
+               ( if enableMonitor then "-DENABLE_MONITOR=on" else "-DENABLE_MONITOR=off" )
+               ( if enableRproxy then "-DENABLE_RPROXY=on" else "-DENABLE_RPROXY=off" )
+               ( if enableTomahawk then "-DENABLE_TOMAHAWK=on" else "-DENABLE_TOMAHAWK=off" )
+               ( if enableXSLT then "-DENABLE_XSLT=on" else "-DENABLE_XSLT=off" )
+               ( if enableToolkit then "-DENABLE_TOOLKIT=on" else "-DENABLE_TOOLKIT=off" )
+               
+             ];
+
+meta = with stdenv.lib; {
+  description = "An advanced and secure webserver";
+  license = licenses.gpl2;
+  homepage = "https://www.hiawatha-webserver.org";
+  };
+
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 47bd30652f38..e6ade0fee56d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13680,6 +13680,8 @@ with pkgs;
 
   hexedit = callPackage ../applications/editors/hexedit { };
 
+  hiawatha = callPackage ../servers/http/hiawatha { };
+
   hipchat = callPackage ../applications/networking/instant-messengers/hipchat { };
 
   homebank = callPackage ../applications/office/homebank {
