From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tor: expose control socket
Date: Sun, 03 Sep 2017 13:44:04 +0000
Message-ID: <28938.patch.ad842f338bc0@nixpkgs.nixlore.dev>
In-Reply-To: <28938@nixpkgs.nixlore.dev>
References: <28938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28938/commits/ad842f338bc062cb02668607912936a61a5ea6e4
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/tor.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/tor.nix b/nixos/modules/services/security/tor.nix
index bc79d9f2a590..501c63dd2dd8 100644
--- a/nixos/modules/services/security/tor.nix
+++ b/nixos/modules/services/security/tor.nix
@@ -18,6 +18,7 @@ let
     ''}
 
     ${optint "ControlPort" cfg.controlPort}
+    ${optionalString cfg.controlSocket.enable "ControlSocket /var/run/tor/control GroupWritable RelaxDirModeCheck"}
   ''
   # Client connection config
   + optionalString cfg.client.enable  ''
@@ -107,6 +108,17 @@ in
         '';
       };
 
+      controlSocket = {
+        enable = mkOption {
+          type = types.bool;
+          default = false;
+          description = ''
+            Wheter to enable Tor control socket. Control socket is created
+            in <literal>/var/run/tor/control</literal>
+          '';
+        };
+      };
+
       client = {
         enable = mkOption {
           type = types.bool;
@@ -583,6 +595,9 @@ in
 
         # Translated from the upstream contrib/dist/tor.service.in
         preStart = ''
+          mkdir -p /var/run/tor
+          chown tor:tor /var/run/tor
+
           install -o tor -g tor -d ${torDirectory}/onion
           ${pkgs.tor}/bin/tor -f ${torRcFile} --verify-config
         '';
@@ -607,7 +622,7 @@ in
             DevicePolicy            = "closed";
             InaccessibleDirectories = "/home";
             ReadOnlyDirectories     = "/";
-            ReadWriteDirectories    = torDirectory;
+            ReadWriteDirectories    = [torDirectory "/var/run/tor"];
             NoNewPrivileges         = "yes";
           };
       };
