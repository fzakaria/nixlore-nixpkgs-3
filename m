From: "tv@shackspace.de" <tv@shackspace.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] nixos/cupsd: use cups-files.conf
Date: Sat, 17 Jan 2015 10:39:11 +0000
Message-ID: <5811.patch.b0a2c6281ac0@nixpkgs.nixlore.dev>
In-Reply-To: <5811@nixpkgs.nixlore.dev>
References: <5811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5811/commits/b0a2c6281ac02975dc8ebe6afe8352897c93dda9
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b71f3c431556d7082b2673947e492aa762d4ff3c)
Signed-off-by: Domen Kožar <domen@dev.si>
---
 nixos/modules/services/printing/cupsd.nix | 46 +++++++++++++++++------
 1 file changed, 34 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/printing/cupsd.nix b/nixos/modules/services/printing/cupsd.nix
index 226677394943..3a9524d7c378 100644
--- a/nixos/modules/services/printing/cupsd.nix
+++ b/nixos/modules/services/printing/cupsd.nix
@@ -90,6 +90,15 @@ in
         '';
       };
 
+      cupsFilesConf = mkOption {
+        type = types.lines;
+        default = "";
+        description = ''
+          The contents of the configuration file of the CUPS daemon
+          (<filename>cups-files.conf</filename>).
+        '';
+      };
+
       extraConf = mkOption {
         type = types.lines;
         default = "";
@@ -159,6 +168,12 @@ in
       { source = pkgs.writeText "client.conf" cfg.clientConf;
         target = "cups/client.conf";
       }
+      { source = pkgs.writeText "cups-files.conf" cfg.cupsFilesConf;
+        target = "cups/cups-files.conf";
+      }
+      { source = pkgs.writeText "cupsd.conf" cfg.cupsdConf;
+        target = "cups/cupsd.conf";
+      }
     ];
 
     services.dbus.packages = [ cups ];
@@ -177,6 +192,10 @@ in
 
         path = [ cups ];
 
+        environment = {
+          CUPS_SERVERROOT = "/etc/cups";
+        };
+
         preStart =
           ''
             mkdir -m 0755 -p /etc/cups
@@ -186,7 +205,7 @@ in
           '';
 
         serviceConfig.Type = "forking";
-        serviceConfig.ExecStart = "@${cups}/sbin/cupsd cupsd -c ${pkgs.writeText "cupsd.conf" cfg.cupsdConf}";
+        serviceConfig.ExecStart = "@${cups}/sbin/cupsd cupsd -c /etc/cups/cupsd.conf";
       };
 
     services.printing.drivers =
@@ -194,27 +213,18 @@ in
         pkgs.perl pkgs.coreutils pkgs.gnused pkgs.bc pkgs.gawk pkgs.gnugrep
       ];
 
-    services.printing.cupsdConf =
+    services.printing.cupsFilesConf =
       ''
-        LogLevel info
-
         SystemGroup root wheel
 
-        ${concatMapStrings (addr: ''
-          Listen ${addr}
-        '') cfg.listenAddresses}
-        Listen /var/run/cups/cups.sock
-
         # Note: we can't use ${cups}/etc/cups as the ServerRoot, since
         # CUPS will write in the ServerRoot when e.g. adding new printers
         # through the web interface.
-        ServerRoot /etc/cups
+        #ServerRoot /etc/cups
 
         ServerBin ${bindir}/lib/cups
         DataDir ${bindir}/share/cups
 
-        SetEnv PATH ${bindir}/lib/cups/filter:${bindir}/bin:${bindir}/sbin
-
         AccessLog syslog
         ErrorLog syslog
         PageLog syslog
@@ -227,6 +237,18 @@ in
         # these programs to run as `lp' as well.
         User cups
         Group lp
+      '';
+
+    services.printing.cupsdConf =
+      ''
+        LogLevel info
+
+        ${concatMapStrings (addr: ''
+          Listen ${addr}
+        '') cfg.listenAddresses}
+        Listen /var/run/cups/cups.sock
+
+        SetEnv PATH ${bindir}/lib/cups/filter:${bindir}/bin:${bindir}/sbin
 
         Browsing On
         BrowseOrder allow,deny
