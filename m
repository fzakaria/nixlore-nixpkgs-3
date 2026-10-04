From: "Patrick Shaw" <mail@patrickshaw.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/etc: order rw-etc after /.rw-etc when it is a separate mount
Date: Sun, 04 Oct 2026 11:50:56 +0000
Message-ID: <570131.patch.cd29dfc6307e@nixpkgs.nixlore.dev>
In-Reply-To: <570131@nixpkgs.nixlore.dev>
References: <570131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570131/commits/cd29dfc6307e8e6196b73ec6bf125e9110112ae6
X-GitHub-Login: PatrickShaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261004115056.g63EabhQh7jwPvYDbRZmEa4y-1uzVnl5BlIWFHFoPyc@z>

With a tmpfs root, the way to persist the mutable /etc overlay is to bind
mount /.rw-etc from persistent storage with neededForBoot. rw-etc only
required /sysroot though, so nothing stopped it creating the upperdir and
running clear-etc-opaque on the underlying tmpfs, with the overlay mounted
on top of that before the bind mount appeared.

RequiresMountsFor covers every mount on the path's prefixes, so
/sysroot/.rw-etc still pulls in sysroot.mount when /.rw-etc isn't its own
mount. Also adds a separateRwEtc node to activation-etc-overlay-mutable.

Co-authored-by: player131007 <77326303+player131007@users.noreply.github.com>

Assisted-by: Rovo (Claude Opus 5.5)
---
 nixos/modules/system/etc/etc-activation.nix   |  5 +++-
 .../tests/activation/etc-overlay-mutable.nix  | 30 +++++++++++++++++++
 2 files changed, 34 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/etc/etc-activation.nix b/nixos/modules/system/etc/etc-activation.nix
index 0674cb2e9c0c..e925bb6bc906 100644
--- a/nixos/modules/system/etc/etc-activation.nix
+++ b/nixos/modules/system/etc/etc-activation.nix
@@ -136,7 +136,10 @@
               unitConfig = {
                 DefaultDependencies = false;
                 RequiresMountsFor = [
-                  "/sysroot"
+                  # /.rw-etc may be configured as a separate mount.
+                  # Without the following line, you end up with a race condition between
+                  # binding to the mountpoint or to the directory in /sysroot.
+                  "/sysroot/.rw-etc"
                   # Needed so we can clear stale opaque markers from the
                   # upperdir based on the contents of the new metadata layer
                   # before the overlay is mounted.
diff --git a/nixos/tests/activation/etc-overlay-mutable.nix b/nixos/tests/activation/etc-overlay-mutable.nix
index d2673bb6264d..57cf67d2fbb9 100644
--- a/nixos/tests/activation/etc-overlay-mutable.nix
+++ b/nixos/tests/activation/etc-overlay-mutable.nix
@@ -53,6 +53,26 @@
       };
     };
 
+  # /.rw-etc on separate mount as you'd have if tmpfs were root. Ensures mount race conditions are handled correctly
+  nodes.separateRwEtc = {
+    system.etc.overlay.enable = true;
+    system.etc.overlay.mutable = true;
+
+    virtualisation.diskImage = null;
+    virtualisation.emptyDiskImages = [
+      {
+        size = 64;
+        driveConfig.deviceExtraOpts.serial = "rw-etc";
+      }
+    ];
+    virtualisation.fileSystems."/.rw-etc" = {
+      device = "/dev/disk/by-id/virtio-rw-etc";
+      fsType = "ext4";
+      autoFormat = true;
+      neededForBoot = true;
+    };
+  };
+
   testScript = # python
     ''
       newergen = machine.succeed("realpath /run/current-system/specialisation/newer-generation/bin/switch-to-configuration").rstrip()
@@ -164,5 +184,15 @@
         machine.wait_for_unit("multi-user.target")
         machine.fail("getfattr -h -n trusted.overlay.opaque /.rw-etc/upper/pam.d")
         machine.succeed("test -e /etc/pam.d/login")
+
+      with subtest("upperdir uses the separately mounted /.rw-etc"):
+        separateRwEtc.succeed("echo -n 'some-contents' > /etc/persisted")
+        # If overlay mounted before /.rw-etc, then the upperdir will be hidden
+        # underneath the mount and this file won't appear
+        separateRwEtc.succeed("test -e /.rw-etc/upper/persisted")
+
+        separateRwEtc.shutdown()
+        separateRwEtc.start()
+        t.assertEqual(separateRwEtc.succeed("cat /etc/persisted"), "some-contents", "/etc/persisted has different contents after rebooting")
     '';
 }
