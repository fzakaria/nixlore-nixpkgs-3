From: "Jorrit van der Heide" <jorrit+git@bw20.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ntfy-sh: restart on failure, bind capability only when needed
Date: Tue, 27 Oct 2026 06:25:55 +0000
Message-ID: <579553.patch.bd1b606d0801@nixpkgs.nixlore.dev>
In-Reply-To: <579553@nixpkgs.nixlore.dev>
References: <579553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579553/commits/bd1b606d08016134f0f30b488f503aba6b05a4d1
X-GitHub-Login: jorritvanderheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The unit had no Restart=, so a crashed ntfy stayed down until someone
noticed, and the notifications it exists to deliver went with it.

It also always kept CAP_NET_BIND_SERVICE (ambient and in the bounding
set), while the module's default listens on port 2586, as does the
nginx setup. Grant it only when one of ntfy's TCP listeners
(listen-http, listen-https, smtp-server-listen, metrics-listen-http,
profile-listen-http, experimental-cluster-listen) uses a port below
1024. listen-http may hold a comma-separated list, and "-" disables
it. An address whose port can't be parsed keeps the capability, as
does any setup with an environmentFile, since that can override the
listen settings. No existing setup loses it.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/modules/services/misc/ntfy-sh.nix | 39 +++++++++++++++++++++++--
 1 file changed, 37 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/ntfy-sh.nix b/nixos/modules/services/misc/ntfy-sh.nix
index 1ab23923ff84..4e5971481234 100644
--- a/nixos/modules/services/misc/ntfy-sh.nix
+++ b/nixos/modules/services/misc/ntfy-sh.nix
@@ -99,6 +99,40 @@ in
   config =
     let
       configuration = settingsFormat.generate "server.yml" cfg.settings;
+
+      # ntfy needs CAP_NET_BIND_SERVICE only to listen on a port below 1024.
+      # Keep it for an address whose port doesn't parse, and whenever an
+      # environment file is used, since that can override the listen settings.
+      listenSettings = [
+        "listen-http"
+        "listen-https"
+        "smtp-server-listen"
+        "metrics-listen-http"
+        "profile-listen-http"
+        "experimental-cluster-listen"
+      ];
+      listenAddresses = lib.concatMap (
+        name:
+        let
+          value = cfg.settings.${name} or null;
+        in
+        if value == null then
+          [ ]
+        else if lib.isString value then
+          # listen-http takes a comma-separated list, and "-" disables it.
+          lib.filter (address: address != "" && address != "-") (map lib.trim (lib.splitString "," value))
+        else
+          [ value ]
+      ) listenSettings;
+      isPrivileged =
+        address:
+        let
+          port = if lib.isString address then builtins.match ".*:([0-9]+)" address else null;
+        in
+        port == null || lib.toInt (lib.head port) < 1024;
+      capabilities = lib.optionalString (
+        cfg.environmentFile != null || lib.any isPrivileged listenAddresses
+      ) "CAP_NET_BIND_SERVICE";
     in
     lib.mkIf cfg.enable {
       # to configure access control via the cli
@@ -125,12 +159,13 @@ in
           ExecStart = "${cfg.package}/bin/ntfy serve -c ${configuration}";
           StateDirectory = "ntfy-sh";
           RuntimeDirectory = "ntfy-sh";
+          Restart = "on-failure";
 
           DynamicUser = true;
-          AmbientCapabilities = "CAP_NET_BIND_SERVICE";
+          AmbientCapabilities = capabilities;
           PrivateTmp = true;
           NoNewPrivileges = true;
-          CapabilityBoundingSet = "CAP_NET_BIND_SERVICE";
+          CapabilityBoundingSet = capabilities;
           ProtectSystem = "full";
           ProtectKernelTunables = true;
           ProtectKernelModules = true;
