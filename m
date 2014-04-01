From: "Chris Farmiloe" <chrisfarms@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add options for enabling libvirtd TLS connection and installing client/server certificates
Date: Tue, 01 Apr 2014 10:35:38 +0000
Message-ID: <2092.patch.38354bddaa6f@nixpkgs.nixlore.dev>
In-Reply-To: <2092@nixpkgs.nixlore.dev>
References: <2092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2092/commits/38354bddaa6f08fc77211f4dc71ea710d57dd762
X-GitHub-Login: chrisfarms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/libvirtd.nix | 84 ++++++++++++++++++++++-
 1 file changed, 81 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
index 583b09192e33..0935a43f4c12 100644
--- a/nixos/modules/virtualisation/libvirtd.nix
+++ b/nixos/modules/virtualisation/libvirtd.nix
@@ -7,11 +7,21 @@ with pkgs.lib;
 let
 
   cfg = config.virtualisation.libvirtd;
+
+  listenArgs = if cfg.listen then "--listen" else "";
+  
+  caFile = if cfg.authorityCert != "" then pkgs.writeText "cacert.pem" cfg.authorityCert else "";
+  certFile = if cfg.serverCert != "" then pkgs.writeText "servercert.pem" cfg.serverCert else "";
+  keyFile = if cfg.serverKey != "" then pkgs.writeText "serverkey.pem" cfg.serverKey else "";
+
   configFile = pkgs.writeText "libvirtd.conf" ''
     unix_sock_group = "libvirtd"
     unix_sock_rw_perms = "0770"
     auth_unix_ro = "none"
     auth_unix_rw = "none"
+    ca_file = "${caFile}"
+    key_file = "${keyFile}"
+    cert_file = "${certFile}"
     ${cfg.extraConfig}
   '';
 
@@ -53,6 +63,61 @@ in
           '';
       };
 
+    virtualisation.libvirtd.listen =
+      mkOption {
+        default = false;
+        description =
+          ''
+            Start libvirtd with the listen_tls option.
+            Note: requires that you also set caPem, keyPem, certPem 
+          '';
+      };
+
+    virtualisation.libvirtd.authorityCert =
+      mkOption {
+        default = "";
+        description =
+          ''
+            Set the trusted CA certificate in pem format. 
+          '';
+      };
+
+    virtualisation.libvirtd.serverCert =
+      mkOption {
+        default = "";
+        description =
+          ''
+            Set the server's certificate signed by the CA.
+          '';
+      };
+
+    virtualisation.libvirtd.serverKey =
+      mkOption {
+        default = "";
+        description =
+          ''
+            Set the server's private key.
+          '';
+      };
+
+    virtualisation.libvirtd.clientCert =
+      mkOption {
+        default = "";
+        description =
+          ''
+            Set the client's certificate signed by the CA.
+          '';
+      };
+
+    virtualisation.libvirtd.clientKey =
+      mkOption {
+        default = "";
+        description =
+          ''
+            Set the client's private key.
+          '';
+      };
+
   };
 
 
@@ -70,7 +135,7 @@ in
       { description = "Libvirt Virtual Machine Management Daemon";
 
         wantedBy = [ "multi-user.target" ];
-        after = [ "systemd-udev-settle.service" ];
+        after = [ "systemd-udev-settle.service" "syslog.target" "network.target"];
 
         path =
           [ pkgs.bridge_utils pkgs.dmidecode pkgs.dnsmasq
@@ -117,8 +182,7 @@ in
             done
           ''; # */
 
-        serviceConfig.ExecStart = ''@${pkgs.libvirt}/sbin/libvirtd libvirtd --config "${configFile}" --daemon --verbose'';
-        serviceConfig.Type = "forking";
+        serviceConfig.ExecStart = ''@${pkgs.libvirt}/sbin/libvirtd libvirtd --config "${configFile}" --verbose ${listenArgs}'';
         serviceConfig.KillMode = "process"; # when stopping, leave the VMs alone
 
         # Wait until libvirtd is ready to accept requests.
@@ -157,6 +221,20 @@ in
 
     users.extraGroups.libvirtd.gid = config.ids.gids.libvirtd;
 
+    environment.etc = []
+      ++ optional (caFile != "") {
+        target = "pki/CA/cacert.pem";
+        source = caFile;
+      }
+      ++ optional (cfg.clientCert != "") {
+        target = "pki/libvirt/clientcert.pem";
+        text = cfg.clientCert;
+      }
+      ++ optional (cfg.clientKey != "") {
+        target = "pki/libvirt/private/clientkey.pem";
+        text = cfg.clientKey;
+      };
+
   };
 
 }
