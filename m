From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/59] cjdns test: move to module
Date: Wed, 31 Aug 2016 05:13:57 +0000
Message-ID: <18142.patch.f233a8b46197@nixpkgs.nixlore.dev>
In-Reply-To: <18142@nixpkgs.nixlore.dev>
References: <18142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142/commits/f233a8b46197f3a8f49c610f7666a5d1c8285245
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/cjdns.nix   |   4 +
 .../services/networking/tests/cjdns.nix       | 125 ++++++++++++++++++
 nixos/release.nix                             |   1 -
 nixos/tests/cjdns.nix                         | 125 ------------------
 4 files changed, 129 insertions(+), 126 deletions(-)
 create mode 100644 nixos/modules/services/networking/tests/cjdns.nix
 delete mode 100644 nixos/tests/cjdns.nix

diff --git a/nixos/modules/services/networking/cjdns.nix b/nixos/modules/services/networking/cjdns.nix
index cb00139c5f1c..6f41f97b2768 100644
--- a/nixos/modules/services/networking/cjdns.nix
+++ b/nixos/modules/services/networking/cjdns.nix
@@ -263,4 +263,8 @@ in
 
   };
 
+  meta.tests = {
+    cjdns = ./tests/cjdns.nix;
+  };
+
 }
diff --git a/nixos/modules/services/networking/tests/cjdns.nix b/nixos/modules/services/networking/tests/cjdns.nix
new file mode 100644
index 000000000000..197882b51718
--- /dev/null
+++ b/nixos/modules/services/networking/tests/cjdns.nix
@@ -0,0 +1,125 @@
+let
+  carolKey = "2d2a338b46f8e4a8c462f0c385b481292a05f678e19a2b82755258cf0f0af7e2";
+  carolPubKey = "n932l3pjvmhtxxcdrqq2qpw5zc58f01vvjx01h4dtd1bb0nnu2h0.k";
+  carolPassword = "678287829ce4c67bc8b227e56d94422ee1b85fa11618157b2f591de6c6322b52";
+  carolIp4 = "192.168.0.9";
+
+  basicConfig =
+    { config, pkgs, ... }:
+    { services.cjdns.enable = true;
+
+      # Turning off DHCP isn't very realistic but makes
+      # the sequence of address assignment less stochastic.
+      networking.useDHCP = false;
+
+      networking.interfaces.eth1.prefixLength = 24;
+      # CJDNS output is incompatible with the XML log.
+      systemd.services.cjdns.serviceConfig.StandardOutput = "null";
+      #networking.firewall.enable = true;
+      networking.firewall.allowPing = true;
+      #networking.firewall.rejectPackets = true;
+    };
+
+in
+
+{ pkgs, ...} : {
+  name = "cjdns";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ ehmry ];
+  };
+
+  nodes = rec
+    { # Alice finds peers over over ETHInterface.
+      alice =
+        { config, ... }:
+        { imports = [ basicConfig ];
+
+          services.cjdns.ETHInterface.bind = "eth1";
+
+          services.httpd.enable = true;
+          services.httpd.adminAddr = "foo@example.org";
+          networking.firewall.allowedTCPPorts = [ 80 ];
+        };
+
+      # Bob explicitly connects to Carol over UDPInterface.
+      bob =
+        { config, lib, nodes, ... }:
+
+        let carolIp4 = lib.mkForce nodes.carol.config.networking.interfaces.eth1; in
+
+          { imports = [ basicConfig ];
+
+          networking.interfaces.eth1.ipAddress = "192.168.0.2";
+
+          services.cjdns =
+            { UDPInterface =
+                { bind = "0.0.0.0:1024";
+                  connectTo."192.168.0.1:1024}" =
+                    { password = carolPassword;
+                      publicKey = carolPubKey;
+                    };
+                };
+            };
+        };
+
+      # Carol listens on ETHInterface and UDPInterface,
+      # but knows neither Alice or Bob.
+      carol =
+        { config, lib, nodes, ... }:
+          let
+            carolIp4 = (lib.mkForce nodes.carol.config.networking.interfaces.eth1);
+          in
+          { imports = [ basicConfig ];
+
+          environment.etc."cjdns.keys".text = ''
+            CJDNS_PRIVATE_KEY=${carolKey}
+            CJDNS_ADMIN_PASSWORD=FOOBAR
+          '';
+
+          networking.interfaces.eth1.ipAddress = "192.168.0.1";
+
+          services.cjdns =
+            { authorizedPasswords = [ carolPassword ];
+              ETHInterface.bind = "eth1";
+              UDPInterface.bind = "192.168.0.1:1024";
+            };
+          networking.firewall.allowedUDPPorts = [ 1024 ];
+        };
+
+    };
+
+  testScript =
+    ''
+      startAll;
+
+      $alice->waitForUnit("cjdns.service");
+      $bob->waitForUnit("cjdns.service");
+      $carol->waitForUnit("cjdns.service");
+
+      sub cjdnsIp {
+          my ($machine) = @_;
+          my $ip = (split /[ \/]+/, $machine->succeed("ip -o -6 addr show dev tun0"))[3];
+          $machine->log("has ip $ip");
+          return $ip;
+      }
+
+      my $aliceIp6 = cjdnsIp $alice;
+      my $bobIp6   = cjdnsIp $bob;
+      my $carolIp6 = cjdnsIp $carol;
+
+      # ping a few times each to let the routing table establish itself
+
+      $alice->succeed("ping6 -c 4 $carolIp6");
+      $bob->succeed("ping6 -c 4 $carolIp6");
+
+      $carol->succeed("ping6 -c 4 $aliceIp6");
+      $carol->succeed("ping6 -c 4 $bobIp6");
+
+      $alice->succeed("ping6 -c 4 $bobIp6");
+      $bob->succeed("ping6 -c 4 $aliceIp6");
+
+      $alice->waitForUnit("httpd.service");
+
+      $bob->succeed("curl --fail -g http://[$aliceIp6]");
+    '';
+}
diff --git a/nixos/release.nix b/nixos/release.nix
index be37b144c49d..796fd0cb8fd1 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -258,7 +258,6 @@ in rec {
   tests.boot = callSubTests tests/boot.nix {};
   tests.boot-stage1 = callTest tests/boot-stage1.nix {};
   tests.chromium = (callSubTests tests/chromium.nix { system = "x86_64-linux"; }).stable;
-  tests.cjdns = callTest tests/cjdns.nix {};
   tests.containers-ipv4 = callTest tests/containers-ipv4.nix {};
   tests.containers-ipv6 = callTest tests/containers-ipv6.nix {};
   tests.containers-bridge = callTest tests/containers-bridge.nix {};
diff --git a/nixos/tests/cjdns.nix b/nixos/tests/cjdns.nix
deleted file mode 100644
index f61c82b916ad..000000000000
--- a/nixos/tests/cjdns.nix
+++ /dev/null
@@ -1,125 +0,0 @@
-let
-  carolKey = "2d2a338b46f8e4a8c462f0c385b481292a05f678e19a2b82755258cf0f0af7e2";
-  carolPubKey = "n932l3pjvmhtxxcdrqq2qpw5zc58f01vvjx01h4dtd1bb0nnu2h0.k";
-  carolPassword = "678287829ce4c67bc8b227e56d94422ee1b85fa11618157b2f591de6c6322b52";
-  carolIp4 = "192.168.0.9";
-
-  basicConfig =
-    { config, pkgs, ... }:
-    { services.cjdns.enable = true;
-
-      # Turning off DHCP isn't very realistic but makes
-      # the sequence of address assignment less stochastic.
-      networking.useDHCP = false;
-
-      networking.interfaces.eth1.prefixLength = 24;
-      # CJDNS output is incompatible with the XML log.
-      systemd.services.cjdns.serviceConfig.StandardOutput = "null";
-      #networking.firewall.enable = true;
-      networking.firewall.allowPing = true;
-      #networking.firewall.rejectPackets = true;
-    };
-
-in
-
-import ./make-test.nix ({ pkgs, ...} : {
-  name = "cjdns";
-  meta = with pkgs.stdenv.lib.maintainers; {
-    maintainers = [ ehmry ];
-  };
-
-  nodes = rec
-    { # Alice finds peers over over ETHInterface.
-      alice =
-        { config, ... }:
-        { imports = [ basicConfig ];
-
-          services.cjdns.ETHInterface.bind = "eth1";
-
-          services.httpd.enable = true;
-          services.httpd.adminAddr = "foo@example.org";
-          networking.firewall.allowedTCPPorts = [ 80 ];
-        };
-
-      # Bob explicitly connects to Carol over UDPInterface.
-      bob =
-        { config, lib, nodes, ... }:
-
-        let carolIp4 = lib.mkForce nodes.carol.config.networking.interfaces.eth1; in
-
-          { imports = [ basicConfig ];
-
-          networking.interfaces.eth1.ipAddress = "192.168.0.2";
-
-          services.cjdns =
-            { UDPInterface =
-                { bind = "0.0.0.0:1024";
-                  connectTo."192.168.0.1:1024}" =
-                    { password = carolPassword;
-                      publicKey = carolPubKey;
-                    };
-                };
-            };
-        };
-
-      # Carol listens on ETHInterface and UDPInterface,
-      # but knows neither Alice or Bob.
-      carol =
-        { config, lib, nodes, ... }:
-          let
-            carolIp4 = (lib.mkForce nodes.carol.config.networking.interfaces.eth1);
-          in
-          { imports = [ basicConfig ];
-
-          environment.etc."cjdns.keys".text = ''
-            CJDNS_PRIVATE_KEY=${carolKey}
-            CJDNS_ADMIN_PASSWORD=FOOBAR
-          '';
-
-          networking.interfaces.eth1.ipAddress = "192.168.0.1";
-
-          services.cjdns =
-            { authorizedPasswords = [ carolPassword ];
-              ETHInterface.bind = "eth1";
-              UDPInterface.bind = "192.168.0.1:1024";
-            };
-          networking.firewall.allowedUDPPorts = [ 1024 ];
-        };
-
-    };
-
-  testScript =
-    ''
-      startAll;
-
-      $alice->waitForUnit("cjdns.service");
-      $bob->waitForUnit("cjdns.service");
-      $carol->waitForUnit("cjdns.service");
-
-      sub cjdnsIp {
-          my ($machine) = @_;
-          my $ip = (split /[ \/]+/, $machine->succeed("ip -o -6 addr show dev tun0"))[3];
-          $machine->log("has ip $ip");
-          return $ip;
-      }
-
-      my $aliceIp6 = cjdnsIp $alice;
-      my $bobIp6   = cjdnsIp $bob;
-      my $carolIp6 = cjdnsIp $carol;
-
-      # ping a few times each to let the routing table establish itself
-
-      $alice->succeed("ping6 -c 4 $carolIp6");
-      $bob->succeed("ping6 -c 4 $carolIp6");
-
-      $carol->succeed("ping6 -c 4 $aliceIp6");
-      $carol->succeed("ping6 -c 4 $bobIp6");
-
-      $alice->succeed("ping6 -c 4 $bobIp6");
-      $bob->succeed("ping6 -c 4 $aliceIp6");
-
-      $alice->waitForUnit("httpd.service");
-
-      $bob->succeed("curl --fail -g http://[$aliceIp6]");
-    '';
-})
