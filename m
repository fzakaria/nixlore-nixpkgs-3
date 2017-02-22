From: "Ricardo M. Correia" <rcorreia@wizy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos.timezone: set TZ to :/etc/localtime
Date: Wed, 22 Feb 2017 14:21:59 +0000
Message-ID: <23078.patch.27bfcf4c087f@nixpkgs.nixlore.dev>
In-Reply-To: <23078@nixpkgs.nixlore.dev>
References: <23078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23078/commits/27bfcf4c087f373d1d7d238c843d711b850d91c0
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This prevents glibc from calling stat() every time localtime() is
called.
This could be a significant performance problem if /etc is on an NFS
filesystem.

For systemd services, we point TZ to the actual time zone file instead
of the /etc/localtime symlink so that systemd services are restarted
if the time zone is changed.

Fixes #23053
---
 nixos/modules/config/timezone.nix | 26 ++++++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/config/timezone.nix b/nixos/modules/config/timezone.nix
index 39a45042c6cc..bf52a1aacb41 100644
--- a/nixos/modules/config/timezone.nix
+++ b/nixos/modules/config/timezone.nix
@@ -6,6 +6,8 @@ let
 
   tzdir = "${pkgs.tzdata}/share/zoneinfo";
 
+  timeZone = "/etc/zoneinfo/${config.time.timeZone}";
+
 in
 
 {
@@ -35,13 +37,29 @@ in
 
   config = {
 
-    environment.sessionVariables.TZDIR = "/etc/zoneinfo";
+    environment.sessionVariables = {
+      # TZ is set to prevent glibc from calling stat() every time localtime() is called,
+      # which can be a significant performance problem if /etc is on an NFS filesystem.
+      #
+      # We point to the /etc/localtime symlink so that we don't have to re-login to pick
+      # up a time zone change.
+      TZ = ":/etc/localtime";
+      TZDIR = "/etc/zoneinfo";
+    };
+
+    systemd.globalEnvironment = {
+      # See comment above about TZ.
+      # Here, we point to the actual time zone file, instead of the /etc/localtime
+      # symlink, so that systemd services are restarted automatically when the time
+      # zone changes.
+      TZ = ":${timeZone}";
 
-    # This way services are restarted when tzdata changes.
-    systemd.globalEnvironment.TZDIR = tzdir;
+      # This way services are restarted when tzdata changes.
+      TZDIR = tzdir;
+    };
 
     environment.etc.localtime =
-      { source = "/etc/zoneinfo/${config.time.timeZone}";
+      { source = timeZone;
         mode = "direct-symlink";
       };
 
