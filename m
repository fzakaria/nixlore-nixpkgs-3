From: "Merrkry" <merrkry@tsubasa.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/snapper: report the path when a subvolume check fails
Date: Fri, 27 Dec 2024 00:34:49 +0000
Message-ID: <368449.patch.9674eca445d9@nixpkgs.nixlore.dev>
In-Reply-To: <368449@nixpkgs.nixlore.dev>
References: <368449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368449/commits/9674eca445d94522ed5f2dcdce0833f774e5604b
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6.3-astra)
---
 nixos/modules/services/misc/snapper.nix | 14 +++++++++++---
 nixos/tests/snapper.nix                 | 10 ++++++++++
 2 files changed, 21 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/snapper.nix b/nixos/modules/services/misc/snapper.nix
index e1e4c2864013..4cccdf32bf7b 100644
--- a/nixos/modules/services/misc/snapper.nix
+++ b/nixos/modules/services/misc/snapper.nix
@@ -296,12 +296,20 @@ in
         };
         path = [ pkgs.btrfs-progs ];
         script = ''
-          btrfs subvolume show . >/dev/null
+          if ! btrfs subvolume show . >/dev/null; then
+            echo "Snapper requires the configured SUBVOLUME '$PWD' to be a Btrfs subvolume." >&2
+            exit 1
+          fi
+
+          snapshots="''${PWD%/}/.snapshots"
           if [[ -L .snapshots ]]; then
-            echo "Refusing to follow symlink $PWD/.snapshots" >&2
+            echo "Refusing to follow symlink $snapshots" >&2
             exit 1
           elif [[ -e .snapshots ]]; then
-            btrfs subvolume show .snapshots >/dev/null
+            if ! btrfs subvolume show .snapshots >/dev/null; then
+              echo "Snapper requires '$snapshots' to be a Btrfs subvolume." >&2
+              exit 1
+            fi
           else
             btrfs subvolume create .snapshots
           fi
diff --git a/nixos/tests/snapper.nix b/nixos/tests/snapper.nix
index cd313831a816..f8ebf2672348 100644
--- a/nixos/tests/snapper.nix
+++ b/nixos/tests/snapper.nix
@@ -64,6 +64,16 @@
         machine.succeed("systemctl is-active snapper-setup@home.service")
         assert machine.succeed("getfacl -p /home/.snapshots") == acl
 
+    with subtest("Report which path is not a Btrfs subvolume"):
+        machine.succeed("mkdir /home/plain")
+        machine.succeed("btrfs subvolume create /home/nested && mkdir /home/nested/.snapshots")
+        for name, path in [("plain", "/home/plain"), ("nested", "/home/nested/.snapshots")]:
+            unit = f"snapper-setup@home-{name}.service"
+            machine.fail(f"systemctl start {unit}")
+            output = machine.succeed(f"journalctl -o cat _SYSTEMD_UNIT={unit}")
+            assert path in output, output
+            machine.succeed(f"systemctl reset-failed {unit}")
+
     with subtest("Snapshot a Btrfs root on first boot"):
         btrfsroot.wait_for_unit("multi-user.target")
         btrfsroot.succeed("btrfs subvolume show /.snapshots/1/snapshot")
