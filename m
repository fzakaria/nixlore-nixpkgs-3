From: "Elias Probst" <mail@eliasprobst.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/74] nixos/restic: test `restic mount`
Date: Thu, 31 Dec 2026 04:00:49 +0000
Message-ID: <609704.patch.1dcbde5777e0@nixpkgs.nixlore.dev>
In-Reply-To: <609704@nixpkgs.nixlore.dev>
References: <609704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609704/commits/1dcbde5777e06b6b92b75d3db733ea00449db02c
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now, that #597562 added a workaround for the `fusermount` vs.
`fusermount3` issue until restic/restic#22000 pulls in a proper
upstream fix, we can also test for making sure `restic mount`
doesn't break again.
---
 nixos/tests/restic.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/nixos/tests/restic.nix b/nixos/tests/restic.nix
index 3b3ef6380722..6605cdfd26d7 100644
--- a/nixos/tests/restic.nix
+++ b/nixos/tests/restic.nix
@@ -340,6 +340,22 @@ in
         'restic-remotebackup snapshots --json | ${pkgs.jq}/bin/jq "length | . == 1"',
     )
 
+    # test that mounting the latest snapshot works
+    restic.succeed(
+      "mkdir -p /tmp/mountdir",
+      # the unit runs restic in the background, since otherwise `restic mount` wouldn't
+      # detach from the terminal
+      "systemd-run --unit=restic-mount --collect restic-rclonebackup mount /tmp/mountdir",
+    )
+
+    # unit is "active" before the repo is loaded and the mount is ready, so poll the mount instead
+    restic.wait_until_succeeds("mountpoint -q /tmp/mountdir")
+    restic.wait_until_succeeds("test -d /tmp/mountdir/snapshots")
+
+    # tear down the mount
+    restic.systemctl("stop restic-mount.service")
+    restic.wait_until_fails("mountpoint -q /tmp/mountdir")
+
     # test that the inhibit option is working
     restic.systemctl("start --no-block restic-backups-inhibit-test.service")
     restic.wait_until_succeeds(
