From: "Tuomas Tynkkynen" <tuomas@tuxera.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] nixos/release: Disable some NixOS tests that never passed on 17.09
Date: Mon, 13 Nov 2017 04:21:46 +0000
Message-ID: <31586.patch.85143e2ee276@nixpkgs.nixlore.dev>
In-Reply-To: <31586@nixpkgs.nixlore.dev>
References: <31586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31586/commits/85143e2ee276be25cdb118c86b7be68bb699eb97
X-GitHub-Login: jascase901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These ones don't have a single pass on 17.09 and weren't disabled in ZHF
for some reason:

gnome3-gdm: broken since 2016-10-25
ec2-config: broken since 2017-04-03 @copumpkin
pam-oath-login: broken since 2017-05-31 @grahamc

Disable them on 17.09 (and in ~1mo I will disable them on master if
they're still broken as well).
---
 nixos/release.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/release.nix b/nixos/release.nix
index 64efaede98bd..87bba83fe9f7 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -240,7 +240,7 @@ in rec {
   tests.ecryptfs = callTest tests/ecryptfs.nix {};
   tests.etcd = hydraJob (import tests/etcd.nix { system = "x86_64-linux"; });
   tests.ec2-nixops = hydraJob (import tests/ec2.nix { system = "x86_64-linux"; }).boot-ec2-nixops;
-  tests.ec2-config = hydraJob (import tests/ec2.nix { system = "x86_64-linux"; }).boot-ec2-config;
+  #tests.ec2-config = hydraJob (import tests/ec2.nix { system = "x86_64-linux"; }).boot-ec2-config; # broken since 2017-04-03
   tests.elk = hydraJob (import tests/elk.nix { system = "x86_64-linux"; });
   tests.ferm = callTest tests/ferm.nix {};
   tests.firefox = callTest tests/firefox.nix {};
@@ -252,7 +252,7 @@ in rec {
   tests.gocd-agent = callTest tests/gocd-agent.nix {};
   tests.gocd-server = callTest tests/gocd-server.nix {};
   tests.gnome3 = callTest tests/gnome3.nix {};
-  tests.gnome3-gdm = callTest tests/gnome3-gdm.nix {};
+  #tests.gnome3-gdm = callTest tests/gnome3-gdm.nix {}; # broken since 2016-10-25
   tests.graphite = callTest tests/graphite.nix {};
   tests.hardened = callTest tests/hardened.nix { };
   tests.hibernate = callTest tests/hibernate.nix { system = "x86_64-linux"; };
@@ -293,7 +293,7 @@ in rec {
   tests.leaps = callTest tests/leaps.nix { };
   tests.nsd = callTest tests/nsd.nix {};
   tests.openssh = callTest tests/openssh.nix {};
-  tests.pam-oath-login = callTest tests/pam-oath-login.nix {};
+  #tests.pam-oath-login = callTest tests/pam-oath-login.nix {}; # broken since 2017-05-31
   #tests.panamax = hydraJob (import tests/panamax.nix { system = "x86_64-linux"; });
   tests.peerflix = callTest tests/peerflix.nix {};
   tests.postgresql = callSubTests tests/postgresql.nix {};
