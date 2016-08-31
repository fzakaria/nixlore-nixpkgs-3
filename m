From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/59] release.nix tests: use callTest'
Date: Wed, 31 Aug 2016 05:14:29 +0000
Message-ID: <18142.patch.eef17af25c9c@nixpkgs.nixlore.dev>
In-Reply-To: <18142@nixpkgs.nixlore.dev>
References: <18142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142/commits/eef17af25c9cbe92c7819cce6f72c8fc481aa801
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release.nix                | 72 ++++++++++++++++----------------
 nixos/tests/bittorrent.nix       |  4 +-
 nixos/tests/blivet.nix           |  4 +-
 nixos/tests/boot-stage1.nix      |  4 +-
 nixos/tests/boot.nix             |  7 ++--
 nixos/tests/chromium.nix         |  8 ++--
 nixos/tests/dnscrypt-proxy.nix   |  4 +-
 nixos/tests/ec2.nix              |  5 +--
 nixos/tests/ecryptfs.nix         |  4 +-
 nixos/tests/firefox.nix          |  4 +-
 nixos/tests/firewall.nix         |  4 +-
 nixos/tests/hibernate.nix        |  4 +-
 nixos/tests/initrd-network.nix   |  4 +-
 nixos/tests/installer.nix        |  5 +--
 nixos/tests/ipv6.nix             |  4 +-
 nixos/tests/keymap.nix           |  6 +--
 nixos/tests/login.nix            |  4 +-
 nixos/tests/misc.nix             |  4 +-
 nixos/tests/mongodb.nix          |  4 +-
 nixos/tests/mumble.nix           |  4 +-
 nixos/tests/nat.nix              |  4 +-
 nixos/tests/networking-proxy.nix |  4 +-
 nixos/tests/networking.nix       |  5 +--
 nixos/tests/nfs.nix              |  4 +-
 nixos/tests/nsd.nix              |  4 +-
 nixos/tests/printing.nix         |  4 +-
 nixos/tests/proxy.nix            |  4 +-
 nixos/tests/quake3.nix           |  4 +-
 nixos/tests/run-in-machine.nix   |  2 +-
 nixos/tests/simple.nix           |  4 +-
 nixos/tests/virtualbox.nix       |  5 +--
 31 files changed, 98 insertions(+), 105 deletions(-)

diff --git a/nixos/release.nix b/nixos/release.nix
index 6baf9ce20379..b00c4747995d 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -253,46 +253,46 @@ in rec {
   # Run the tests for each platform.  You can run a test by doing
   # e.g. ‘nix-build -A tests.login.x86_64-linux’, or equivalently,
   # ‘nix-build tests/login.nix -A result’.
-  tests.bittorrent = callTest tests/bittorrent.nix {};
-  tests.blivet = callTest tests/blivet.nix {};
-  tests.boot = callSubTests tests/boot.nix {};
-  tests.boot-stage1 = callTest tests/boot-stage1.nix {};
-  tests.chromium = (callSubTests tests/chromium.nix { system = "x86_64-linux"; }).stable;
-  tests.dnscrypt-proxy = callTest tests/dnscrypt-proxy.nix { system = "x86_64-linux"; };
-  tests.ecryptfs = callTest tests/ecryptfs.nix {};
-  tests.ec2-nixops = hydraJob (import tests/ec2.nix { system = "x86_64-linux"; }).boot-ec2-nixops;
-  tests.ec2-config = hydraJob (import tests/ec2.nix { system = "x86_64-linux"; }).boot-ec2-config;
-  tests.firefox = callTest tests/firefox.nix {};
-  tests.firewall = callTest tests/firewall.nix {};
+  tests.bittorrent = callTest' tests/bittorrent.nix {};
+  tests.blivet = callTest' tests/blivet.nix {};
+  tests.boot = callTest' tests/boot.nix {};
+  tests.boot-stage1 = callTest' tests/boot-stage1.nix {};
+  tests.chromium = (callTest' tests/chromium.nix { systems = [ "x86_64-linux" ]; }).stable;
+  tests.dnscrypt-proxy = callTest' tests/dnscrypt-proxy.nix { systems = [ "x86_64-linux" ]; };
+  tests.ecryptfs = callTest' tests/ecryptfs.nix {};
+  tests.ec2-nixops = (callTest' tests/ec2.nix { systems = [ "x86_64-linux" ]; }).boot-ec2-nixops;
+  tests.ec2-config = (callTest' tests/ec2.nix { systems = [ "x86_64-linux" ]; }).boot-ec2-config;
+  tests.firefox = callTest' tests/firefox.nix {};
+  tests.firewall = callTest' tests/firewall.nix {};
   #tests.gitlab = callTest tests/gitlab.nix {};
-  tests.hibernate = callTest tests/hibernate.nix {};
-  tests.installer = callSubTests tests/installer.nix {};
-  tests.ipv6 = callTest tests/ipv6.nix {};
-  tests.keymap = callSubTests tests/keymap.nix {};
-  tests.initrdNetwork = callTest tests/initrd-network.nix {};
-  tests.latestKernel.login = callTest tests/login.nix { latestKernel = true; };
+  tests.hibernate = callTest' tests/hibernate.nix {};
+  tests.installer = callTest' tests/installer.nix {};
+  tests.ipv6 = callTest' tests/ipv6.nix {};
+  tests.keymap = callTest' tests/keymap.nix {};
+  tests.initrdNetwork = callTest' tests/initrd-network.nix {};
+  tests.latestKernel.login = callTest' tests/login.nix { latestKernel = true; };
   #tests.lightdm = callTest tests/lightdm.nix {};
-  tests.login = callTest tests/login.nix {};
+  tests.login = callTest' tests/login.nix {};
   #tests.logstash = callTest tests/logstash.nix {};
-  tests.misc = callTest tests/misc.nix {};
-  tests.mongodb = callTest tests/mongodb.nix {};
-  tests.mumble = callTest tests/mumble.nix {};
-  tests.nat.firewall = callTest tests/nat.nix { withFirewall = true; };
-  tests.nat.standalone = callTest tests/nat.nix { withFirewall = false; };
-  tests.networking.networkd = callSubTests tests/networking.nix { networkd = true; };
-  tests.networking.scripted = callSubTests tests/networking.nix { networkd = false; };
+  tests.misc = callTest' tests/misc.nix {};
+  tests.mongodb = callTest' tests/mongodb.nix {};
+  tests.mumble = callTest' tests/mumble.nix {};
+  tests.nat.firewall = callTest' tests/nat.nix { withFirewall = true; };
+  tests.nat.standalone = callTest' tests/nat.nix { withFirewall = false; };
+  tests.networking.networkd = callTest' tests/networking.nix { networkd = true; };
+  tests.networking.scripted = callTest' tests/networking.nix { networkd = false; };
   # TODO: put in networking.nix after the test becomes more complete
-  tests.networkingProxy = callTest tests/networking-proxy.nix {};
-  tests.nfs3 = callTest tests/nfs.nix { version = 3; };
-  tests.nfs4 = callTest tests/nfs.nix { version = 4; };
-  tests.nsd = callTest tests/nsd.nix {};
-  tests.printing = callTest tests/printing.nix {};
-  tests.proxy = callTest tests/proxy.nix {};
-  tests.quake3 = callTest tests/quake3.nix {};
-  tests.runInMachine = callTest tests/run-in-machine.nix {};
-  tests.samba = callTest tests/samba.nix {};
-  tests.simple = callTest tests/simple.nix {};
-  tests.virtualbox = callSubTests tests/virtualbox.nix { system = "x86_64-linux"; };
+  tests.networkingProxy = callTest' tests/networking-proxy.nix {};
+  tests.nfs3 = callTest' tests/nfs.nix { version = 3; };
+  tests.nfs4 = callTest' tests/nfs.nix { version = 4; };
+  tests.nsd = callTest' tests/nsd.nix {};
+  tests.printing = callTest' tests/printing.nix {};
+  tests.proxy = callTest' tests/proxy.nix {};
+  tests.quake3 = callTest' tests/quake3.nix {};
+  tests.runInMachine = callTest' tests/run-in-machine.nix {};
+  tests.samba = callTest' tests/samba.nix {};
+  tests.simple = callTest' tests/simple.nix {};
+  tests.virtualbox = callTest' tests/virtualbox.nix { systems = [ "x86_64-linux" ]; };
   tests.module = moduleTests {
     cadvisor = { systems = [ "x86_64-linux" ]; };
     kubernetes = { systems = [ "x86_64-linux" ]; };
diff --git a/nixos/tests/bittorrent.nix b/nixos/tests/bittorrent.nix
index 5aded554f4e8..9ade66bc2b01 100644
--- a/nixos/tests/bittorrent.nix
+++ b/nixos/tests/bittorrent.nix
@@ -6,7 +6,7 @@
 # which only works if the first client successfully uses the UPnP-IGD
 # protocol to poke a hole in the NAT.
 
-import ./make-test.nix ({ pkgs, ... }:
+{ pkgs, ... }:
 
 let
 
@@ -113,4 +113,4 @@ in
       $client2->succeed("cmp /tmp/test.tar.bz2 ${file}");
     '';
 
-})
+}
diff --git a/nixos/tests/blivet.nix b/nixos/tests/blivet.nix
index a7b836ce99a6..5fdde90a28b8 100644
--- a/nixos/tests/blivet.nix
+++ b/nixos/tests/blivet.nix
@@ -1,4 +1,4 @@
-import ./make-test.nix ({ pkgs, ... }: with pkgs.pythonPackages; rec {
+{ pkgs, ... }: with pkgs.pythonPackages; rec {
   name = "blivet";
   meta = with pkgs.stdenv.lib.maintainers; {
     maintainers = [ aszlig ];
@@ -84,4 +84,4 @@ import ./make-test.nix ({ pkgs, ... }: with pkgs.pythonPackages; rec {
     $machine->succeed("${blivetTest}");
     $machine->execute("rm -rf /tmp/xchg/bigtmp");
   '';
-})
+}
diff --git a/nixos/tests/boot-stage1.nix b/nixos/tests/boot-stage1.nix
index 50186525cf39..d4f2bc273397 100644
--- a/nixos/tests/boot-stage1.nix
+++ b/nixos/tests/boot-stage1.nix
@@ -1,4 +1,4 @@
-import ./make-test.nix ({ pkgs, ... }: {
+{ pkgs, ... }: {
   name = "boot-stage1";
 
   machine = { config, pkgs, lib, ... }: {
@@ -153,4 +153,4 @@ import ./make-test.nix ({ pkgs, ... }: {
   '';
 
   meta.maintainers = with pkgs.stdenv.lib.maintainers; [ aszlig ];
-})
+}
diff --git a/nixos/tests/boot.nix b/nixos/tests/boot.nix
index 3ea0df65c8b5..313a3e31723d 100644
--- a/nixos/tests/boot.nix
+++ b/nixos/tests/boot.nix
@@ -1,6 +1,5 @@
-{ system ? builtins.currentSystem }:
+{ pkgs, system ? builtins.currentSystem, ... }:
 
-with import ../lib/testing.nix { inherit system; };
 with import ../lib/qemu-flags.nix;
 with pkgs.lib;
 
@@ -16,7 +15,7 @@ let
     }).config.system.build.isoImage;
 
   makeBootTest = name: machineConfig:
-    makeTest {
+    {
       inherit iso;
       name = "boot-" + name;
       nodes = { };
@@ -77,7 +76,7 @@ in {
         ];
       };
     in
-      makeTest {
+      {
         name = "boot-netboot";
         nodes = { };
         testScript =
diff --git a/nixos/tests/chromium.nix b/nixos/tests/chromium.nix
index 9a6414f81c39..6f55d0e782ff 100644
--- a/nixos/tests/chromium.nix
+++ b/nixos/tests/chromium.nix
@@ -1,16 +1,16 @@
-{ system ? builtins.currentSystem
-, pkgs ? import ../.. { inherit system; }
+{ pkgs
+, system ? builtins.currentSystem
 , channelMap ? {
     stable = pkgs.chromium;
     beta   = pkgs.chromiumBeta;
     dev    = pkgs.chromiumDev;
   }
+, ...
 }:
 
-with import ../lib/testing.nix { inherit system; };
 with pkgs.lib;
 
-mapAttrs (channel: chromiumPkg: makeTest rec {
+mapAttrs (channel: chromiumPkg: rec {
   name = "chromium-${channel}";
   meta = with pkgs.stdenv.lib.maintainers; {
     maintainers = [ aszlig ];
diff --git a/nixos/tests/dnscrypt-proxy.nix b/nixos/tests/dnscrypt-proxy.nix
index b686e9582a7d..fb02293bcf49 100644
--- a/nixos/tests/dnscrypt-proxy.nix
+++ b/nixos/tests/dnscrypt-proxy.nix
@@ -1,4 +1,4 @@
-import ./make-test.nix ({ pkgs, ... }: {
+{ pkgs, ... }: {
   name = "dnscrypt-proxy";
   meta = with pkgs.stdenv.lib.maintainers; {
     maintainers = [ joachifm ];
@@ -30,4 +30,4 @@ import ./make-test.nix ({ pkgs, ... }: {
     $client->execute("${pkgs.iputils}/bin/ping -c1 example.com");
     $client->succeed("systemctl is-active dnscrypt-proxy");
   '';
-})
+}
diff --git a/nixos/tests/ec2.nix b/nixos/tests/ec2.nix
index e1f7143e3a95..4ad0752ffcca 100644
--- a/nixos/tests/ec2.nix
+++ b/nixos/tests/ec2.nix
@@ -1,6 +1,5 @@
-{ system ? builtins.currentSystem }:
+{ pkgs, system ? builtins.currentSystem, ... }:
 
-with import ../lib/testing.nix { inherit system; };
 with import ../lib/qemu-flags.nix;
 with pkgs.lib;
 
@@ -46,7 +45,7 @@ let
           ln -s ${pkgs.writeText "sshPublicKey" sshPublicKey} $out/1.0/meta-data/public-keys/0/openssh-key
         '';
       };
-    in makeTest {
+    in {
       name = "ec2-" + name;
       nodes = {};
       testScript =
diff --git a/nixos/tests/ecryptfs.nix b/nixos/tests/ecryptfs.nix
index db800c7bb2c2..0186c9b7eb8d 100644
--- a/nixos/tests/ecryptfs.nix
+++ b/nixos/tests/ecryptfs.nix
@@ -1,4 +1,4 @@
-import ./make-test.nix ({ pkgs, ... }:
+{ pkgs, ... }:
 {
   name = "ecryptfs";
 
@@ -78,4 +78,4 @@ import ./make-test.nix ({ pkgs, ... }:
 
     $machine->sendChars("logout\n");
   '';
-})
+}
diff --git a/nixos/tests/firefox.nix b/nixos/tests/firefox.nix
index 1bdabe93fec1..0548a08cba26 100644
--- a/nixos/tests/firefox.nix
+++ b/nixos/tests/firefox.nix
@@ -1,4 +1,4 @@
-import ./make-test.nix ({ pkgs, ... }: {
+{ pkgs, ... }: {
   name = "firefox";
   meta = with pkgs.stdenv.lib.maintainers; {
     maintainers = [ eelco chaoflow shlevy ];
@@ -20,4 +20,4 @@ import ./make-test.nix ({ pkgs, ... }: {
       $machine->screenshot("screen");
     '';
 
-})
+}
diff --git a/nixos/tests/firewall.nix b/nixos/tests/firewall.nix
index 1119a5312eb5..d19d5a77f686 100644
--- a/nixos/tests/firewall.nix
+++ b/nixos/tests/firewall.nix
@@ -1,6 +1,6 @@
 # Test the firewall module.
 
-import ./make-test.nix ( { pkgs, ... } : {
+{ pkgs, ... } : {
   name = "firewall";
   meta = with pkgs.stdenv.lib.maintainers; {
     maintainers = [ eelco chaoflow ];
@@ -62,4 +62,4 @@ import ./make-test.nix ( { pkgs, ... } : {
     $walled->succeed("${newSystem}/bin/switch-to-configuration test 2>&1" .
                      " | grep -qF firewall.service");
   '';
-})
+}
diff --git a/nixos/tests/hibernate.nix b/nixos/tests/hibernate.nix
index 787929f8904d..e38f7408f52d 100644
--- a/nixos/tests/hibernate.nix
+++ b/nixos/tests/hibernate.nix
@@ -1,6 +1,6 @@
 # Test whether hibernation from partition works.
 
-import ./make-test.nix (pkgs: {
+{ pkgs, ... }: {
   name = "hibernate";
 
   nodes = {
@@ -39,4 +39,4 @@ import ./make-test.nix (pkgs: {
       $probe->waitUntilSucceeds("echo test | nc -c machine 4444");
     '';
 
-})
+}
diff --git a/nixos/tests/initrd-network.nix b/nixos/tests/initrd-network.nix
index db9f572d3c2f..7e266a609f02 100644
--- a/nixos/tests/initrd-network.nix
+++ b/nixos/tests/initrd-network.nix
@@ -1,4 +1,4 @@
-import ./make-test.nix ({ pkgs, ...} : {
+{ pkgs, ...} : {
   name = "initrd-network";
 
   meta.maintainers = [ pkgs.stdenv.lib.maintainers.eelco ];
@@ -19,4 +19,4 @@ import ./make-test.nix ({ pkgs, ...} : {
       $machine->waitForUnit("multi-user.target");
       $machine->succeed("ip link >&2");
     '';
-})
+}
diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 1df2c651f9bc..1f62444ed142 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -1,6 +1,5 @@
-{ system ? builtins.currentSystem }:
+{ pkgs, system ? builtins.currentSystem, ... }:
 
-with import ../lib/testing.nix { inherit system; };
 with import ../lib/qemu-flags.nix;
 with pkgs.lib;
 
@@ -163,7 +162,7 @@ let
     , grubVersion ? 2, grubDevice ? "/dev/vda", grubIdentifier ? "uuid"
     , enableOCR ? false, meta ? {}
     }:
-    makeTest {
+    {
       inherit enableOCR;
       name = "installer-" + name;
       meta = with pkgs.stdenv.lib.maintainers; {
diff --git a/nixos/tests/ipv6.nix b/nixos/tests/ipv6.nix
index 4e2e6379cad3..0f3d7a193c26 100644
--- a/nixos/tests/ipv6.nix
+++ b/nixos/tests/ipv6.nix
@@ -1,7 +1,7 @@
 # Test of IPv6 functionality in NixOS, including whether router
 # solicication/advertisement using radvd works.
 
-import ./make-test.nix ({ pkgs, ...} : {
+{ pkgs, ...} : {
   name = "ipv6";
   meta = with pkgs.stdenv.lib.maintainers; {
     maintainers = [ eelco chaoflow ];
@@ -76,4 +76,4 @@ import ./make-test.nix ({ pkgs, ...} : {
 
       # TODO: test reachability of a machine on another network.
     '';
-})
+}
diff --git a/nixos/tests/keymap.nix b/nixos/tests/keymap.nix
index 55a0e7603882..b24615cc0480 100644
--- a/nixos/tests/keymap.nix
+++ b/nixos/tests/keymap.nix
@@ -1,6 +1,4 @@
-{ system ? builtins.currentSystem }:
-
-with import ../lib/testing.nix { inherit system; };
+{ pkgs, system ? builtins.currentSystem, ... }:
 
 let
   testReader = pkgs.writeScript "test-input-reader" ''
@@ -43,7 +41,7 @@ let
     readerInput = flatten (mapAttrsToList mkReaderInput tests);
     perlStr = val: "'${escape ["'" "\\"] val}'";
     perlReaderInput = concatMapStringsSep ", " perlStr readerInput;
-  in makeTest {
+  in {
     name = "keymap-${layout}";
 
     machine.i18n.consoleKeyMap = mkOverride 900 layout;
diff --git a/nixos/tests/login.nix b/nixos/tests/login.nix
index e793d89567bf..21495501508a 100644
--- a/nixos/tests/login.nix
+++ b/nixos/tests/login.nix
@@ -1,4 +1,4 @@
-import ./make-test.nix ({ pkgs, latestKernel ? false, ... }:
+{ pkgs, latestKernel ? false, ... }:
 
 {
   name = "login";
@@ -68,4 +68,4 @@ import ./make-test.nix ({ pkgs, latestKernel ? false, ... }:
       };
     '';
 
-})
+}
diff --git a/nixos/tests/misc.nix b/nixos/tests/misc.nix
index cd4086cb8f62..d9e77a674e68 100644
--- a/nixos/tests/misc.nix
+++ b/nixos/tests/misc.nix
@@ -1,6 +1,6 @@
 # Miscellaneous small tests that don't warrant their own VM run.
 
-import ./make-test.nix ({ pkgs, ...} : {
+{ pkgs, ...} : {
   name = "misc";
   meta = with pkgs.stdenv.lib.maintainers; {
     maintainers = [ eelco chaoflow ];
@@ -127,4 +127,4 @@ import ./make-test.nix ({ pkgs, ...} : {
           $machine->succeed("[ `su - alice -c 'pgrep -c -u root'` != 0 ]");
       };
     '';
-})
+}
diff --git a/nixos/tests/mongodb.nix b/nixos/tests/mongodb.nix
index 18535f51af9b..438564dee082 100644
--- a/nixos/tests/mongodb.nix
+++ b/nixos/tests/mongodb.nix
@@ -1,6 +1,6 @@
 # This test start mongodb, runs a query using mongo shell
 
-import ./make-test.nix ({ pkgs, ...} : let
+{ pkgs, ...} : let
   testQuery = pkgs.writeScript "nixtest.js" ''
     db.greetings.insert({ "greeting": "hello" });
     print(db.greetings.findOne().greeting);
@@ -31,4 +31,4 @@ in {
     $one->waitForUnit("mongodb.service");
     $one->succeed("mongo nixtest ${testQuery}") =~ /hello/ or die;
   '';
-})
+}
diff --git a/nixos/tests/mumble.nix b/nixos/tests/mumble.nix
index 7959b85a0cf0..492a917a069b 100644
--- a/nixos/tests/mumble.nix
+++ b/nixos/tests/mumble.nix
@@ -1,4 +1,4 @@
-import ./make-test.nix ({ pkgs, ...} : 
+{ pkgs, ...} : 
 
 let
   client = { config, pkgs, ... }: {
@@ -70,4 +70,4 @@ in
     $client1->screenshot("screen1");
     $client2->screenshot("screen2");
   '';
-})
+}
diff --git a/nixos/tests/nat.nix b/nixos/tests/nat.nix
index 4fbf64462682..254445c62b58 100644
--- a/nixos/tests/nat.nix
+++ b/nixos/tests/nat.nix
@@ -3,7 +3,7 @@
 # client on the inside network, a server on the outside network, and a
 # router connected to both that performs Network Address Translation
 # for the client.
-import ./make-test.nix ({ pkgs, withFirewall, ... }:
+{ pkgs, withFirewall, ... }:
   let
     unit = if withFirewall then "firewall" else "nat";
   in
@@ -83,4 +83,4 @@ import ./make-test.nix ({ pkgs, withFirewall, ... }:
         $client->succeed("curl --fail http://server/ >&2");
         $client->succeed("ping -c 1 server >&2");
       '';
-  })
+  }
diff --git a/nixos/tests/networking-proxy.nix b/nixos/tests/networking-proxy.nix
index 4c5725731404..16cd8caf82c6 100644
--- a/nixos/tests/networking-proxy.nix
+++ b/nixos/tests/networking-proxy.nix
@@ -10,7 +10,7 @@ let default-config = {
 
         virtualisation.memorySize = 128;
       };
-in import ./make-test.nix ({ pkgs, ...} : {
+in { pkgs, ...} : {
   name = "networking-proxy";
   meta = with pkgs.stdenv.lib.maintainers; {
     maintainers = [  ];
@@ -108,4 +108,4 @@ in import ./make-test.nix ({ pkgs, ...} : {
       $machine4->mustSucceed("su - alice -c 'env | grep -i ftp_proxy | grep 000'");
       $machine4->mustSucceed("su - alice -c 'env | grep -i no_proxy | grep 131415'");
     '';
-})
+}
diff --git a/nixos/tests/networking.nix b/nixos/tests/networking.nix
index 17d4a878d3a4..aa402be2c77e 100644
--- a/nixos/tests/networking.nix
+++ b/nixos/tests/networking.nix
@@ -1,6 +1,5 @@
-{ system ? builtins.currentSystem, networkd }:
+{ pkgs, system ? builtins.currentSystem, networkd, ... }:
 
-with import ../lib/testing.nix { inherit system; };
 with pkgs.lib;
 
 let
@@ -385,7 +384,7 @@ let
     };
   };
 
-in mapAttrs (const (attrs: makeTest (attrs // {
+in mapAttrs (const (attrs: (attrs // {
   name = "${attrs.name}-Networking-${if networkd then "Networkd" else "Scripted"}";
   meta = with pkgs.stdenv.lib.maintainers; {
     maintainers = [ wkennington ];
diff --git a/nixos/tests/nfs.nix b/nixos/tests/nfs.nix
index 36cd6a395779..f3e93cd79491 100644
--- a/nixos/tests/nfs.nix
+++ b/nixos/tests/nfs.nix
@@ -1,4 +1,4 @@
-import ./make-test.nix ({ pkgs, version ? 4, ... }:
+{ pkgs, version ? 4, ... }:
 
 let
 
@@ -86,4 +86,4 @@ in
       my $duration = time - $t1;
       die "shutdown took too long ($duration seconds)" if $duration > 30;
     '';
-})
+}
diff --git a/nixos/tests/nsd.nix b/nixos/tests/nsd.nix
index 0b1082056f6f..c694afa54489 100644
--- a/nixos/tests/nsd.nix
+++ b/nixos/tests/nsd.nix
@@ -5,7 +5,7 @@ let
     # for a host utility with IPv6 support
     environment.systemPackages = [ pkgs.bind ];
   };
-in import ./make-test.nix ({ pkgs, ...} : {
+in { pkgs, ...} : {
   name = "nsd";
   meta = with pkgs.stdenv.lib.maintainers; {
     maintainers = [ aszlig ];
@@ -83,4 +83,4 @@ in import ./make-test.nix ({ pkgs, ...} : {
       };
     }
   '';
-})
+}
diff --git a/nixos/tests/printing.nix b/nixos/tests/printing.nix
index e44e5bf11d33..6cc40bc3a692 100644
--- a/nixos/tests/printing.nix
+++ b/nixos/tests/printing.nix
@@ -1,6 +1,6 @@
 # Test printing via CUPS.
 
-import ./make-test.nix ({pkgs, ... }: {
+{pkgs, ... }: {
   name = "printing";
   meta = with pkgs.stdenv.lib.maintainers; {
     maintainers = [ domenkozar eelco chaoflow jgeerds ];
@@ -96,4 +96,4 @@ import ./make-test.nix ({pkgs, ... }: {
           };
       }
     '';
-})
+}
diff --git a/nixos/tests/proxy.nix b/nixos/tests/proxy.nix
index 3fee1d325384..87986a5beae2 100644
--- a/nixos/tests/proxy.nix
+++ b/nixos/tests/proxy.nix
@@ -1,4 +1,4 @@
-import ./make-test.nix ({ pkgs, ...} : 
+{ pkgs, ...} : 
 
 let
 
@@ -93,4 +93,4 @@ in
       $backend2->unblock;
       $client->succeed("curl --fail http://proxy/");
     '';
-})
+}
diff --git a/nixos/tests/quake3.nix b/nixos/tests/quake3.nix
index 22d71595cb48..b3d492a8c214 100644
--- a/nixos/tests/quake3.nix
+++ b/nixos/tests/quake3.nix
@@ -1,4 +1,4 @@
-import ./make-test.nix ({ pkgs, ...} :
+{ pkgs, ...} :
 
 let
 
@@ -92,4 +92,4 @@ rec {
       $server->stopJob("quake3-server");
     '';
 
-})
+}
diff --git a/nixos/tests/run-in-machine.nix b/nixos/tests/run-in-machine.nix
index d1102f8d4073..8f69cbd57ac1 100644
--- a/nixos/tests/run-in-machine.nix
+++ b/nixos/tests/run-in-machine.nix
@@ -1,4 +1,4 @@
-{ system ? builtins.currentSystem }:
+{ pkgs, system ? builtins.currentSystem, ... }:
 
 with import ../lib/testing.nix { inherit system; };
 
diff --git a/nixos/tests/simple.nix b/nixos/tests/simple.nix
index 04d624adcfe9..8cb64624c82a 100644
--- a/nixos/tests/simple.nix
+++ b/nixos/tests/simple.nix
@@ -1,4 +1,4 @@
-import ./make-test.nix ({ pkgs, ...} : {
+{ pkgs, ...} : {
   name = "simple";
   meta = with pkgs.stdenv.lib.maintainers; {
     maintainers = [ eelco ];
@@ -14,4 +14,4 @@ import ./make-test.nix ({ pkgs, ...} : {
       $machine->waitForUnit("multi-user.target");
       $machine->shutdown;
     '';
-})
+}
diff --git a/nixos/tests/virtualbox.nix b/nixos/tests/virtualbox.nix
index 66f16ed8bcc5..79026308169c 100644
--- a/nixos/tests/virtualbox.nix
+++ b/nixos/tests/virtualbox.nix
@@ -1,6 +1,5 @@
-{ system ? builtins.currentSystem, debug ? false }:
+{ pkgs, system ? builtins.currentSystem, debug ? false, ... }:
 
-with import ../lib/testing.nix { inherit system; };
 with pkgs.lib;
 
 let
@@ -323,7 +322,7 @@ let
     headless.services.xserver.enable = false;
   };
 
-  mkVBoxTest = name: testScript: makeTest {
+  mkVBoxTest = name: testScript: {
     name = "virtualbox-${name}";
 
     machine = { lib, config, ... }: {
