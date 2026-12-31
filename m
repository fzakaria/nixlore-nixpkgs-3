From: "Dmitry Alekhine" <dmfr2021y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.grokmirror: init
Date: Thu, 31 Dec 2026 01:03:12 +0000
Message-ID: <609662.patch.acbf1e54b98d@nixpkgs.nixlore.dev>
In-Reply-To: <609662@nixpkgs.nixlore.dev>
References: <609662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609662/commits/acbf1e54b98dfa8884595685b6a4ba7411a8278e
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Dmitry Alekhine <dmfr2021y@gmail.com>
---
 nixos/tests/all-tests.nix  |   1 +
 nixos/tests/grokmirror.nix | 174 +++++++++++++++++++++++++++++++++++++
 2 files changed, 175 insertions(+)
 create mode 100644 nixos/tests/grokmirror.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 3604c732256e..a74a66663c64 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -823,6 +823,7 @@ in
   grimmory = runTest ./grimmory.nix;
   grist = runTest ./grist.nix;
   grocy = runTest ./grocy.nix;
+  grokmirror = runTest ./grokmirror.nix;
   grow-partition = runTest ./grow-partition.nix;
   grub = {
     basic = runTest ./grub/basic.nix;
diff --git a/nixos/tests/grokmirror.nix b/nixos/tests/grokmirror.nix
new file mode 100644
index 000000000000..a63408abde9c
--- /dev/null
+++ b/nixos/tests/grokmirror.nix
@@ -0,0 +1,174 @@
+{ pkgs, ... }:
+
+{
+  name = "grokmirror";
+
+  meta.maintainers = with pkgs.lib.maintainers; [
+    dmfrpro
+    maxmosk
+  ];
+
+  nodes.machine = {
+    environment.systemPackages = [
+      pkgs.git
+      pkgs.grokmirror
+      pkgs.socat
+    ];
+
+    services.grokmirror = {
+      enable = true;
+      instances.test = {
+        fsck.extraArgs = [ "--force" ];
+        settings = {
+          remote = {
+            site = "file:///srv/grokmirror-origin";
+            manifest = "file:///srv/grokmirror-origin/manifest.js.gz";
+          };
+          pull = {
+            refresh = 600;
+            include = [
+              "/repo.git"
+              "/fork.git"
+            ];
+            purge = false;
+            projectslist = "/var/lib/grokmirror/test/projects.list";
+            socket = "/var/lib/grokmirror/test/.updater.socket";
+          };
+        };
+      };
+      instances.home = {
+        stateDir = "/home/grokmirror-home";
+        fsck.enable = false;
+        settings = {
+          remote = {
+            site = "file:///srv/grokmirror-origin";
+            manifest = "file:///srv/grokmirror-origin/manifest.js.gz";
+          };
+          pull = {
+            refresh = 600;
+            include = [ "/fork.git" ];
+            purge = false;
+          };
+        };
+      };
+    };
+
+    systemd.services.grokmirror-origin = {
+      description = "Create a Grokmirror test origin";
+      wantedBy = [ "multi-user.target" ];
+      path = [
+        pkgs.git
+        pkgs.grokmirror
+      ];
+      serviceConfig = {
+        Type = "oneshot";
+        RemainAfterExit = true;
+      };
+      script = ''
+        set -euo pipefail
+
+        install -d /srv/grokmirror-origin /tmp/grokmirror-origin-work
+        git init --initial-branch=main /tmp/grokmirror-origin-work
+        git -C /tmp/grokmirror-origin-work config user.name "Grokmirror Test"
+        git -C /tmp/grokmirror-origin-work config user.email grokmirror@example.test
+        echo initial > /tmp/grokmirror-origin-work/README.md
+        git -C /tmp/grokmirror-origin-work add README.md
+        git -C /tmp/grokmirror-origin-work commit -m "Initial commit"
+
+        git init --bare --initial-branch=main /srv/grokmirror-origin/repo.git
+        git -C /tmp/grokmirror-origin-work push /srv/grokmirror-origin/repo.git main
+
+        git clone /srv/grokmirror-origin/repo.git /tmp/grokmirror-origin-fork-work
+        git -C /tmp/grokmirror-origin-fork-work config user.name "Grokmirror Test"
+        git -C /tmp/grokmirror-origin-fork-work config user.email grokmirror@example.test
+        echo fork > /tmp/grokmirror-origin-fork-work/FORK.md
+        git -C /tmp/grokmirror-origin-fork-work add FORK.md
+        git -C /tmp/grokmirror-origin-fork-work commit -m "Fork commit"
+        git clone --bare /tmp/grokmirror-origin-fork-work /srv/grokmirror-origin/fork.git
+
+        grok-manifest \
+          --manifest /srv/grokmirror-origin/manifest.js.gz \
+          --toplevel /srv/grokmirror-origin \
+          --pretty
+      '';
+    };
+
+    systemd.services."grok-pull@test" = {
+      requires = [ "grokmirror-origin.service" ];
+      after = [ "grokmirror-origin.service" ];
+    };
+
+    systemd.services."grok-pull@home" = {
+      requires = [ "grokmirror-origin.service" ];
+      after = [ "grokmirror-origin.service" ];
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("grokmirror-origin.service")
+    machine.wait_for_unit("grok-pull@test.service")
+    machine.wait_for_unit("grok-pull@home.service")
+
+    with subtest("mirror repositories from the origin manifest"):
+        machine.wait_until_succeeds(
+            "for repo in repo.git fork.git; do "
+            "runuser -u grokmirror -- git --git-dir=/var/lib/grokmirror/test/$repo "
+            "rev-parse --verify refs/heads/main || exit 1; done",
+            timeout=30,
+        )
+        machine.wait_until_succeeds(
+            "runuser -u grokmirror -- git --git-dir=/home/grokmirror-home/fork.git "
+            "rev-parse --verify refs/heads/main",
+            timeout=30,
+        )
+        machine.wait_until_succeeds(
+            "test -s /var/lib/grokmirror/test/projects.list",
+            timeout=30,
+        )
+        machine.succeed(
+            "runuser -u grokmirror -- git --git-dir=/var/lib/grokmirror/test/repo.git "
+            "log -1 --format=%s | grep -qx 'Initial commit'",
+            "runuser -u grokmirror -- git --git-dir=/var/lib/grokmirror/test/fork.git "
+            "log -1 --format=%s | grep -qx 'Fork commit'",
+            "grep -Fxq repo.git /var/lib/grokmirror/test/projects.list",
+            "grep -Fxq fork.git /var/lib/grokmirror/test/projects.list",
+        )
+
+    with subtest("run repository maintenance and set up object storage"):
+        machine.wait_for_unit("grok-fsck@test.timer")
+        machine.fail("systemctl cat grok-fsck@home.timer")
+        machine.succeed("systemctl start grok-fsck@test.service")
+        machine.succeed(
+            "grep -A 1 '\"/var/lib/grokmirror/test/repo.git\": {' "
+            "/var/lib/grokmirror/test/fsck.status.js | "
+            "grep -Eq '\"lastcheck\": \"[0-9]{4}-'",
+            "for repo in repo.git fork.git; do "
+            "grep -Eq '^/var/lib/grokmirror/test/objstore/.+/objects$' "
+            "/var/lib/grokmirror/test/$repo/objects/info/alternates || exit 1; done",
+            "find /var/lib/grokmirror/test/objstore -name grokmirror.objstore | grep -q .",
+        )
+
+    with subtest("fetch new commits after a socket notification"):
+        machine.wait_until_succeeds(
+            "test -S /var/lib/grokmirror/test/.updater.socket",
+            timeout=30,
+        )
+        machine.succeed(
+            "git clone /srv/grokmirror-origin/repo.git /tmp/grokmirror-update",
+            "git -C /tmp/grokmirror-update config user.name 'Grokmirror Test'",
+            "git -C /tmp/grokmirror-update config user.email grokmirror@example.test",
+            "echo updated >> /tmp/grokmirror-update/README.md",
+            "git -C /tmp/grokmirror-update add README.md",
+            "git -C /tmp/grokmirror-update commit -m 'Update README'",
+            "git -C /tmp/grokmirror-update push",
+            "grok-manifest --manifest /srv/grokmirror-origin/manifest.js.gz "
+            "--toplevel /srv/grokmirror-origin --use-now /srv/grokmirror-origin/repo.git",
+            "echo /repo.git | socat - UNIX-CONNECT:/var/lib/grokmirror/test/.updater.socket",
+        )
+        machine.wait_until_succeeds(
+            "runuser -u grokmirror -- git --git-dir=/var/lib/grokmirror/test/repo.git "
+            "log -1 --format=%s | grep -qx 'Update README'",
+            timeout=30,
+        )
+  '';
+}
