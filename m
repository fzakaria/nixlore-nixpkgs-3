From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/* don't pick up impure overlays
Date: Sat, 07 Dec 2019 19:51:51 +0000
Message-ID: <75170.patch.98e66ddda392@nixpkgs.nixlore.dev>
In-Reply-To: <75170@nixpkgs.nixlore.dev>
References: <75170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75170/commits/98e66ddda392cd8383fbc4fb5418629d2fccba74
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many nixos tests import nixpkgs but don't specify the overlays argument.
That means nixpkgs will look for overlays in impure $HOME etc. Fix it by
passing overlays = [].

A few tests even imported <nixpkgs> instead of the current nixpkgs
(relative path). Fix those while at it.
---
 nixos/tests/boot.nix                        | 3 ++-
 nixos/tests/buildbot.nix                    | 3 ++-
 nixos/tests/certmgr.nix                     | 3 ++-
 nixos/tests/chromium.nix                    | 3 ++-
 nixos/tests/cloud-init.nix                  | 3 ++-
 nixos/tests/common/letsencrypt/mkcerts.nix  | 2 +-
 nixos/tests/ec2.nix                         | 3 ++-
 nixos/tests/elk.nix                         | 3 ++-
 nixos/tests/gitea.nix                       | 3 ++-
 nixos/tests/hydra/default.nix               | 3 ++-
 nixos/tests/installed-tests/default.nix     | 3 ++-
 nixos/tests/installer.nix                   | 3 ++-
 nixos/tests/kafka.nix                       | 3 ++-
 nixos/tests/kerberos/default.nix            | 2 +-
 nixos/tests/keymap.nix                      | 3 ++-
 nixos/tests/kubernetes/base.nix             | 3 ++-
 nixos/tests/kubernetes/dns.nix              | 5 ++++-
 nixos/tests/kubernetes/e2e.nix              | 5 ++++-
 nixos/tests/kubernetes/rbac.nix             | 5 ++++-
 nixos/tests/matomo.nix                      | 6 ++++--
 nixos/tests/networking.nix                  | 3 ++-
 nixos/tests/nextcloud/default.nix           | 3 ++-
 nixos/tests/openstack-image.nix             | 3 ++-
 nixos/tests/postgresql-wal-receiver.nix     | 3 ++-
 nixos/tests/postgresql.nix                  | 3 ++-
 nixos/tests/predictable-interface-names.nix | 3 ++-
 nixos/tests/prometheus-exporters.nix        | 3 ++-
 nixos/tests/redmine.nix                     | 3 ++-
 nixos/tests/rspamd.nix                      | 3 ++-
 nixos/tests/rsyslogd.nix                    | 3 ++-
 nixos/tests/run-in-machine.nix              | 3 ++-
 nixos/tests/sddm.nix                        | 3 ++-
 nixos/tests/solr.nix                        | 3 ++-
 nixos/tests/virtualbox.nix                  | 3 ++-
 nixos/tests/zfs.nix                         | 3 ++-
 35 files changed, 76 insertions(+), 36 deletions(-)

diff --git a/nixos/tests/boot.nix b/nixos/tests/boot.nix
index c5040f3b31fb..a57ed6ec0dfc 100644
--- a/nixos/tests/boot.nix
+++ b/nixos/tests/boot.nix
@@ -1,6 +1,7 @@
 { system ? builtins.currentSystem,
   config ? {},
-  pkgs ? import ../.. { inherit system config; }
+  overlays ? [],
+  pkgs ? import ../.. { inherit system config overlays; }
 }:
 
 with import ../lib/testing-python.nix { inherit system pkgs; };
diff --git a/nixos/tests/buildbot.nix b/nixos/tests/buildbot.nix
index f5c8c4863b6f..15dac4f9e7cc 100644
--- a/nixos/tests/buildbot.nix
+++ b/nixos/tests/buildbot.nix
@@ -1,6 +1,7 @@
 { system ? builtins.currentSystem,
   config ? {},
-  pkgs ? import ../.. { inherit system config; }
+  overlays ? [],
+  pkgs ? import ../.. { inherit system config overlays; }
 }:
 
 with import ../lib/testing.nix { inherit system pkgs; };
diff --git a/nixos/tests/certmgr.nix b/nixos/tests/certmgr.nix
index cb69f35e862f..67acaeaf53ec 100644
--- a/nixos/tests/certmgr.nix
+++ b/nixos/tests/certmgr.nix
@@ -1,6 +1,7 @@
 { system ? builtins.currentSystem,
   config ? {},
-  pkgs ? import ../.. { inherit system config; }
+  overlays ? [],
+  pkgs ? import ../.. { inherit system config overlays; }
 }:
 
 with import ../lib/testing-python.nix { inherit system pkgs; };
diff --git a/nixos/tests/chromium.nix b/nixos/tests/chromium.nix
index af5db2a3dbe1..7668d727a570 100644
--- a/nixos/tests/chromium.nix
+++ b/nixos/tests/chromium.nix
@@ -1,6 +1,7 @@
 { system ? builtins.currentSystem
 , config ? {}
-, pkgs ? import ../.. { inherit system config; }
+, overlays ? []
+, pkgs ? import ../.. { inherit system config overlays; }
 , channelMap ? {
     stable = pkgs.chromium;
     beta   = pkgs.chromiumBeta;
diff --git a/nixos/tests/cloud-init.nix b/nixos/tests/cloud-init.nix
index aafa6e24e84a..833783edbfdf 100644
--- a/nixos/tests/cloud-init.nix
+++ b/nixos/tests/cloud-init.nix
@@ -1,6 +1,7 @@
 { system ? builtins.currentSystem,
   config ? {},
-  pkgs ? import ../.. { inherit system config; }
+  overlays ? [],
+  pkgs ? import ../.. { inherit system config overlays; }
 }:
 
 with import ../lib/testing-python.nix { inherit system pkgs; };
diff --git a/nixos/tests/common/letsencrypt/mkcerts.nix b/nixos/tests/common/letsencrypt/mkcerts.nix
index e7ac2bae46bd..f5ec9e6bfb96 100644
--- a/nixos/tests/common/letsencrypt/mkcerts.nix
+++ b/nixos/tests/common/letsencrypt/mkcerts.nix
@@ -1,4 +1,4 @@
-{ pkgs ? import <nixpkgs> {}
+{ pkgs ? import ../../../.. { config = {}; overlays = []; }
 , lib ? pkgs.lib
 
 , domains ? [ "acme-v02.api.letsencrypt.org" "letsencrypt.org" ]
diff --git a/nixos/tests/ec2.nix b/nixos/tests/ec2.nix
index 384fce67c227..ecfdc4924b74 100644
--- a/nixos/tests/ec2.nix
+++ b/nixos/tests/ec2.nix
@@ -1,6 +1,7 @@
 { system ? builtins.currentSystem,
   config ? {},
-  pkgs ? import ../.. { inherit system config; }
+  overlays ? [],
+  pkgs ? import ../.. { inherit system config overlays; }
 }:
 
 with import ../lib/testing.nix { inherit system pkgs; };
diff --git a/nixos/tests/elk.nix b/nixos/tests/elk.nix
index b33d98b85d69..ef62d917498f 100644
--- a/nixos/tests/elk.nix
+++ b/nixos/tests/elk.nix
@@ -1,6 +1,7 @@
 { system ? builtins.currentSystem,
   config ? {},
-  pkgs ? import ../.. { inherit system config; },
+  overlays ? [],
+  pkgs ? import ../.. { inherit system config overlays; }
   enableUnfree ? false
   # To run the test on the unfree ELK use the folllowing command:
   # NIXPKGS_ALLOW_UNFREE=1 nix-build nixos/tests/elk.nix -A ELK-6 --arg enableUnfree true
diff --git a/nixos/tests/gitea.nix b/nixos/tests/gitea.nix
index ffbc07cfbb21..14b2046773e5 100644
--- a/nixos/tests/gitea.nix
+++ b/nixos/tests/gitea.nix
@@ -1,6 +1,7 @@
 { system ? builtins.currentSystem,
   config ? {},
-  pkgs ? import ../.. { inherit system config; }
+  overlays ? [],
+  pkgs ? import ../.. { inherit system config overlays; }
 }:
 
 with import ../lib/testing-python.nix { inherit system pkgs; };
diff --git a/nixos/tests/hydra/default.nix b/nixos/tests/hydra/default.nix
index 6ca05a2c7797..b45cd08a4b7c 100644
--- a/nixos/tests/hydra/default.nix
+++ b/nixos/tests/hydra/default.nix
@@ -1,6 +1,7 @@
 { system ? builtins.currentSystem
 , config ? { }
-, pkgs ? import ../../.. { inherit system config; }
+, overlays ? []
+, pkgs ? import ../../.. { inherit system config overlays; }
 }:
 
 let
diff --git a/nixos/tests/installed-tests/default.nix b/nixos/tests/installed-tests/default.nix
index 8e997ee4aeb9..88e459f1071a 100644
--- a/nixos/tests/installed-tests/default.nix
+++ b/nixos/tests/installed-tests/default.nix
@@ -3,7 +3,8 @@
 
 { system ? builtins.currentSystem,
   config ? {},
-  pkgs ? import ../../.. { inherit system config; }
+  overlays ? [],
+  pkgs ? import ../../.. { inherit system config overlays; }
 }:
 
 with import ../../lib/testing-python.nix { inherit system pkgs; };
diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index eb1f4f192dd1..a4b792a79c53 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -1,6 +1,7 @@
 { system ? builtins.currentSystem,
   config ? {},
-  pkgs ? import ../.. { inherit system config; }
+  overlays ? [],
+  pkgs ? import ../.. { inherit system config overlays; }
 }:
 
 with import ../lib/testing.nix { inherit system pkgs; };
diff --git a/nixos/tests/kafka.nix b/nixos/tests/kafka.nix
index 48ca98da8fa1..c4102dd3bcad 100644
--- a/nixos/tests/kafka.nix
+++ b/nixos/tests/kafka.nix
@@ -1,6 +1,7 @@
 { system ? builtins.currentSystem,
   config ? {},
-  pkgs ? import ../.. { inherit system config; }
+  overlays ? [],
+  pkgs ? import ../.. { inherit system config overlays; }
 }:
 
 with import ../lib/testing.nix { inherit system pkgs; };
diff --git a/nixos/tests/kerberos/default.nix b/nixos/tests/kerberos/default.nix
index f2f1a438918c..bcbcae33ca26 100644
--- a/nixos/tests/kerberos/default.nix
+++ b/nixos/tests/kerberos/default.nix
@@ -1,5 +1,5 @@
 { system ? builtins.currentSystem
-, pkgs ? import ../../.. { inherit system; }
+, pkgs ? import ../../.. { inherit system; config = {}; overlays = []; }
 }:
 {
   mit = import ./mit.nix { inherit system pkgs; };
diff --git a/nixos/tests/keymap.nix b/nixos/tests/keymap.nix
index 2b4c1ab7b052..6677b5236410 100644
--- a/nixos/tests/keymap.nix
+++ b/nixos/tests/keymap.nix
@@ -1,6 +1,7 @@
 { system ? builtins.currentSystem,
   config ? {},
-  pkgs ? import ../.. { inherit system config; }
+  overlays ? [],
+  pkgs ? import ../.. { inherit system config overlays; }
 }:
 
 with import ../lib/testing.nix { inherit system pkgs; };
diff --git a/nixos/tests/kubernetes/base.nix b/nixos/tests/kubernetes/base.nix
index adb736506895..fc1de5d34408 100644
--- a/nixos/tests/kubernetes/base.nix
+++ b/nixos/tests/kubernetes/base.nix
@@ -1,6 +1,7 @@
 { system ? builtins.currentSystem,
   config ? {},
-  pkgs ? import ../../.. { inherit system config; }
+  overlays ? [],
+  pkgs ? import ../../.. { inherit system config overlays; }
 }:
 
 with import ../../lib/testing.nix { inherit system pkgs; };
diff --git a/nixos/tests/kubernetes/dns.nix b/nixos/tests/kubernetes/dns.nix
index 46bcb01a5265..fcce32cd610a 100644
--- a/nixos/tests/kubernetes/dns.nix
+++ b/nixos/tests/kubernetes/dns.nix
@@ -1,4 +1,7 @@
-{ system ? builtins.currentSystem, pkgs ? import <nixpkgs> { inherit system; } }:
+{ system ? builtins.currentSystem
+, pkgs ? import ../../.. { inherit system; config = {}; overlays = []; }
+}:
+
 with import ./base.nix { inherit system; };
 let
   domain = "my.zyx";
diff --git a/nixos/tests/kubernetes/e2e.nix b/nixos/tests/kubernetes/e2e.nix
index 175d8413045e..d805e713d4f1 100644
--- a/nixos/tests/kubernetes/e2e.nix
+++ b/nixos/tests/kubernetes/e2e.nix
@@ -1,4 +1,7 @@
-{ system ? builtins.currentSystem, pkgs ? import <nixpkgs> { inherit system; } }:
+{ system ? builtins.currentSystem
+, pkgs ? import ../../.. { inherit system; config = {}; overlays = []; }
+}:
+
 with import ./base.nix { inherit system; };
 let
   domain = "my.zyx";
diff --git a/nixos/tests/kubernetes/rbac.nix b/nixos/tests/kubernetes/rbac.nix
index 3ce7adcd0d71..a9cd49bb249a 100644
--- a/nixos/tests/kubernetes/rbac.nix
+++ b/nixos/tests/kubernetes/rbac.nix
@@ -1,4 +1,7 @@
-{ system ? builtins.currentSystem, pkgs ? import <nixpkgs> { inherit system; } }:
+{ system ? builtins.currentSystem
+, pkgs ? import ../../.. { inherit system; config = {}; overlays = []; }
+}:
+
 with import ./base.nix { inherit system; };
 let
 
diff --git a/nixos/tests/matomo.nix b/nixos/tests/matomo.nix
index 2bea237c8bdd..5cac0dbc6fa7 100644
--- a/nixos/tests/matomo.nix
+++ b/nixos/tests/matomo.nix
@@ -1,5 +1,7 @@
-{ system ? builtins.currentSystem, config ? { }
-, pkgs ? import ../.. { inherit system config; } }:
+{ system ? builtins.currentSystem
+, config ? { }
+, overlays ? []
+, pkgs ? import ../.. { inherit system config overlays; } }:
 
 with import ../lib/testing-python.nix { inherit system pkgs; };
 with pkgs.lib;
diff --git a/nixos/tests/networking.nix b/nixos/tests/networking.nix
index e0585d8f1bb4..5810192acb67 100644
--- a/nixos/tests/networking.nix
+++ b/nixos/tests/networking.nix
@@ -1,6 +1,7 @@
 { system ? builtins.currentSystem
 , config ? {}
-, pkgs ? import ../.. { inherit system config; }
+, overlays ? []
+, pkgs ? import ../.. { inherit system config overlays; }
 # bool: whether to use networkd in the tests
 , networkd }:
 
diff --git a/nixos/tests/nextcloud/default.nix b/nixos/tests/nextcloud/default.nix
index e4c7a70606cf..40bdfd05dbf6 100644
--- a/nixos/tests/nextcloud/default.nix
+++ b/nixos/tests/nextcloud/default.nix
@@ -1,6 +1,7 @@
 { system ? builtins.currentSystem,
   config ? {},
-  pkgs ? import ../../.. { inherit system config; }
+  overlays ? [],
+  pkgs ? import ../../.. { inherit system config overlays; }
 }:
 {
   basic = import ./basic.nix { inherit system pkgs; };
diff --git a/nixos/tests/openstack-image.nix b/nixos/tests/openstack-image.nix
index d0225016ab76..0c699380c7d7 100644
--- a/nixos/tests/openstack-image.nix
+++ b/nixos/tests/openstack-image.nix
@@ -1,6 +1,7 @@
 { system ? builtins.currentSystem,
   config ? {},
-  pkgs ? import ../.. { inherit system config; }
+  overlays ? [],
+  pkgs ? import ../.. { inherit system config overlays; }
 }:
 
 with import ../lib/testing.nix { inherit system pkgs; };
diff --git a/nixos/tests/postgresql-wal-receiver.nix b/nixos/tests/postgresql-wal-receiver.nix
index 791b041ba95b..95f635fc461c 100644
--- a/nixos/tests/postgresql-wal-receiver.nix
+++ b/nixos/tests/postgresql-wal-receiver.nix
@@ -1,6 +1,7 @@
 { system ? builtins.currentSystem
 , config ? { }
-, pkgs ? import ../.. { inherit system config; } }:
+, overlays ? []
+, pkgs ? import ../.. { inherit system config overlays; } }:
 
 with import ../lib/testing.nix { inherit system pkgs; };
 with pkgs.lib;
diff --git a/nixos/tests/postgresql.nix b/nixos/tests/postgresql.nix
index e71c38882881..236c96b74b10 100644
--- a/nixos/tests/postgresql.nix
+++ b/nixos/tests/postgresql.nix
@@ -1,6 +1,7 @@
 { system ? builtins.currentSystem,
   config ? {},
-  pkgs ? import ../.. { inherit system config; }
+  overlays ? [],
+  pkgs ? import ../.. { inherit system config overlays; }
 }:
 
 with import ../lib/testing-python.nix { inherit system pkgs; };
diff --git a/nixos/tests/predictable-interface-names.nix b/nixos/tests/predictable-interface-names.nix
index 83883477a5cc..b8ef34be0bae 100644
--- a/nixos/tests/predictable-interface-names.nix
+++ b/nixos/tests/predictable-interface-names.nix
@@ -1,6 +1,7 @@
 { system ? builtins.currentSystem,
   config ? {},
-  pkgs ? import ../.. { inherit system config; }
+  overlays ? [],
+  pkgs ? import ../.. { inherit system config overlays; }
 }:
 
 let
diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
index 563f24726477..bcad02364b30 100644
--- a/nixos/tests/prometheus-exporters.nix
+++ b/nixos/tests/prometheus-exporters.nix
@@ -1,6 +1,7 @@
 { system ? builtins.currentSystem
 , config ? {}
-, pkgs ? import ../.. { inherit system config; }
+, overlays ? []
+, pkgs ? import ../.. { inherit system config overlays; }
 }:
 
 let
diff --git a/nixos/tests/redmine.nix b/nixos/tests/redmine.nix
index f0f4cbf6a21c..fa7491f38708 100644
--- a/nixos/tests/redmine.nix
+++ b/nixos/tests/redmine.nix
@@ -1,6 +1,7 @@
 { system ? builtins.currentSystem,
   config ? {},
-  pkgs ? import ../.. { inherit system config; }
+  overlays ? [],
+  pkgs ? import ../.. { inherit system config overlays; }
 }:
 
 with import ../lib/testing.nix { inherit system pkgs; };
diff --git a/nixos/tests/rspamd.nix b/nixos/tests/rspamd.nix
index 0cc94728f80a..31347a0cf3d0 100644
--- a/nixos/tests/rspamd.nix
+++ b/nixos/tests/rspamd.nix
@@ -1,6 +1,7 @@
 { system ? builtins.currentSystem,
   config ? {},
-  pkgs ? import ../.. { inherit system config; }
+  overlays ? [],
+  pkgs ? import ../.. { inherit system config overlays; }
 }:
 
 with import ../lib/testing.nix { inherit system pkgs; };
diff --git a/nixos/tests/rsyslogd.nix b/nixos/tests/rsyslogd.nix
index f17e61814c5e..bcee1e7d16c3 100644
--- a/nixos/tests/rsyslogd.nix
+++ b/nixos/tests/rsyslogd.nix
@@ -1,6 +1,7 @@
 { system ? builtins.currentSystem,
   config ? {},
-  pkgs ? import ../.. { inherit system config; }
+  overlays ? [],
+  pkgs ? import ../.. { inherit system config overlays; }
 }:
 
 with import ../lib/testing.nix { inherit system pkgs; };
diff --git a/nixos/tests/run-in-machine.nix b/nixos/tests/run-in-machine.nix
index 339a4b9a7404..170900510c22 100644
--- a/nixos/tests/run-in-machine.nix
+++ b/nixos/tests/run-in-machine.nix
@@ -1,6 +1,7 @@
 { system ? builtins.currentSystem,
   config ? {},
-  pkgs ? import ../.. { inherit system config; }
+  overlays ? [],
+  pkgs ? import ../.. { inherit system config config; }
 }:
 
 with import ../lib/testing.nix { inherit system pkgs; };
diff --git a/nixos/tests/sddm.nix b/nixos/tests/sddm.nix
index 4bdcd701dcf1..e83dbda71200 100644
--- a/nixos/tests/sddm.nix
+++ b/nixos/tests/sddm.nix
@@ -1,6 +1,7 @@
 { system ? builtins.currentSystem,
   config ? {},
-  pkgs ? import ../.. { inherit system config; }
+  overlays ? [],
+  pkgs ? import ../.. { inherit system config overlays; }
 }:
 
 with import ../lib/testing-python.nix { inherit system pkgs; };
diff --git a/nixos/tests/solr.nix b/nixos/tests/solr.nix
index 2108e851bc59..46a97c25699f 100644
--- a/nixos/tests/solr.nix
+++ b/nixos/tests/solr.nix
@@ -1,6 +1,7 @@
 { system ? builtins.currentSystem,
   config ? {},
-  pkgs ? import ../.. { inherit system config; }
+  overlays ? [],
+  pkgs ? import ../.. { inherit system config overlays; }
 }:
 
 with import ../lib/testing.nix { inherit system pkgs; };
diff --git a/nixos/tests/virtualbox.nix b/nixos/tests/virtualbox.nix
index 32637d2c1efe..216062af50ae 100644
--- a/nixos/tests/virtualbox.nix
+++ b/nixos/tests/virtualbox.nix
@@ -1,6 +1,7 @@
 { system ? builtins.currentSystem,
   config ? {},
-  pkgs ? import ../.. { inherit system config; },
+  overlays ? [],
+  pkgs ? import ../.. { inherit system config overlays; },
   debug ? false,
   enableUnfree ? false,
   # Nested KVM virtualization (https://www.linux-kvm.org/page/Nested_Guests)
diff --git a/nixos/tests/zfs.nix b/nixos/tests/zfs.nix
index 8f844aca4160..48f21568e0be 100644
--- a/nixos/tests/zfs.nix
+++ b/nixos/tests/zfs.nix
@@ -1,6 +1,7 @@
 { system ? builtins.currentSystem,
   config ? {},
-  pkgs ? import ../.. { inherit system config; }
+  overlays ? [],
+  pkgs ? import ../.. { inherit system config overlays; }
 }:
 
 with import ../lib/testing.nix { inherit system pkgs; };
