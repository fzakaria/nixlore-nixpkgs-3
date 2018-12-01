From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/tests: kill chrony hack in cockroachdb test
Date: Sat, 01 Dec 2018 19:47:56 +0000
Message-ID: <51338.patch.bf8e97ec9bc6@nixpkgs.nixlore.dev>
In-Reply-To: <51338@nixpkgs.nixlore.dev>
References: <51338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51338/commits/bf8e97ec9bc613b37b9f4b94277d19bb1ece66d3
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that time-sync.target correctly triggers on the NTP daemon
performing its first major adjustment after boot(rather than simply
starting the daemon process), we can remove this hack in the test that
required specific knowledge of Chrony as the NTP daemon, to be injected
into CockroachDB's startup logic.

(Note that we still continue to use Chrony anyway, since it's the only
NTP daemon that can synchronize against PTP clocks on Linux. However,
the real result is that CockroachDB will work properly now for users,
regardless of their chosen daemon.)

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 nixos/tests/cockroachdb.nix | 18 +++---------------
 1 file changed, 3 insertions(+), 15 deletions(-)

diff --git a/nixos/tests/cockroachdb.nix b/nixos/tests/cockroachdb.nix
index 496283fddc7b..8d6b09c1f84b 100644
--- a/nixos/tests/cockroachdb.nix
+++ b/nixos/tests/cockroachdb.nix
@@ -72,27 +72,15 @@ let
         makestep 0.1 3
       '';
 
-      # Enable CockroachDB. In order to ensure that Chrony has performed its
-      # first synchronization at boot-time (which may take ~10 seconds) before
-      # starting CockroachDB, we block the ExecStartPre directive using the
-      # 'waitsync' command. This ensures Cockroach doesn't have its system time
-      # leap forward out of nowhere during startup/execution.
-      #
-      # Note that the default threshold for NTP-based skew in CockroachDB is
-      # ~500ms by default, so making sure it's started *after* accurate time
-      # synchronization is extremely important.
+      # Enable CockroachDB. Note that Cockroach will not start until
+      # time-sync.target is active, which will require Chrony to perform its
+      # first full synchronization.
       services.cockroachdb.enable = true;
       services.cockroachdb.insecure = true;
       services.cockroachdb.openPorts = true;
       services.cockroachdb.locality = locality;
       services.cockroachdb.listen.address = myAddr;
       services.cockroachdb.join = lib.mkIf (joinNode != null) joinNode;
-
-      # Hold startup until Chrony has performed its first measurement (which
-      # will probably result in a full timeskip, thanks to makestep)
-      systemd.services.cockroachdb.preStart = ''
-        ${pkgs.chrony}/bin/chronyc waitsync
-      '';
     };
 
 in import ./make-test.nix ({ pkgs, ...} : {
