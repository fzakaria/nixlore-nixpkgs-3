From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [wip] telnetd: init module
Date: Mon, 14 May 2018 09:52:52 +0000
Message-ID: <40160.c388761352@nixpkgs.nixlore.dev>
In-Reply-To: <40160@nixpkgs.nixlore.dev>
References: <40160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40160#issuecomment-388761352
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem was that telnetd was forking:

Either use Type=forking or pass the -F flag to telnetd:


```diff
diff --git a/nixos/modules/services/web-servers/telnet.nix b/nixos/modules/services/web-servers/telnet.nix
index ce21c480794..7fc527e42c9 100644
--- a/nixos/modules/services/web-servers/telnet.nix
+++ b/nixos/modules/services/web-servers/telnet.nix
@@ -4,11 +4,7 @@ with lib;
 
 let
   cfg = config.services.telnet;
-
-  user = "telnetd";
-in
-{
-
+in {
   options.services.telnet = {
 
     enable = mkOption {
@@ -42,34 +38,24 @@ in
     networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.port ];
 
     users.extraUsers = singleton {
-      name = user;
+      name = "telnetd";
       group = "telnetd";
       description = "Telnet daemon";
     };
 
-    # users.extraGroups = singleton {
-    #   name = "telnetd";
-    # };
+    users.extraGroups = singleton {
+      name = "telnetd";
+    };
 
     systemd.services.telnetd = {
       description = "Telnet server";
       wantedBy = [ "multi-user.target" ];
 
-      # binds by default to ipv6 ?
-      # script = "${pkgs.busybox}/bin/telnetd -p ${toString cfg.port} -b 127.0.0.1";
-
       serviceConfig = {
-        # defaults to ipv6 otherwise ?
-        ExecStart="${pkgs.busybox}/bin/telnetd -p ${toString cfg.port} -b 127.0.0.1";
-        User = user;
+        ExecStart="${pkgs.busybox}/bin/telnetd -p ${toString cfg.port} -F";
+        User = "telnetd";
         Group = "telnetd";
-        AmbientCapabilities="CAP_NET_BIND_SERVICE";
-        CapabilityBoundingSet = "CAP_NET_BIND_SERVICE=+eip";
-        # RuntimeDirectory = [ "telnetd" ];
-        Restart = "always";
-        RestartSec = "500ms";
-        # StartLimitInterval = 86400;
-        StartLimitBurst = 5;
+        AmbientCapabilities = "cap_net_bind_service";
       };
     };
   };
```

However I still cannot login.
