From: "Christian Kauhaus" <kc@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] Clean up various activation scripts
Date: Tue, 26 Apr 2016 09:00:33 +0000
Message-ID: <14995.patch.c0987a57d756@nixpkgs.nixlore.dev>
In-Reply-To: <14995@nixpkgs.nixlore.dev>
References: <14995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14995/commits/c0987a57d756dfc9bb5ff40e285f716754c1d222
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flyingcircus/platform/ssl/certificate.nix | 10 ++-------
 nixos/modules/flyingcircus/roles/mysql.nix    |  1 -
 nixos/modules/flyingcircus/roles/nginx.nix    | 22 +++++--------------
 3 files changed, 8 insertions(+), 25 deletions(-)

diff --git a/nixos/modules/flyingcircus/platform/ssl/certificate.nix b/nixos/modules/flyingcircus/platform/ssl/certificate.nix
index eaf42f857392..736e6b8c4be0 100644
--- a/nixos/modules/flyingcircus/platform/ssl/certificate.nix
+++ b/nixos/modules/flyingcircus/platform/ssl/certificate.nix
@@ -16,11 +16,8 @@ with lib;
   };
 
   config = {
-
      system.activationScripts = {
-        fc_ssl_certificates = {
-          deps = [];
-          text = ''
+        fc_ssl_certificates = ''
           export OPENSSL_CNF=${./openssl.cnf}
           for host in ${toString config.flyingcircus.ssl.certificates}; do
             if [ -e /etc/ssl/$host.crt ]; then continue; fi
@@ -28,11 +25,8 @@ with lib;
               -new -nodes -newkey rsa:4096 -keyout /etc/ssl/$host.key \
               -x509 -days 999 -subj "/CN=$host" -out /etc/ssl/$host.crt
           done
-          '';
-        };
-
+        '';
      };
-
   };
 
 }
diff --git a/nixos/modules/flyingcircus/roles/mysql.nix b/nixos/modules/flyingcircus/roles/mysql.nix
index c8ec8907db77..681431c41ceb 100644
--- a/nixos/modules/flyingcircus/roles/mysql.nix
+++ b/nixos/modules/flyingcircus/roles/mysql.nix
@@ -186,7 +186,6 @@ in
             password = ''${pw}
             __EOT__
             fi
-
           '';
 
         systemd.services.mysql-maintenance = {
diff --git a/nixos/modules/flyingcircus/roles/nginx.nix b/nixos/modules/flyingcircus/roles/nginx.nix
index 0d3fb96ea91f..0a8d1331f04e 100644
--- a/nixos/modules/flyingcircus/roles/nginx.nix
+++ b/nixos/modules/flyingcircus/roles/nginx.nix
@@ -125,26 +125,17 @@ in
         # XXX only on FE!
         networking.firewall.allowedTCPPorts = [ 80 443 ];
 
-        system.activationScripts = {
-            nginx = {
-                deps = [];
-                text = ''
-                mkdir -p /var/log/nginx
-                '';
-            };
-        };
+        system.activationScripts.nginx = ''
+            install -d -o ${toString config.ids.uids.nginx} /var/log/nginx
+        '';
 
         jobs.fcio-stubs-nginx = mkIf config.flyingcircus.compat.gentoo.enable {
             description = "Create FC IO stubs for nginx";
             task = true;
-
             startOn = "started networking";
-
-            script =
-                ''
-                    install -d -o vagrant /etc/nginx/local
-                    install -d -o nginx /var/log/nginx
-                '';
+            script = ''
+              install -d -o vagrant /etc/nginx/local
+            '';
         };
 
 
@@ -178,6 +169,5 @@ in
               '';
           }
         else {};
-
     };
 }
