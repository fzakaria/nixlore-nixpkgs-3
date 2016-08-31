From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/59] nixos/tests/*: adapt to callTest'
Date: Wed, 31 Aug 2016 05:14:31 +0000
Message-ID: <18142.patch.14cb1b5c4f00@nixpkgs.nixlore.dev>
In-Reply-To: <18142@nixpkgs.nixlore.dev>
References: <18142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142/commits/14cb1b5c4f002c2975d2558d1a0cec9a2a9b8f1f
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/cassandra.nix    | 4 ++--
 nixos/tests/emacs-daemon.nix | 4 ++--
 nixos/tests/gitlab.nix       | 4 ++--
 nixos/tests/haka.nix         | 4 ++--
 nixos/tests/kexec.nix        | 4 ++--
 nixos/tests/lightdm.nix      | 6 +++---
 nixos/tests/logstash.nix     | 4 ++--
 nixos/tests/mesos.nix        | 4 ++--
 nixos/tests/mpich.nix        | 4 ++--
 nixos/tests/partition.nix    | 4 ++--
 nixos/tests/phabricator.nix  | 4 ++--
 nixos/tests/rabbitmq.nix     | 4 ++--
 nixos/tests/riak.nix         | 2 +-
 nixos/tests/slurm.nix        | 4 ++--
 nixos/tests/subversion.nix   | 4 ++--
 nixos/tests/trac.nix         | 4 ++--
 16 files changed, 32 insertions(+), 32 deletions(-)

diff --git a/nixos/tests/cassandra.nix b/nixos/tests/cassandra.nix
index b729e6b158bc..f7d9ed55eedb 100644
--- a/nixos/tests/cassandra.nix
+++ b/nixos/tests/cassandra.nix
@@ -1,4 +1,4 @@
-import ./make-test.nix ({ pkgs, ...}:
+{ pkgs, ...}:
 let
   user = "cassandra";
   nodeCfg = nodes: selfIP: cassandraOpts:
@@ -65,4 +65,4 @@ in
       $cass0->waitUntilSucceeds("nodetool status | grep UN | grep 192.168.1.3");
     };
   '';
-})
+}
diff --git a/nixos/tests/emacs-daemon.nix b/nixos/tests/emacs-daemon.nix
index a4d63bdb7e41..907eea65d48a 100644
--- a/nixos/tests/emacs-daemon.nix
+++ b/nixos/tests/emacs-daemon.nix
@@ -1,4 +1,4 @@
-import ./make-test.nix ({ pkgs, ...} : {
+{ pkgs, ...} : {
   name = "emacs-daemon";
   meta = with pkgs.stdenv.lib.maintainers; {
     maintainers = [ DamienCassou ];
@@ -42,4 +42,4 @@ import ./make-test.nix ({ pkgs, ...} : {
 
       $machine->screenshot("emacsclient");
     '';
-})
+}
diff --git a/nixos/tests/gitlab.nix b/nixos/tests/gitlab.nix
index 357911046960..2033d4f6650d 100644
--- a/nixos/tests/gitlab.nix
+++ b/nixos/tests/gitlab.nix
@@ -1,6 +1,6 @@
 # This test runs gitlab and checks if it works
 
-import ./make-test.nix ({ pkgs, ...} : {
+{ pkgs, ...} : {
   name = "gitlab";
   meta = with pkgs.stdenv.lib.maintainers; {
     maintainers = [ domenkozar offline ];
@@ -21,4 +21,4 @@ import ./make-test.nix ({ pkgs, ...} : {
     $gitlab->waitForUnit("gitlab-sidekiq.service");
     $gitlab->waitUntilSucceeds("curl http://localhost:8080/users/sign_in");
   '';
-})
+}
diff --git a/nixos/tests/haka.nix b/nixos/tests/haka.nix
index 40548f34690f..81f126751202 100644
--- a/nixos/tests/haka.nix
+++ b/nixos/tests/haka.nix
@@ -1,6 +1,6 @@
 # This test runs haka and probes it with hakactl
 
-import ./make-test.nix ({ pkgs, ...} : {
+{ pkgs, ...} : {
   name = "haka";
   meta = with pkgs.stdenv.lib.maintainers; {
     maintainers = [ tvestelind ];
@@ -21,4 +21,4 @@ import ./make-test.nix ({ pkgs, ...} : {
     $haka->succeed("hakactl status");
     $haka->succeed("hakactl stop");
   '';
-})
+}
diff --git a/nixos/tests/kexec.nix b/nixos/tests/kexec.nix
index 0f5ddef7b1aa..753920c6faa8 100644
--- a/nixos/tests/kexec.nix
+++ b/nixos/tests/kexec.nix
@@ -1,6 +1,6 @@
 # Test whether fast reboots via kexec work.
 
-import ./make-test.nix ({ pkgs, ...} : {
+{ pkgs, ...} : {
   name = "kexec";
   meta = with pkgs.stdenv.lib.maintainers; {
     maintainers = [ eelco chaoflow ];
@@ -16,4 +16,4 @@ import ./make-test.nix ({ pkgs, ...} : {
       $machine->{connected} = 0;
       $machine->waitForUnit("multi-user.target");
     '';
-})
+}
diff --git a/nixos/tests/lightdm.nix b/nixos/tests/lightdm.nix
index 97ec79406b88..d660ebd74cc5 100644
--- a/nixos/tests/lightdm.nix
+++ b/nixos/tests/lightdm.nix
@@ -1,11 +1,11 @@
-import ./make-test.nix ({ pkgs, ...} : {
+{ pkgs, ...} : {
   name = "lightdm";
   meta = with pkgs.stdenv.lib.maintainers; {
     maintainers = [ aszlig ];
   };
 
   machine = { lib, ... }: {
-    imports = [ ./common/user-account.nix ];
+    imports = [ <nixpkgs/nixos/tests/common/user-account.nix> ];
     services.xserver.enable = true;
     services.xserver.displayManager.lightdm.enable = true;
     services.xserver.windowManager.default = "icewm";
@@ -26,4 +26,4 @@ import ./make-test.nix ({ pkgs, ...} : {
     $machine->succeed("xauth merge ~alice/.Xauthority");
     $machine->waitForWindow("^IceWM ");
   '';
-})
+}
diff --git a/nixos/tests/logstash.nix b/nixos/tests/logstash.nix
index 01f6a0358b2e..e42b8903af54 100644
--- a/nixos/tests/logstash.nix
+++ b/nixos/tests/logstash.nix
@@ -1,7 +1,7 @@
 # This test runs logstash and checks if messages flows and
 # elasticsearch is started.
 
-import ./make-test.nix ({ pkgs, ...} : {
+{ pkgs, ...} : {
   name = "logstash";
   meta = with pkgs.stdenv.lib.maintainers; {
     maintainers = [ eelco chaoflow offline ];
@@ -38,4 +38,4 @@ import ./make-test.nix ({ pkgs, ...} : {
     $one->waitUntilSucceeds("journalctl -n 20 _SYSTEMD_UNIT=logstash.service | grep flowers");
     $one->fail("journalctl -n 20 _SYSTEMD_UNIT=logstash.service | grep dragons");
   '';
-})
+}
diff --git a/nixos/tests/mesos.nix b/nixos/tests/mesos.nix
index 3610603aeba2..86d425020488 100644
--- a/nixos/tests/mesos.nix
+++ b/nixos/tests/mesos.nix
@@ -1,4 +1,4 @@
-import ./make-test.nix ({ pkgs, ...} : {
+{ pkgs, ...} : {
   name = "simple";
   meta = with pkgs.stdenv.lib.maintainers; {
     maintainers = [ offline ];
@@ -29,4 +29,4 @@ import ./make-test.nix ({ pkgs, ...} : {
       $machine->waitForUnit("mesos-master.service");
       $machine->waitForUnit("mesos-slave.service");
     '';
-})
+}
diff --git a/nixos/tests/mpich.nix b/nixos/tests/mpich.nix
index a28e41deb31e..d063134dc2b5 100644
--- a/nixos/tests/mpich.nix
+++ b/nixos/tests/mpich.nix
@@ -1,6 +1,6 @@
 # Simple example to showcase distributed tests using NixOS VMs.
 
-import ./make-test.nix ({ pkgs, ...} : {
+{ pkgs, ...} : {
   name = "mpich";
   meta = with pkgs.stdenv.lib.maintainers; {
     maintainers = [ eelco chaoflow ];
@@ -38,4 +38,4 @@ import ./make-test.nix ({ pkgs, ...} : {
 
        $master->succeed("mpiexec -n 2 ./example >&2");
     '';
-})
+}
diff --git a/nixos/tests/partition.nix b/nixos/tests/partition.nix
index 291d9b278d3b..930b8e59105d 100644
--- a/nixos/tests/partition.nix
+++ b/nixos/tests/partition.nix
@@ -1,4 +1,4 @@
-import ./make-test.nix ({ pkgs, ... }:
+{ pkgs, ... }:
 
 with pkgs.lib;
 
@@ -244,4 +244,4 @@ in {
       ensureMountPoint("/mnt/boot");
     };
   '';
-})
+}
diff --git a/nixos/tests/phabricator.nix b/nixos/tests/phabricator.nix
index 3bf83ab66655..67ada199adc0 100644
--- a/nixos/tests/phabricator.nix
+++ b/nixos/tests/phabricator.nix
@@ -1,4 +1,4 @@
-import ./make-test.nix ({ pkgs, ... }: {
+{ pkgs, ... }: {
   name = "phabricator";
   meta = with pkgs.stdenv.lib.maintainers; {
     maintainers = [ chaoflow ];
@@ -74,4 +74,4 @@ import ./make-test.nix ({ pkgs, ... }: {
 
       $client->screenshot("screen");
     '';
-})
+}
diff --git a/nixos/tests/rabbitmq.nix b/nixos/tests/rabbitmq.nix
index 23a7e2ed538f..896d227b877e 100644
--- a/nixos/tests/rabbitmq.nix
+++ b/nixos/tests/rabbitmq.nix
@@ -1,6 +1,6 @@
 # This test runs rabbitmq and checks if rabbitmq is up and running.
 
-import ./make-test.nix ({ pkgs, ... }: {
+{ pkgs, ... }: {
   name = "rabbitmq";
   meta = with pkgs.stdenv.lib.maintainers; {
     maintainers = [ eelco chaoflow offline ];
@@ -18,4 +18,4 @@ import ./make-test.nix ({ pkgs, ... }: {
     $one->waitForUnit("rabbitmq.service");
     $one->waitUntilSucceeds("su -s ${pkgs.stdenv.shell} rabbitmq -c \"rabbitmqctl status\"");
   '';
-})
+}
diff --git a/nixos/tests/riak.nix b/nixos/tests/riak.nix
index 18d028232ac2..f4f3fe63b95e 100644
--- a/nixos/tests/riak.nix
+++ b/nixos/tests/riak.nix
@@ -1,4 +1,4 @@
-import ./make-test.nix {
+{ pkgs, ... }: {
   name = "riak";
 
   nodes = {
diff --git a/nixos/tests/slurm.nix b/nixos/tests/slurm.nix
index 0dd00dfb04c2..b7e1ffb2bc1b 100644
--- a/nixos/tests/slurm.nix
+++ b/nixos/tests/slurm.nix
@@ -1,4 +1,4 @@
-import ./make-test.nix ({ pkgs, ... }:
+{ pkgs, ... }:
 let mungekey = "mungeverryweakkeybuteasytointegratoinatest";
     slurmconfig = {
       client.enable = true;
@@ -77,4 +77,4 @@ in {
     $control->succeed("srun -N 3 hostname | sort | uniq | wc -l | xargs test 3 -eq");
   };
   '';
-})
+}
diff --git a/nixos/tests/subversion.nix b/nixos/tests/subversion.nix
index a8e33a6f7e59..2c84f8293099 100644
--- a/nixos/tests/subversion.nix
+++ b/nixos/tests/subversion.nix
@@ -1,4 +1,4 @@
-import ./make-test.nix ({ pkgs, ...} : 
+{ pkgs, ... }:
 
 let
 
@@ -118,4 +118,4 @@ in
       $webserver->stopJob("httpd");
     '';
 
-})
+}
diff --git a/nixos/tests/trac.nix b/nixos/tests/trac.nix
index e7d9759ae0cc..1e48d36714b1 100644
--- a/nixos/tests/trac.nix
+++ b/nixos/tests/trac.nix
@@ -1,4 +1,4 @@
-import ./make-test.nix ({ pkgs, ... }: {
+{ pkgs, ... }: {
   name = "trac";
   meta = with pkgs.stdenv.lib.maintainers; {
     maintainers = [ eelco chaoflow ];
@@ -71,4 +71,4 @@ import ./make-test.nix ({ pkgs, ... }: {
 
       $client->screenshot("screen");
     '';
-})
+}
