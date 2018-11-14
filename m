From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fcgiwrap module: switch to full socket activation
Date: Wed, 14 Nov 2018 03:12:42 +0000
Message-ID: <50340.patch.c282114bc48e@nixpkgs.nixlore.dev>
In-Reply-To: <50340@nixpkgs.nixlore.dev>
References: <50340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50340/commits/c282114bc48ec600dd472de528da7b345961af9a
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-1903.xml    | 12 ++++
 nixos/modules/rename.nix                      |  1 +
 .../modules/services/web-servers/fcgiwrap.nix | 60 ++++++++++++-------
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/fcgiwrap.nix                      | 54 +++++++++++++++++
 5 files changed, 105 insertions(+), 23 deletions(-)
 create mode 100644 nixos/tests/fcgiwrap.nix

diff --git a/nixos/doc/manual/release-notes/rl-1903.xml b/nixos/doc/manual/release-notes/rl-1903.xml
index a1f715a3adf1..6c0cc8f3dab7 100644
--- a/nixos/doc/manual/release-notes/rl-1903.xml
+++ b/nixos/doc/manual/release-notes/rl-1903.xml
@@ -220,6 +220,18 @@
      reset to the default value (<literal>false</literal>).
     </para>
    </listitem>
+   <listitem>
+      <para>
+        The <literal>services.fcgiwrap</literal> module has been converted to use
+        socket activation with <literal>systemd</literal>. You can now
+        configure the owner, group and mode of a unix socket. The service
+        won't be started as <literal>root</literal> anymore by default and the option
+        <literal>services.fcgiwrap.socketType</literal> was removed because
+        <literal>services.fcgiwrap.socketAddress</literal> now takes
+        addresses as defined in
+        <citerefentry><refentrytitle>systemd.socket</refentrytitle><manvolnum>5</manvolnum></citerefentry>.
+      </para>
+    </listitem>
   </itemizedlist>
  </section>
 
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index dc0a175d5bb8..8a05d94b538d 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -262,6 +262,7 @@ with lib;
     (mkRemovedOptionModule [ "virtualisation" "xen" "qemu" ] "You don't need this option anymore, it will work without it.")
     (mkRemovedOptionModule [ "services" "logstash" "enableWeb" ] "The web interface was removed from logstash")
     (mkRemovedOptionModule [ "boot" "zfs" "enableLegacyCrypto" ] "The corresponding package was removed from nixpkgs.")
+    (mkRemovedOptionModule [ "services" "fcgiwrap" "socketType" ] "Use services.fcgiwrap.socketAddress to specify the socket type instead.")
 
     # ZSH
     (mkRenamedOptionModule [ "programs" "zsh" "enableSyntaxHighlighting" ] [ "programs" "zsh" "syntaxHighlighting" "enable" ])
diff --git a/nixos/modules/services/web-servers/fcgiwrap.nix b/nixos/modules/services/web-servers/fcgiwrap.nix
index a64a187255a4..1b451d86489a 100644
--- a/nixos/modules/services/web-servers/fcgiwrap.nix
+++ b/nixos/modules/services/web-servers/fcgiwrap.nix
@@ -20,28 +20,44 @@ in {
         description = "Number of processes to prefork.";
       };
 
-      socketType = mkOption {
-        type = types.enum [ "unix" "tcp" "tcp6" ];
-        default = "unix";
-        description = "Socket type: 'unix', 'tcp' or 'tcp6'.";
-      };
-
       socketAddress = mkOption {
         type = types.str;
         default = "/run/fcgiwrap.sock";
         example = "1.2.3.4:5678";
-        description = "Socket address. In case of a UNIX socket, this should be its filesystem path.";
+        description = ''
+          Socket address as defined in
+          <citerefentry><refentrytitle>systemd.socket</refentrytitle><manvolnum>5</manvolnum></citerefentry>
+          for <literal>ListemStream</literal>.
+        '';
+      };
+
+      socketUser = mkOption {
+        type = types.str;
+        default = "root";
+        description = "Owner of the socket if it is defined as a Unix socket.";
+      };
+
+      socketGroup = mkOption {
+        type = types.str;
+        default = "root";
+        description = "Group of the socket if it is defined as a Unix socket.";
+      };
+
+      socketMode = mkOption {
+        type = types.str;
+        default = "0660";
+        description = "File mode of the socket if it is defined as a Unix socket.";
       };
 
       user = mkOption {
-        type = types.nullOr types.str;
-        default = null;
+        type = types.str;
+        default = "nobody";
         description = "User permissions for the socket.";
       };
 
       group = mkOption {
-        type = types.nullOr types.str;
-        default = null;
+        type = types.str;
+        default = "nogroup";
         description = "Group permissions for the socket.";
       };
     };
@@ -50,23 +66,21 @@ in {
   config = mkIf cfg.enable {
     systemd.services.fcgiwrap = {
       after = [ "nss-user-lookup.target" ];
-      wantedBy = optional (cfg.socketType != "unix") "multi-user.target";
-
       serviceConfig = {
-        ExecStart = "${pkgs.fcgiwrap}/sbin/fcgiwrap -c ${builtins.toString cfg.preforkProcesses} ${
-          if (cfg.socketType != "unix") then "-s ${cfg.socketType}:${cfg.socketAddress}" else ""
-        }";
-      } // (if cfg.user != null && cfg.group != null then {
+        ExecStart = "${pkgs.fcgiwrap}/sbin/fcgiwrap -c ${toString cfg.preforkProcesses}";
         User = cfg.user;
         Group = cfg.group;
-      } else { } );
+      };
     };
 
-    systemd.sockets = if (cfg.socketType == "unix") then {
-      fcgiwrap = {
-        wantedBy = [ "sockets.target" ];
-        socketConfig.ListenStream = cfg.socketAddress;
+    systemd.sockets.fcgiwrap = {
+      wantedBy = [ "sockets.target" ];
+      socketConfig = {
+        ListenStream = cfg.socketAddress;
+        SocketUser = cfg.socketUser;
+        SocketGroup = cfg.socketGroup;
+        SocketMode = cfg.socketMode;
       };
-    } else { };
+    };
   };
 }
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 754a8ff20b26..4d16d2fd7348 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -69,6 +69,7 @@ in
   elk = handleTestOn ["x86_64-linux"] ./elk.nix {};
   env = handleTest ./env.nix {};
   etcd = handleTestOn ["x86_64-linux"] ./etcd.nix {};
+  fcgiwrap = handleTest ./fcgiwrap.nix {};
   ferm = handleTest ./ferm.nix {};
   firefox = handleTest ./firefox.nix {};
   firewall = handleTest ./firewall.nix {};
diff --git a/nixos/tests/fcgiwrap.nix b/nixos/tests/fcgiwrap.nix
new file mode 100644
index 000000000000..936086bd731a
--- /dev/null
+++ b/nixos/tests/fcgiwrap.nix
@@ -0,0 +1,54 @@
+import ./make-test.nix ({ pkgs, lib, ... }:
+
+let
+  helloScript = pkgs.writeShellScriptBin "hello" ''
+    echo "Status: 200 OK"
+    echo
+    echo "$out says: Hello World!"
+  '';
+
+  mkServer = extraConfig: { ... }:
+    lib.mkMerge [
+      { services.fcgiwrap.enable = true;
+        services.nginx.enable = true;
+        services.nginx.commonHttpConfig = ''
+          error_log syslog:server=unix:/dev/log;
+          access_log syslog:server=unix:/dev/log;
+        '';
+        services.nginx.virtualHosts."_".locations."/".extraConfig = ''
+          fastcgi_param SCRIPT_FILENAME ${helloScript}/bin/hello;
+          fastcgi_pass  unix:/run/fcgiwrap.sock;
+        '';
+      }
+      extraConfig
+    ];
+
+in
+
+{ name = "fcgiwrap";
+  meta = with pkgs.stdenv.lib.maintainers;
+  { maintainers = [ fpletz ]; };
+
+  nodes = {
+    working = mkServer {
+      services.fcgiwrap.socketGroup = "nginx";
+    };
+
+    permissionfail = mkServer {
+      services.fcgiwrap.socketGroup = "root";
+    };
+  };
+
+  testScript = { nodes, ... }: let
+    permissionfail = nodes.permissionfail.config.system.build.toplevel;
+  in ''
+    $working->start;
+
+    $working->waitForUnit("nginx");
+    $working->waitForOpenPort("80");
+    $working->succeed("curl http://localhost/ | tee /dev/stderr | grep 'Hello World!'");
+
+    $working->succeed("${permissionfail}/bin/switch-to-configuration test");
+    $working->fail("curl -f http://localhost/");
+  '';
+})
