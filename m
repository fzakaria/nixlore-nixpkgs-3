From: "Andrew Cann" <shum@canndrew.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] trezord: more fixes
Date: Mon, 23 Jan 2017 12:39:57 +0000
Message-ID: <22054.patch.d6abf9a9beba@nixpkgs.nixlore.dev>
In-Reply-To: <22054@nixpkgs.nixlore.dev>
References: <22054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22054/commits/d6abf9a9bebadcf9dd8db3ad1b6cd19e34019842
X-GitHub-Login: canndrew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Remove static uid/gid
* Use fetchgit rather than fetchFromGitHub.
  It seems to be grapping a different version with fetchFromGGitHub for some
  reason.
* Always create a user/group named trezord
---
 nixos/modules/misc/ids.nix                  |  2 --
 nixos/modules/services/hardware/trezord.nix | 20 +++-----------------
 pkgs/servers/trezord/default.nix            |  5 ++---
 3 files changed, 5 insertions(+), 22 deletions(-)

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index e5c6e89c16ca..60e00ce874a8 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -287,7 +287,6 @@
       pdns-recursor = 269;
       kresd = 270;
       rpc = 271;
-      trezord = 269;
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
@@ -544,7 +543,6 @@
       gogs = 268;
       kresd = 270;
       #rpc = 271; # unused
-      trezord = 269;
 
       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
diff --git a/nixos/modules/services/hardware/trezord.nix b/nixos/modules/services/hardware/trezord.nix
index 83819de23056..4d8fc14f8196 100644
--- a/nixos/modules/services/hardware/trezord.nix
+++ b/nixos/modules/services/hardware/trezord.nix
@@ -16,18 +16,6 @@ in {
           Enable Trezor bridge daemon, for use with Trezor hardware bitcoin wallets.
         '';
       };
-
-      user = mkOption {
-        type = types.str;
-        default = "trezord";
-        description = "User under which Trezor bridge daemon would be running";
-      };
-
-      group = mkOption {
-        type = types.str;
-        default = "trezord";
-        description = "Group under which Trezor bridge daemon would be running";
-      };
     };
   };
   
@@ -51,20 +39,18 @@ in {
       serviceConfig = {
         Type = "simple";
         ExecStart = "${pkgs.trezord}/bin/trezord -f";
-        User = "${cfg.user}";
+        User = "trezord";
       };
     };
 
-    users.extraUsers = if cfg.user != "trezord" then {} else singleton {
+    users.extraUsers = singleton {
       name = "trezord";
       group = "trezord";
-      uid = config.ids.uids.trezord;
       description = "Trezor bridge daemon user";
     };
 
-    users.extraGroups = if cfg.group != "trezord" then {} else singleton {
+    users.extraGroups = singleton {
       name = "trezord";
-      gid = config.ids.gids.trezord;
     };
   };
 }
diff --git a/pkgs/servers/trezord/default.nix b/pkgs/servers/trezord/default.nix
index 529f9ee698c3..0fad00e882da 100644
--- a/pkgs/servers/trezord/default.nix
+++ b/pkgs/servers/trezord/default.nix
@@ -9,9 +9,8 @@ in
 stdenv.mkDerivation rec {
   name = "trezord-${version}";
 
-  src = fetchFromGitHub {
-    owner  = "trezor";
-    repo   = "trezord";
+  src = fetchgit {
+    url    = "https://github.com/trezor/trezord";
     rev    = "refs/tags/v${version}";
     sha256 = "1606j5cfngryk4q21yiga1zvc3zpx4q8vqn6ljrvr679hpvlwni4";
   };
