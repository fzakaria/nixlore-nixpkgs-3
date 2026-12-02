From: "Klaus Frank" <git@frank.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/monero: move rejected parts into separate PR
Date: Wed, 02 Dec 2026 22:20:04 +0000
Message-ID: <596832.patch.eb75a9408d2d@nixpkgs.nixlore.dev>
In-Reply-To: <596832@nixpkgs.nixlore.dev>
References: <596832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596832/commits/eb75a9408d2dca03e6a8808cd24183278d945e69
X-GitHub-Login: agowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202222004.9pjzdppU9plKghCdqxUO30Y3YLkURuBWuwRv9yxECXc@z>

---
 nixos/modules/services/networking/monero.nix | 42 +-------------------
 1 file changed, 1 insertion(+), 41 deletions(-)

diff --git a/nixos/modules/services/networking/monero.nix b/nixos/modules/services/networking/monero.nix
index b1b65b8ef351..f1932ae391f4 100644
--- a/nixos/modules/services/networking/monero.nix
+++ b/nixos/modules/services/networking/monero.nix
@@ -289,25 +289,6 @@ in
         '';
       };
 
-      randomxFullMem =
-        lib.mkEnableOption (
-          lib.mdEscape ''
-            the full `RandomX` dataset
-          ''
-        )
-        // {
-          description = ''
-            Allocate the ~2 GB `RandomX` dataset on top of the 256 MB cache, so that
-            verifying proof-of-work takes the fast path. This changes verification
-            only - mining allocates the dataset either way - which makes it worth
-            having on a node that is catching up or that serves other peers, at the
-            cost of keeping that dataset in memory for as long as it runs.
-
-            Without it monerod logs once: "RandomX dataset is not enabled by default.
-            Use MONERO_RANDOMX_FULL_MEM environment variable to enable it."
-          '';
-        };
-
     };
 
   };
@@ -329,8 +310,6 @@ in
     systemd.services.monero = {
       description = "monero daemon";
       after = [ "network.target" ];
-      wants = [ "network.target" ];
-      requires = [ "monero.socket" ];
       wantedBy = [ "multi-user.target" ];
 
       preStart = ''
@@ -354,7 +333,7 @@ in
         # systemd hands the pipe over as standard input. Reading a descriptor it was
         # given needs no socket of its own, so this does not widen
         # `RestrictAddressFamilies=`.
-        StandardInput = "socket";
+        StandardInput = "null";
         StandardOutput = "journal";
         StandardError = "journal";
         Sockets = [ "monero.socket" ];
@@ -431,25 +410,6 @@ in
       };
     };
 
-    systemd.sockets.monero = {
-      description = "Monero daemon command pipe";
-
-      socketConfig = {
-        SocketUser = config.systemd.services.monero.serviceConfig.User;
-        SocketGroup = config.systemd.services.monero.serviceConfig.Group;
-        ListenFIFO = "/run/monero/monero.sock";
-        RemoveOnStop = true;
-        DirectoryMode = "0750";
-        SocketMode = "0660";
-        # Workaround to: https://github.com/systemd/systemd/issues/4125
-        User = config.systemd.services.monero.serviceConfig.User;
-        Group = config.systemd.services.monero.serviceConfig.Group;
-        ExecStartPre = "/run/current-system/sw/bin/true";
-        RuntimeDirectory = "monero";
-        RuntimeDirectoryMode = "0750";
-      };
-    };
-
     assertions = lib.singleton {
       assertion = cfg.mining.enable -> cfg.mining.address != "";
       message = ''
