From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.systemd: only run sysctl test on x86_64
Date: Sat, 31 Aug 2019 15:39:55 +0000
Message-ID: <67837.patch.9c287c185964@nixpkgs.nixlore.dev>
In-Reply-To: <67837@nixpkgs.nixlore.dev>
References: <67837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67837/commits/9c287c185964a642237b91893e9c369a2d609d24
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it seems CONFIG_NET_SCHED isn't included in arm/aarch64 defconfig (yet?),
so this test would fail on these architectures.
---
 nixos/tests/systemd.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/tests/systemd.nix b/nixos/tests/systemd.nix
index 4b71b4d67597..503dff9f60a4 100644
--- a/nixos/tests/systemd.nix
+++ b/nixos/tests/systemd.nix
@@ -86,17 +86,17 @@ import ./make-test.nix ({ pkgs, ... }: {
       $machine->succeed('test -e /tmp/shared/shutdown-test');
     };
 
-   # Test settings from /etc/sysctl.d/50-default.conf are applied
-   subtest "systemd sysctl settings are applied", sub {
-     $machine->waitForUnit('multi-user.target');
-     $machine->succeed('sysctl net.core.default_qdisc | grep -q "fq_codel"');
-   };
-
    # Test cgroup accounting is enabled
    subtest "systemd cgroup accounting is enabled", sub {
      $machine->waitForUnit('multi-user.target');
      $machine->succeed('systemctl show testservice1.service -p IOAccounting | grep -q "yes"');
      $machine->succeed('systemctl status testservice1.service | grep -q "CPU:"');
    };
+  '' + pkgs.lib.optionalString pkgs.stdenv.isx86_64 ''
+   # Test settings from /etc/sysctl.d/50-default.conf are applied
+   subtest "systemd sysctl settings are applied", sub {
+     $machine->waitForUnit('multi-user.target');
+     $machine->succeed('sysctl net.core.default_qdisc | grep -q "fq_codel"');
+   };
   '';
 })
