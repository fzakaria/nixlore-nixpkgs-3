From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/minecraft-server: add fifo controll and stop warning
Date: Tue, 11 Aug 2020 00:43:11 +0000
Message-ID: <88432.c671659593@nixpkgs.nixlore.dev>
In-Reply-To: <88432@nixpkgs.nixlore.dev>
References: <88432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88432#issuecomment-671659593
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't really happy with the current solution, so I tried some alternate approaches, and I found one that works quite well: Instead of having systemd create the socket, let the minecraft service itself create it (and destroy it), then we don't need to deal with socket unit weirdness. And then just pipe the socket to the minecraft command. Here's the diff:
```diff
diff --git a/nixos/modules/services/games/minecraft-server.nix b/nixos/modules/services/games/minecraft-server.nix
index c097e50b3e3..1f87557b630 100644
--- a/nixos/modules/services/games/minecraft-server.nix
+++ b/nixos/modules/services/games/minecraft-server.nix
@@ -161,6 +161,7 @@ in {
 
       standardInputFifo = mkOption {
         type = types.str;
+        readOnly = true;
         default = "/run/minecraft/stdin";
         description = ''
           The path to a FIFO for sending commands to standard input of the
@@ -205,18 +206,24 @@ in {
       description   = "Minecraft Server Service";
       wantedBy      = [ "multi-user.target" ];
       after         = [ "network.target" ];
-      requires = [ "minecraft-server.socket" ];
 
       serviceConfig = {
-        ExecStart = "${cfg.package}/bin/minecraft-server ${cfg.jvmOpts}";
         Restart = "always";
         User = "minecraft";
+        # Allow group to write to created files
+        UMask = "0002";
         WorkingDirectory = cfg.dataDir;
-        StandardInput = "socket";
+        RuntimeDirectory = "minecraft";
         StandardOutput = mkDefault "journal";
       };
 
+      script = ''
+        ${cfg.package}/bin/minecraft-server ${cfg.jvmOpts} <>${cfg.standardInputFifo}
+      '';
+
       preStart = ''
+        mkfifo ${cfg.standardInputFifo}
+
         ln -sf ${eulaFile} eula.txt
       '' + (if cfg.declarative then ''
 
@@ -245,25 +252,13 @@ in {
         fi
       '');
 
-      preStop = let 
+      preStop = let
         script = pkgs.writeShellScript "minecraft-stop-commands" cfg.stopCommands;
       in optionalString (cfg.stopCommands != null) ''
         ${script} > ${cfg.standardInputFifo}
       '';
     };
 
-    systemd.sockets.minecraft-server = {
-      description = "Minecraft stdin fifo file";
-      socketConfig = {
-        ListenFIFO = cfg.standardInputFifo;
-        SocketUser = "minecraft";
-        SocketGroup = "minecraft";
-        SocketMode = "0660";
-      };
-      #wantedBy = [ "sockets.target" ];
-
-    };
-
     networking.firewall = mkIf cfg.openFirewall (if cfg.declarative then {
       allowedUDPPorts = [ serverPort ];
       allowedTCPPorts = [ serverPort ]
```
Notes:
- `readOnly` because I used `RuntimeDirectory` which automatically creates `/run/minecraft` and the `/run` prefix can't be changed.
- `RuntimeDirectory` automatically removes `/run/minecraft` after the service is stopped, so no need to clean anything up manually
- `UMask = "0002"` so that the socket can be written to by the group
- `<>${cfg.standardInputFifo}` is a bit of an odd bash incantation that pipes the fifo to the commands stdin without closing the fifo after the first line
