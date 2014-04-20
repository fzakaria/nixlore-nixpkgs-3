From: "Emery Hemingway" <emery@vfemail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unbound: updated nixos service from Upstart to systemd.
Date: Sun, 20 Apr 2014 01:42:49 +0000
Message-ID: <2325.patch.df6a9b09e8d1@nixpkgs.nixlore.dev>
In-Reply-To: <2325@nixpkgs.nixlore.dev>
References: <2325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2325/commits/df6a9b09e8d1f558d3573ed56900d88df1be282a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/unbound.nix | 91 ++++++++++---------
 1 file changed, 48 insertions(+), 43 deletions(-)

diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
index 30ce4b49fa8d..7ae7f64bb19c 100644
--- a/nixos/modules/services/networking/unbound.nix
+++ b/nixos/modules/services/networking/unbound.nix
@@ -21,17 +21,17 @@ let
   confFile = pkgs.writeText "unbound.conf"
     ''
       server:
-        directory: "${stateDir}"
-        username: ${username}
-        # make sure unbound can access entropy from inside the chroot.
-        # e.g. on linux the use these commands (on BSD, devfs(8) is used):
-        #      mount --bind -n /dev/random /etc/unbound/dev/random
-        # and  mount --bind -n /dev/log /etc/unbound/dev/log
-        chroot: "${stateDir}"
-        # logfile: "${stateDir}/unbound.log"  #uncomment to use logfile.
-        pidfile: "${stateDir}/unbound.pid"
-        verbosity: 1      # uncomment and increase to get more logging.
-        # listen on all interfaces, answer queries from the local subnet.
+	directory: "${stateDir}"
+	username: ${username}
+	# make sure unbound can access entropy from inside the chroot.
+	# e.g. on linux the use these commands (on BSD, devfs(8) is used):
+	#      mount --bind -n /dev/random /etc/unbound/dev/random
+	# and  mount --bind -n /dev/log /etc/unbound/dev/log
+	chroot: "${stateDir}"
+	# logfile: "${stateDir}/unbound.log"  #uncomment to use logfile.
+	pidfile: "${stateDir}/unbound.pid"
+	verbosity: 1      # uncomment and increase to get more logging.
+	# listen on all interfaces, answer queries from the local subnet.
       ${interfaces}
       ${access}
       ${forward}
@@ -49,38 +49,38 @@ in
     services.unbound = {
 
       enable = mkOption {
-        default = false;
-        description = "
-          Whether to enable the Unbound domain name server.
-        ";
+	default = false;
+	description = "
+	  Whether to enable the Unbound domain name server.
+	";
       };
 
       allowedAccess = mkOption {
-        default = ["127.0.0.0/24"];
-        description = "
-          What networks are allowed to use us as a resolver.
-        ";
+	default = ["127.0.0.0/24"];
+	description = "
+	  What networks are allowed to use us as a resolver.
+	";
       };
 
       interfaces = mkOption {
-        default = [ "127.0.0.0" "::1" ];
-        description = "
-          What addresses the server should listen to.
-        ";
+	default = [ "127.0.0.1" "::1" ];
+	description = "
+	  What addresses the server should listen to.
+	";
       };
 
       forwardAddresses = mkOption {
-        default = [ ];
-        description = "
-          What servers to forward the queries to.
-        ";
+	default = [ ];
+	description = "
+	  What servers to forward the queries to.
+	";
       };
 
       extraConfig = mkOption {
-        default = "";
-        description = "
-          Extra unbound config
-        ";
+	default = "";
+	description = "
+	  Extra unbound config
+	";
       };
 
     };
@@ -90,27 +90,32 @@ in
 
   ###### implementation
 
-  config = mkIf config.services.unbound.enable {
+  config = mkIf cfg.enable {
+
     environment.systemPackages = [ pkgs.unbound ];
 
     users.extraUsers = singleton
       { name = username;
-        uid = config.ids.uids.unbound;
-        description = "unbound daemon user";
-        home = "/tmp";
+	uid = config.ids.uids.unbound;
+	description = "unbound daemon user";
       };
 
-    jobs.unbound =
-      { description = "Unbound name server job";
+    systemd.services.unbound =
+      {	description="Unbound recursive Domain Name Server";
+	after = [ "network.target" ];
+	before = [ "nss-lookup.target" ];
+	wants = [" nss-lookup.target" ];
+
+	wantedBy = [ "multi-user.target" ];
 
-        preStart =
-          ''
-            ${pkgs.coreutils}/bin/mkdir -p ${stateDir}
-          '';
+	path = [ pkgs.unbound ];
 
-        daemonType = "fork";
+	preStart = ''
+	  ${pkgs.coreutils}/bin/mkdir -p ${stateDir}
+	  #${pkgs.coreutils}/bin/chown -R ${username} ${stateDir}
+	'';
 
-        exec = "${pkgs.unbound}/sbin/unbound -c ${confFile}";
+	serviceConfig.ExecStart = "${pkgs.unbound}/sbin/unbound -d -c ${confFile} -v";
       };
 
   };
