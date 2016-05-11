From: "Kranium Gikos Mendoza" <kranium@gikos.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: reintroduce sshd uid
Date: Wed, 11 May 2016 18:38:35 +0000
Message-ID: <15391.patch.64696c89a96e@nixpkgs.nixlore.dev>
In-Reply-To: <15391@nixpkgs.nixlore.dev>
References: <15391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15391/commits/64696c89a96e9588149b05141da2f2b949d51891
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix                     | 2 ++
 nixos/modules/services/networking/ssh/sshd.nix | 1 +
 2 files changed, 3 insertions(+)

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 8ee13fea7790..60d3a2ba5803 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -205,6 +205,7 @@
       ntp = 179;
       zabbix = 180;
       redis = 181;
+      sshd = 182;
       unifi = 183;
       uptimed = 184;
       zope2 = 185;
@@ -448,6 +449,7 @@
       #ntp = 179; # unused
       #zabbix = 180; # unused
       #redis = 181; # unused
+      #sshd = 182; # unused
       #unifi = 183; # unused
       #uptimed = 184; # unused
       #zope2 = 185; # unused
diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index 5971a5a250d3..dd197217e6c7 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -230,6 +230,7 @@ in
     users.extraUsers.sshd =
       { isSystemUser = true;
         description = "SSH privilege separation user";
+        uid = config.ids.uids.sshd;
       };
 
     services.openssh.moduliFile = mkDefault "${cfgc.package}/etc/ssh/moduli";
