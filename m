From: "Firelight Flagboy" <firelight.flagboy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/48] nixos/shells-environment: fix binsh activation leaving stale /.bin.tmp directory
Date: Sat, 19 Dec 2026 12:59:50 +0000
Message-ID: <604641.patch.a06ec51cfa17@nixpkgs.nixlore.dev>
In-Reply-To: <604641@nixpkgs.nixlore.dev>
References: <604641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604641/commits/a06ec51cfa173f07fa4ff379af0135414067fac4
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219125950.OsIMDnWoqUjUiTBwAySgvGIHAeS0wxFV3cqBVxICals@z>

The /bin -> usr/bin migration added in 16b55d8d is not idempotent:
if the old /bin directory contained anything besides sh (e.g. a leftover
from a binbash snippet), 'rmdir /.bin.tmp' fails after the exchange
and leaves /.bin.tmp as a real directory. Every subsequent activation
then fails with:

  mv: cannot overwrite non-directory '/bin' with directory '/.bin.tmp'
  Activation script snippet 'binsh' failed (1)

because 'ln -sfn' cannot replace a directory and the else-branch mv
refuses to overwrite a non-directory with a directory. This bricks
switch-to-configuration for every later generation (NixOS/nixpkgs#603826).

Fix: remove a stale /.bin.tmp before creating the symlink, and use
'rm -rf' instead of 'rm -f sh && rmdir' after the exchange so extra
entries in the old /bin cannot wedge the system.

Extend the systemd-no-tainted VM test to cover: migration of a /bin
directory with extra entries, recovery from a stale /.bin.tmp
directory, and repeated activation.

Fixes: #603826
---
 nixos/modules/config/shells-environment.nix |  4 ++--
 nixos/tests/systemd-no-tainted.nix          | 19 +++++++++++++++++++
 2 files changed, 21 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
index df647931881b..d477709b20d2 100644
--- a/nixos/modules/config/shells-environment.nix
+++ b/nixos/modules/config/shells-environment.nix
@@ -287,11 +287,11 @@ in
         ln -sfn "${cfg.binsh}" /usr/bin/.sh.tmp
         mv /usr/bin/.sh.tmp /usr/bin/sh # atomically replace /usr/bin/sh
 
+        rm -rf /.bin.tmp # clear stale dir from a previous failed activation
         ln -sfn usr/bin /.bin.tmp
         if [ -d /bin ] && [ ! -L /bin ]; then
           mv --exchange --no-target-directory /.bin.tmp /bin
-          rm -f /.bin.tmp/sh
-          rmdir /.bin.tmp
+          rm -rf /.bin.tmp
         else
           mv --no-target-directory /.bin.tmp /bin # atomically replace /bin
         fi
diff --git a/nixos/tests/systemd-no-tainted.nix b/nixos/tests/systemd-no-tainted.nix
index afcb2fbf8221..0677a4edb65e 100644
--- a/nixos/tests/systemd-no-tainted.nix
+++ b/nixos/tests/systemd-no-tainted.nix
@@ -20,5 +20,24 @@
         machine.succeed("rm /bin && mkdir /bin && ln -s /usr/bin/sh /bin/sh")
         machine.succeed("/run/current-system/activate")
         machine.succeed("test \"$(readlink /bin)\" = usr/bin")
+
+    with subtest("activation migrates a /bin directory with extra entries"):
+        # /bin containing anything besides sh used to make the migration leave
+        # a stale /.bin.tmp directory behind, breaking every later activation
+        # with "mv: cannot overwrite non-directory '/bin' with directory '/.bin.tmp'".
+        machine.succeed("rm /bin && mkdir /bin && ln -s /usr/bin/sh /bin/sh && ln -s /usr/bin/env /bin/env")
+        machine.succeed("/run/current-system/activate")
+        machine.succeed("test \"$(readlink /bin)\" = usr/bin")
+        machine.succeed("test ! -e /.bin.tmp")
+
+    with subtest("activation is idempotent with a stale /.bin.tmp directory"):
+        machine.succeed("mkdir /.bin.tmp && touch /.bin.tmp/leftover")
+        machine.succeed("/run/current-system/activate")
+        machine.succeed("test \"$(readlink /bin)\" = usr/bin")
+        machine.succeed("test ! -e /.bin.tmp")
+
+    with subtest("repeated activation keeps working"):
+        machine.succeed("/run/current-system/activate")
+        machine.succeed("test \"$(readlink /bin)\" = usr/bin")
   '';
 }
