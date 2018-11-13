From: "Florian Jacob" <projects+git@florianjacob.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/murmur: log to systemd journal instead of /var/log/murmur/murmurd.log. Achieved by having systemd run the daemon in foreground instead of letting it fork to background.
Date: Tue, 13 Nov 2018 22:30:31 +0000
Message-ID: <50333.patch.3bb11d81bae0@nixpkgs.nixlore.dev>
In-Reply-To: <50333@nixpkgs.nixlore.dev>
References: <50333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50333/commits/3bb11d81bae02a500d143ffc25f9ebcfd08cb04f
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-1903.xml   |  9 +++++++
 nixos/modules/services/networking/murmur.nix | 27 ++++++++++----------
 2 files changed, 23 insertions(+), 13 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-1903.xml b/nixos/doc/manual/release-notes/rl-1903.xml
index dafd62e8779b..9938f91f144f 100644
--- a/nixos/doc/manual/release-notes/rl-1903.xml
+++ b/nixos/doc/manual/release-notes/rl-1903.xml
@@ -205,6 +205,15 @@
       these changes. Please review http://lucene.apache.org/solr/ carefully before upgrading.
     </para>
    </listitem>
+   <listitem>
+    <para>
+     The <option>services.murmur</option> now logs to the systemd journal
+     instead of <filename>/var/log/murmur/murmurd.log</filename>.
+     This is achieved by having systemd run the daemon in foreground
+     instead of letting it fork to the background.
+     Therefore, the <option>services.murmur.pidfile</option> is now deprecated.
+    </para>
+   </listitem>
    <listitem>
     <para>
      Package <literal>ckb</literal> is renamed to <literal>ckb-next</literal>,
diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
index a6e90feff7ea..693189493045 100644
--- a/nixos/modules/services/networking/murmur.nix
+++ b/nixos/modules/services/networking/murmur.nix
@@ -12,8 +12,9 @@ let
     autobanTimeframe=${toString cfg.autobanTimeframe}
     autobanTime=${toString cfg.autobanTime}
 
-    logfile=/var/log/murmur/murmurd.log
-    pidfile=${cfg.pidfile}
+    # setting the logfile to blank makes murmur log on its stdout,
+    # and therefore to journald.
+    logfile=
 
     welcometext="${cfg.welcometext}"
     port=${toString cfg.port}
@@ -79,9 +80,9 @@ in
       };
 
       pidfile = mkOption {
-        type = types.path;
-        default = "/run/murmur/murmurd.pid";
-        description = "Path to PID file for Murmur daemon.";
+        type = types.nullOr types.path;
+        default = null;
+        visible = false;
       };
 
       welcometext = mkOption {
@@ -238,6 +239,12 @@ in
   };
 
   config = mkIf cfg.enable {
+    warnings = optional (cfg.pidfile != null) ''
+      config.services.murmur.pidfile is deprecated.
+      As the service does now run the daemon in foreground intead of letting it fork to the background,
+      the file is not required anymore.
+    '';
+
     users.users.murmur = {
       description     = "Murmur Service user";
       home            = "/var/lib/murmur";
@@ -251,19 +258,13 @@ in
       after       = [ "network-online.target "];
 
       serviceConfig = {
-        Type      = "forking";
+        Type      = "simple";
         RuntimeDirectory = "murmur";
-        PIDFile   = cfg.pidfile;
         Restart   = "always";
         User      = "murmur";
-        ExecStart = "${pkgs.murmur}/bin/murmurd -ini ${configFile}";
+        ExecStart = "${pkgs.murmur}/bin/murmurd -ini ${configFile} -fg";
         PermissionsStartOnly = true;
       };
-
-      preStart = ''
-        mkdir -p /var/log/murmur
-        chown -R murmur /var/log/murmur
-      '';
     };
   };
 }
