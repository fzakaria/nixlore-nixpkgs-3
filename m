From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.misc: fix blkio sub-test with newer kernels
Date: Sun, 02 Feb 2020 02:01:34 +0000
Message-ID: <79064.patch.1af60850c57d@nixpkgs.nixlore.dev>
In-Reply-To: <79064@nixpkgs.nixlore.dev>
References: <79064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79064/commits/1af60850c57d7ef5fb356f257319c5a37799eab9
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The blkio.sectors file is no longer provided; by quick search:
https://issues.apache.org/jira/browse/MESOS-9848
so hopefully it's sufficient to test existence of this other file:
https://www.kernel.org/doc/html/v5.4/admin-guide/cgroup-v1/blkio-controller.html#common-files-among-various-policies

Originally this sub-test was added in 58e40f84.
---
 nixos/tests/misc.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/misc.nix b/nixos/tests/misc.nix
index ac26e0e4e403..17260ce64067 100644
--- a/nixos/tests/misc.nix
+++ b/nixos/tests/misc.nix
@@ -77,7 +77,7 @@ import ./make-test-python.nix ({ pkgs, ...} : rec {
           machine.succeed('[ -x "$(cat /proc/sys/kernel/poweroff_cmd)" ]')
 
       with subtest("whether the blkio controller is properly enabled"):
-          machine.succeed('[ -n "$(cat /sys/fs/cgroup/blkio/blkio.sectors)" ]')
+          machine.succeed("[ -e /sys/fs/cgroup/blkio/blkio.reset_stats ]")
 
       with subtest("whether we have a reboot record in wtmp"):
           machine.shutdown
