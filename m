From: "Raymond Gauthier" <jraygauthier@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cupsd: new option for specifying `printers.conf` declaratively.
Date: Fri, 10 Mar 2017 03:17:31 +0000
Message-ID: <23684.patch.04e08388b260@nixpkgs.nixlore.dev>
In-Reply-To: <23684@nixpkgs.nixlore.dev>
References: <23684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23684/commits/04e08388b2600964d5cde1d897521a15c622c5be
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/printing/cupsd.nix | 28 ++++++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/printing/cupsd.nix b/nixos/modules/services/printing/cupsd.nix
index 3041dccfd154..d4e6d0298b47 100644
--- a/nixos/modules/services/printing/cupsd.nix
+++ b/nixos/modules/services/printing/cupsd.nix
@@ -86,6 +86,10 @@ let
     ${cfg.extraConf}
   '';
 
+  printersFile = writeConf "printers.conf" ''
+    ${cfg.printersConf}
+  '';
+
   browsedFile = writeConf "cups-browsed.conf" cfg.browsedConf;
 
   rootdir = pkgs.buildEnv {
@@ -95,7 +99,8 @@ let
       cupsdFile
       (writeConf "client.conf" cfg.clientConf)
       (writeConf "snmp.conf" cfg.snmpConf)
-    ] ++ optional avahiEnabled browsedFile
+    ] ++ optional ( null != cfg.printersConf ) printersFile
+      ++ optional avahiEnabled browsedFile
       ++ optional cfg.gutenprint gutenprint
       ++ cfg.drivers;
     pathsToLink = [ "/etc/cups" ];
@@ -185,6 +190,17 @@ in
         '';
       };
 
+      printersConf = mkOption {
+        type = types.nullOr types.lines;
+        default = null;
+        description = ''
+          Contents of the printers configuration file of the CUPS daemon
+          (<filename>printers.conf</filename>). When left null, cups will use
+          the (<filename>/etc/cups/printers.conf</filename>) as the configuration
+          file.
+        '';
+      };
+
       clientConf = mkOption {
         type = types.lines;
         default = "";
@@ -305,6 +321,16 @@ in
                 [ -L "$i" ] && rm "$i"
               done
             fi
+
+            # A special case for `printer.conf` for which we know cups will move the declarative
+            # version of the file out of the way on common operations (e.g: printing). So the
+            # current response to this annoying situation is to systematically replace the cups
+            # version with the declaratively specified one (that is, only when `null != printersConf`).
+            if [ -e "${rootdir}/etc/cups/printers.conf" ]; then
+              ln -s --backup=simple --suffix='.O' \
+                "${rootdir}/etc/cups/printers.conf" "/var/lib/cups/printers.conf"
+            fi
+
             # Then, populate it with static files
             cd ${rootdir}/etc/cups
             for i in *; do
