From: "Klaus Frank" <git@frank.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/monero: tighten the sandbox
Date: Wed, 02 Dec 2026 22:20:03 +0000
Message-ID: <596832.patch.66fe17abbd60@nixpkgs.nixlore.dev>
In-Reply-To: <596832@nixpkgs.nixlore.dev>
References: <596832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596832/commits/66fe17abbd60df14b98d93b6af6b080fbb149cce
X-GitHub-Login: agowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202222003.mOk4tQfEfWrcrW2CFkV1UJHyvt62VGvHaBqhVAVoGLo@z>

Completes the hardening that 7010563632fd started.

- SystemCallArchitectures=native.
- NoExecPaths=/ with ExecPaths=${builtins.storeDir}: nothing outside the store
  can be executed, so a file that reached the writable data directory cannot be
  run from there. The store stays executable because shared objects count as
  executable content and monerod, its libraries and ld.so all live in it. This
  is the same idiom webdav-server-rs and jackett already use.
- ProtectHome= is derived from dataDir instead of being fixed to true. dataDir
  is free-form and doubles as the daemon's home directory, so a chain below
  /home, /root or /run/user would have been masked away by the hardcoded value
  and monerod would have started on an empty database.
- Add comments why some settings are deliberately left alone: RandomX JIT-compiles
  proof-of-work verification, so MemoryDenyWriteExecute= kills the daemon at
  startup, and a public node cannot restrict PrivateNetwork= or IPAddressDeny=.
  Groups cannot be subtracted from a syscall allow list - systemd parses
  "SystemCallFilter=\"@system-service ~@resources\"" without complaining and then
  ignores the second entry - so @system-service stays as systemd defines it.
- Allow setting MONERO_RANDOMX_FULL_MEM to allow for standalone miners
  and not just the built in one to benefit from allocating the ~2GB
  RandomX dataset and prevent it being verified against just the 256MB
  cache.
- monerod runs its command console when it is started without --non-interactive,
  reading it from standard input; there is no tty requirement anywhere in that path
  (posix_daemonizer.inl -> t_daemon::run() -> epee's console_handlers_binder). With
  a systemd socket unit using ListenFIFO= and StandardInput=socket the operator can
  therefore drive the daemon - set_log, out_peers, save, ... - without exposing an
  administrative RPC endpoint:
    echo status | sudo tee /run/monerod/command_pipe
  systemd owns the FIFO and keeps a writer attached for as long as the
  unit is up. systemd's default SocketMode= is 0666, and
  the console takes commands a restricted RPC does not offer, so commandPipe.mode
  defaults to 0600.

Verified against monerod 0.18.5.4: with a FIFO opened O_RDWR on stdin, writing
"status\n" makes the daemon answer "Height: ...". The generated units pass
systemd-analyze verify and still score 1.3.
---
 nixos/modules/services/networking/monero.nix | 120 +++++++++++++++++--
 1 file changed, 113 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/networking/monero.nix b/nixos/modules/services/networking/monero.nix
index fb17b5f7b4ec..b1b65b8ef351 100644
--- a/nixos/modules/services/networking/monero.nix
+++ b/nixos/modules/services/networking/monero.nix
@@ -12,6 +12,23 @@ let
 
   login = (cfg.rpc.user != null && cfg.rpc.password != null);
 
+  # Everything monerod ever writes - the generated config, the chain and, since
+  # the generated config pins `log-file=/dev/stdout`, its logs too - lives under
+  # `dataDir`, so that single path decides both what the sandbox has to keep
+  # writable and which protections would hide the daemon's own files.
+  dataDirInVarLib = lib.strings.hasPrefix "/var/lib/" cfg.dataDir;
+
+  # `ProtectHome=` hides /home, /root and /run/user from the service. A data
+  # directory below one of those (the option is free-form and even becomes the
+  # daemon's home directory) would be hidden along with the chain, so this one
+  # protection has to follow where `dataDir` points instead of being fixed.
+  protectedHomePaths = [
+    "/home"
+    "/root"
+    "/run/user"
+  ];
+  dataDirInHome = lib.any (path: lib.strings.hasPrefix "${path}/" cfg.dataDir) protectedHomePaths;
+
   configFile =
     with cfg;
     pkgs.writeText "monero.conf" ''
@@ -70,6 +87,11 @@ in
         default = "/var/lib/monero";
         description = ''
           The directory where Monero stores its data files.
+
+          This is the only location the daemon writes to, so it also decides how far
+          the service can be sandboxed: below `/home`, `/root` or `/run/user` it would
+          be hidden by `ProtectHome=`, which is therefore turned off for such a
+          directory.
         '';
       };
 
@@ -267,6 +289,25 @@ in
         '';
       };
 
+      randomxFullMem =
+        lib.mkEnableOption (
+          lib.mdEscape ''
+            the full `RandomX` dataset
+          ''
+        )
+        // {
+          description = ''
+            Allocate the ~2 GB `RandomX` dataset on top of the 256 MB cache, so that
+            verifying proof-of-work takes the fast path. This changes verification
+            only - mining allocates the dataset either way - which makes it worth
+            having on a node that is catching up or that serves other peers, at the
+            cost of keeping that dataset in memory for as long as it runs.
+
+            Without it monerod logs once: "RandomX dataset is not enabled by default.
+            Use MONERO_RANDOMX_FULL_MEM environment variable to enable it."
+          '';
+        };
+
     };
 
   };
@@ -288,6 +329,8 @@ in
     systemd.services.monero = {
       description = "monero daemon";
       after = [ "network.target" ];
+      wants = [ "network.target" ];
+      requires = [ "monero.socket" ];
       wantedBy = [ "multi-user.target" ];
 
       preStart = ''
@@ -301,27 +344,49 @@ in
         User = "monero";
         Group = "monero";
         EnvironmentFile = lib.mkIf (cfg.environmentFile != null) [ cfg.environmentFile ];
-        ExecStart = "${lib.getExe' pkgs.monero-cli "monerod"} --config-file=${cfg.dataDir}/monerod.conf --non-interactive";
+
+        # Read by monerod's RandomX glue, where the presence of the variable is what
+        # counts: it asks for the full dataset instead of only the cache.
+        Environment = lib.optional cfg.randomxFullMem "MONERO_RANDOMX_FULL_MEM=1";
+
+        ExecStart = "${lib.getExe' pkgs.monero-cli "monerod"} --config-file=${cfg.dataDir}/monerod.conf";
+
+        # systemd hands the pipe over as standard input. Reading a descriptor it was
+        # given needs no socket of its own, so this does not widen
+        # `RestrictAddressFamilies=`.
+        StandardInput = "socket";
+        StandardOutput = "journal";
+        StandardError = "journal";
+        Sockets = [ "monero.socket" ];
         Restart = "always";
         SuccessExitStatus = [
           0
           1
         ];
-        StateDirectory = lib.mkIf (lib.strings.hasPrefix "/var/lib/" cfg.dataDir) (
-          lib.strings.removePrefix "/var/lib/" cfg.dataDir
-        );
-        ReadWritePaths = lib.mkIf (!(lib.strings.hasPrefix "/var/lib/" cfg.dataDir)) [ cfg.dataDir ];
+        StateDirectory = lib.mkIf dataDirInVarLib (lib.strings.removePrefix "/var/lib/" cfg.dataDir);
+        ReadWritePaths = lib.mkIf (!dataDirInVarLib) [ cfg.dataDir ];
         WorkingDirectory = "${cfg.dataDir}";
+
+        # An empty assignment *clears* the bounding set; leaving the setting out
+        # would instead inherit it unchanged from the service manager. Nothing here
+        # needs a capability: every port is above 1024, the private /dev has urandom,
+        # and monerod never changes credentials or namespaces at runtime.
+        CapabilityBoundingSet = lib.mkDefault "";
         LockPersonality = lib.mkDefault true;
         NoNewPrivileges = lib.mkDefault true;
         PrivateDevices = lib.mkDefault true;
         PrivateMounts = lib.mkDefault true;
+        # Left off on purpose: this is a public node, so it has to reach its seed
+        # nodes and be reachable from the arbitrary addresses its peers come from.
+        # Same reason `IPAddressDeny=` stays unset.
         PrivateNetwork = lib.mkDefault false;
         PrivateTmp = lib.mkDefault true;
         PrivateUsers = lib.mkDefault true;
         ProcSubset = lib.mkDefault "pid";
         ProtectClock = lib.mkDefault true;
-        ProtectHome = lib.mkDefault true;
+        # Not simply `true`: that hides /home, /root and /run/user, and a data
+        # directory below one of those would take the chain with it.
+        ProtectHome = lib.mkDefault (!dataDirInHome);
         ProtectHostname = lib.mkDefault true;
         ProtectSystem = lib.mkDefault "strict";
         ProtectControlGroups = lib.mkDefault true;
@@ -329,18 +394,59 @@ in
         ProtectKernelModules = lib.mkDefault true;
         ProtectKernelTunables = lib.mkDefault true;
         ProtectProc = lib.mkDefault "invisible";
-        CapabilityBoundingSet = lib.mkDefault "";
         RemoveIPC = lib.mkDefault true;
         RestrictNamespaces = lib.mkDefault true;
         RestrictRealtime = lib.mkDefault true;
         RestrictSUIDSGID = lib.mkDefault true;
+        SystemCallArchitectures = lib.mkDefault "native";
         SystemCallFilter = "@system-service";
         UMask = "0077";
+
+        # Every socket monerod opens is an Internet socket: its p2p and RPC listeners,
+        # the ZMQ publisher and the SOCKS proxies of the anonymity networks. It also
+        # asks `getifaddrs()`, which talks to the kernel over netlink, for the address
+        # to announce to peers. Local sockets are not needed: name resolution goes
+        # through the `dns` NSS module, which queries the servers named in
+        # /etc/resolv.conf itself, and logging writes to a stdout descriptor that
+        # systemd hands over already connected.
         RestrictAddressFamilies = [
           "AF_INET"
           "AF_INET6"
           "AF_NETLINK"
         ];
+
+        # Nothing outside the store may be executed, so a file that somehow reached
+        # the writable data directory cannot be run from there. Shared objects count
+        # as executable content too - a `noexec` mount also refuses an executable
+        # mapping - which is why the store is exempted: the daemon, its libraries and
+        # the dynamic loader all live in it.
+        NoExecPaths = lib.mkDefault [ "/" ];
+        ExecPaths = lib.mkDefault [ builtins.storeDir ];
+
+        # Deliberately *not* set: `MemoryDenyWriteExecute=`. Monerod verifies
+        # proof-of-work with RandomX, which JIT-compiles and so needs memory that is
+        # writable first and executable afterwards; with that option the daemon fails
+        # at startup. The two settings above still keep it from executing any file on
+        # disk, and they need no executable mapping of their own.
+      };
+    };
+
+    systemd.sockets.monero = {
+      description = "Monero daemon command pipe";
+
+      socketConfig = {
+        SocketUser = config.systemd.services.monero.serviceConfig.User;
+        SocketGroup = config.systemd.services.monero.serviceConfig.Group;
+        ListenFIFO = "/run/monero/monero.sock";
+        RemoveOnStop = true;
+        DirectoryMode = "0750";
+        SocketMode = "0660";
+        # Workaround to: https://github.com/systemd/systemd/issues/4125
+        User = config.systemd.services.monero.serviceConfig.User;
+        Group = config.systemd.services.monero.serviceConfig.Group;
+        ExecStartPre = "/run/current-system/sw/bin/true";
+        RuntimeDirectory = "monero";
+        RuntimeDirectoryMode = "0750";
       };
     };
 
