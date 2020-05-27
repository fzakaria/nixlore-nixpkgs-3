From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/haproxy: Implement hitless reloads
Date: Wed, 27 May 2020 11:35:25 +0000
Message-ID: <89012.patch.c14cd8a23723@nixpkgs.nixlore.dev>
In-Reply-To: <89012@nixpkgs.nixlore.dev>
References: <89012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89012/commits/c14cd8a23723fc890710f7f3e9348f8433632ce0
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 1.8 HAProxy has had support for hitless reloads. Implement
support for this and prefer reloading over restarting the service.

For this to work properly, we need to switch the service type back to
forking, since notify sadly doesn't allow new processes to be spawned
and take over in ExecReload.
---
 nixos/modules/services/networking/haproxy.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/haproxy.nix b/nixos/modules/services/networking/haproxy.nix
index 4678829986c6..8072e893d7c3 100644
--- a/nixos/modules/services/networking/haproxy.nix
+++ b/nixos/modules/services/networking/haproxy.nix
@@ -7,6 +7,7 @@ let
     global
       # needed for hot-reload to work without dropping packets in multi-worker mode
       stats socket /run/haproxy/haproxy.sock mode 600 expose-fd listeners level user
+      pidfile /run/haproxy/haproxy.pid
 
     ${cfg.config}
   '';
@@ -63,15 +64,21 @@ with lib;
       serviceConfig = {
         User = cfg.user;
         Group = cfg.group;
-        Type = "notify";
+        Type = "forking";
+        PIDFile = "/run/haproxy/haproxy.pid";
         # when running the config test, don't be quiet so we can see what goes wrong
         ExecStartPre = "${pkgs.haproxy}/sbin/haproxy -c -f ${haproxyCfg}";
-        ExecStart = "${pkgs.haproxy}/sbin/haproxy -Ws -f ${haproxyCfg}";
+        ExecStart = "${pkgs.haproxy}/sbin/haproxy -W -D -f ${haproxyCfg}";
         Restart = "on-failure";
         RuntimeDirectory = "haproxy";
         # needed in case we bind to port < 1024
         AmbientCapabilities = "CAP_NET_BIND_SERVICE";
       };
+      reload = ''
+        ${pkgs.haproxy}/sbin/haproxy -c -f ${haproxyCfg}
+        exec ${pkgs.haproxy}/sbin/haproxy -W -D -f ${haproxyCfg} -x /run/haproxy/haproxy.sock -sf $MAINPID
+      '';
+      reloadIfChanged = true;
     };
 
     users.users = optionalAttrs (cfg.user == "haproxy") {
