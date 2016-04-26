From: "Christian Theune" <ct@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] Review our GIDs, document them a bit and fit them into new scheme on NixOS.
Date: Tue, 26 Apr 2016 09:01:36 +0000
Message-ID: <14995.patch.e61604d4ecdd@nixpkgs.nixlore.dev>
In-Reply-To: <14995@nixpkgs.nixlore.dev>
References: <14995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14995/commits/e61604d4ecddb54d77ac7527b9bce8c1c7fb2d0d
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re #20505
---
 nixos/modules/flyingcircus/platform/user.nix | 21 +++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/flyingcircus/platform/user.nix b/nixos/modules/flyingcircus/platform/user.nix
index bb18091b2394..3eff33dcd6d6 100644
--- a/nixos/modules/flyingcircus/platform/user.nix
+++ b/nixos/modules/flyingcircus/platform/user.nix
@@ -4,14 +4,14 @@
 #
 # UID ranges
 #
-# 30.000 - 30.999: reserved for nixbldXX and nixos stuff
-# 31.000 - 31.999: reserved for Flying Circus-specific system user
+# 30.000 - 30.999: reserved for nixbldXX and NixOS stuff
+# 31.000 - 65.534: reserved for Flying Circus-specific system user
 #
 #
 # GID ranges
 #
-# 30.000 - 31.000: reserved for nixos-specific stuff
-# 31.000 - 31.999: reserved for Flying Circus-specific system groups
+# 30.000 - 31.000: reserved for NixOS-specific stuff
+# 31.000 - 65.534: reserved for Flying Circus-specific system groups
 
 let
 
@@ -95,7 +95,7 @@ let
           (permission: {
             name = permission.name;
             value = {
-              gid = permission.id;
+              gid = config.ids.gids.${permission.name};
             };
           })
           permissions));
@@ -142,6 +142,8 @@ in
   config = {
 
     ids.uids = {
+
+      # Our custom services
       sensuserver = 31001;
       sensuapi = 31002;
       uchiwa = 31003;
@@ -152,10 +154,19 @@ in
       # The generic 'service' GID is different from Gentoo.
       # But 101 is already used in NixOS.
       service = 900;
+
+      # Our permissions
+      login = 500;
+      code = 501;
+      stats = 502;
+      sudo-srv = 503;
+
+      # Our custom services
       sensuserver = 31001;
       sensuapi = 31002;
       uchiwa = 31003;
       sensuclient = 31004;
+
     };
 
     security.pam.services.sshd.showMotd = true;
