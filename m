From: "baroncharlus" <baroncharlus@github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] networking/stubby.nix: removing unecessary capabilities flag
Date: Tue, 10 Apr 2018 01:59:27 +0000
Message-ID: <38667.patch.4cc3276fa62b@nixpkgs.nixlore.dev>
In-Reply-To: <38667@nixpkgs.nixlore.dev>
References: <38667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38667/commits/4cc3276fa62b387399b06ba396b38be0173fd3a3
X-GitHub-Login: baroncharlus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change removes the unecessary flag for toggling the capabilities
which allows the daemon to bind to low ports.
---
 nixos/modules/services/networking/stubby.nix | 18 ++----------------
 1 file changed, 2 insertions(+), 16 deletions(-)

diff --git a/nixos/modules/services/networking/stubby.nix b/nixos/modules/services/networking/stubby.nix
index c5603ac160dd..e0c84d339231 100644
--- a/nixos/modules/services/networking/stubby.nix
+++ b/nixos/modules/services/networking/stubby.nix
@@ -161,20 +161,6 @@ in
         '';
       };
 
-      enableNetBindService = mkOption {
-        default = true;
-        type = types.bool;
-        description = ''
-          This option enables or disables the "CAP_NET_BIND_SERVICE"
-          capability for the daemon process. This capability is necessary in the
-          default configuration (localhost listening on port 853), but is not 
-          necessary if the user chooses to bind to ports higher than 1024 
-          and can safely be disabled in this case for increased security. 
-          See <citerefentry><refentrytitle> capabilities</refentrytitle>
-          <manvolnum>7</manvolnum> </citerefentry> for more information.
-        '';
-      };
-
       extraConfig = mkOption {
         default = "";
         type = types.lines;
@@ -195,8 +181,8 @@ in
       wantedBy = [ "multi-user.target" ];
 
       serviceConfig = {
-        AmbientCapabilities = "${optionalString cfg.enableNetBindService "CAP_NET_BIND_SERVICE"}";
-        CapabilitiesBoundingSet = "${optionalString cfg.enableNetBindService "CAP_NET_BIND_SERVICE"}";
+        AmbientCapabilities = "CAP_NET_BIND_SERVICE";
+        CapabilitiesBoundingSet = "CAP_NET_BIND_SERVICE";
         ExecStart = "${pkgs.stubby}/bin/stubby -C ${confFile}";
         DynamicUser = true;
       };
