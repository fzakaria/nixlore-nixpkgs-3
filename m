From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nginx: Sandbox the service using systemd
Date: Wed, 01 May 2019 14:46:23 +0000
Message-ID: <60646.patch.f9c90eb1f64b@nixpkgs.nixlore.dev>
In-Reply-To: <60646@nixpkgs.nixlore.dev>
References: <60646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60646/commits/f9c90eb1f64ba39187558eaf9140229ad57bf1ed
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- nginx is not running as root anymore (Closes #56255)
- Prevents nginx from accessing the filesystem
- Enables most sandboxing options systemd offers
- Moves the state directory to /var/lib
---
 nixos/doc/manual/release-notes/rl-1909.xml    | 28 ++++++++++++
 .../services/web-servers/nginx/default.nix    | 43 +++++++++++++------
 2 files changed, 59 insertions(+), 12 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
index b16297da7ce6..53ab6ba48be2 100644
--- a/nixos/doc/manual/release-notes/rl-1909.xml
+++ b/nixos/doc/manual/release-notes/rl-1909.xml
@@ -91,6 +91,34 @@
       the module for some time and so was removed as cleanup.
     </para>
    </listitem>
+   <listitem>
+    <para>
+      The nginx web server previously started its master process as root
+      privileged, then ran worker processes as a less privileged identity. This
+      was changed to start all of nginx as a less privileged user (defined by
+      <option>services.nginx.user</option> and
+      <option>services.nginx.group</option>). As a consequence, all files that
+      are needed for nginx to run (included configuration fragments, SSL
+      certificates and keys, etc.) must now be readable by this less privileged
+      identity.
+      Additionally, systemd sandboxing is now in place to prevent nginx from writing
+      to the filesystem.
+    </para>
+   </listitem>
+   <listitem>
+    <para>
+      The option <option>services.nginx.stateDiretory</option> was changed to
+      <option>services.nginx.stateDirectoryName</option> which means the
+      nginx state directory is always under <literal>/var/lib/</literal>.
+      This also means the old state directory needs to be moved from <literal>/var/spool/nginx</literal>,
+      for example using
+      <programlisting>
+        services.nginx.preStart = ''
+          cp -r /var/spool/nginx/* /var/lib/nginx/
+        '';
+      </programlisting>
+    </para>
+   </listitem>
   </itemizedlist>
  </section>
 
diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 3a154ab75ba9..193d210311e2 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -45,7 +45,7 @@ let
   ''));
 
   configFile = pkgs.writers.writeNginxConfig "nginx.conf" ''
-    user ${cfg.user} ${cfg.group};
+    pid /run/nginx/nginx.pid;
     error_log ${cfg.logError};
     daemon off;
 
@@ -361,12 +361,7 @@ in
 
       preStart =  mkOption {
         type = types.lines;
-        default = ''
-          test -d ${cfg.stateDir}/logs || mkdir -m 750 -p ${cfg.stateDir}/logs
-          test `stat -c %a ${cfg.stateDir}` = "750" || chmod 750 ${cfg.stateDir}
-          test `stat -c %a ${cfg.stateDir}/logs` = "750" || chmod 750 ${cfg.stateDir}/logs
-          chown -R ${cfg.user}:${cfg.group} ${cfg.stateDir}
-        '';
+        default = "";
         description = "
           Shell commands executed before the service's nginx is started.
         ";
@@ -442,10 +437,10 @@ in
         ";
       };
 
-      stateDir = mkOption {
-        default = "/var/spool/nginx";
+      stateDirName = mkOption {
+        default = "nginx";
         description = "
-          Directory holding all state for nginx to run.
+          Name of the directory under /var/lib holding nginx's state.
         ";
       };
 
@@ -640,14 +635,38 @@ in
       preStart =
         ''
         ${cfg.preStart}
-        ${cfg.package}/bin/nginx -c ${configFile} -p ${cfg.stateDir} -t
+        ${cfg.package}/bin/nginx -c '${configFile}' -p '/var/lib/${cfg.stateDirName}' -t
         '';
       serviceConfig = {
-        ExecStart = "${cfg.package}/bin/nginx -c ${configFile} -p ${cfg.stateDir}";
+        ExecStart = "${cfg.package}/bin/nginx -c '${configFile}' -p '/var/lib/${cfg.stateDirName}'";
         ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
         Restart = "always";
         RestartSec = "10s";
         StartLimitInterval = "1min";
+        # User and group
+        User = cfg.user;
+        Group = cfg.group;
+        # Filesystem access
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        PrivateTmp = true;
+        PrivateDevices = true;
+        ProtectKernelTunables = true;
+        ProtectKernelModules = true;
+        ProtectControlGroups = true;
+        StateDirectory = [ "${cfg.stateDirName} ${cfg.stateDirName}/logs" ];
+        StateDirectoryMode = 750;
+        RuntimeDirectory = "nginx";
+        RuntimeDirectoryMode = 750;
+        # Capabilities
+        CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
+        AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
+        NoNewPrivileges = true;
+        # Misc.
+        LockPersonality = true;
+        RestrictRealtime = true;
+        PrivateMounts = true;
+        MemoryDenyWriteExecute = true;
       };
     };
 
