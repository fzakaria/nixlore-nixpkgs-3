From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mattermost: only empty the temporary directory at boot
Date: Fri, 01 Jan 2027 21:03:08 +0000
Message-ID: <610292.patch.b67d2270ec42@nixpkgs.nixlore.dev>
In-Reply-To: <610292@nixpkgs.nixlore.dev>
References: <610292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610292/commits/b67d2270ec42ff9e090e3937fdbf2521abf3112b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mattermost stores uploads and unpacks plugins in this directory. A
switch that applies tmpfiles rules deleted these files while Mattermost
was using them, which made uploads and plugin installations fail.

(cherry picked from commit 0fb511b343125eaad533ba7cfcc615ff870bcca7)
---
 nixos/modules/services/web-apps/mattermost.nix | 3 ++-
 nixos/tests/mattermost/default.nix             | 5 +++++
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/mattermost.nix b/nixos/modules/services/web-apps/mattermost.nix
index 26b6ebc171a9..6bdb6ef944c5 100644
--- a/nixos/modules/services/web-apps/mattermost.nix
+++ b/nixos/modules/services/web-apps/mattermost.nix
@@ -726,8 +726,9 @@ in
         "d ${cfg.configDir} 0750 ${cfg.user} ${cfg.group} - -"
         "d ${mutableDataDir} 0750 ${cfg.user} ${cfg.group} - -"
 
+        # Empty tempDir only at boot, since a running Mattermost may be using it.
+        "R!- ${tempDir} - - - - -"
         # Make sure tempDir exists and is not a symlink.
-        "R- ${tempDir} - - - - -"
         "d= ${tempDir} 0750 ${cfg.user} ${cfg.group} - -"
 
         # Ensure that pluginUnpackDir is a directory.
diff --git a/nixos/tests/mattermost/default.nix b/nixos/tests/mattermost/default.nix
index bada462d9125..584651e7bb9b 100644
--- a/nixos/tests/mattermost/default.nix
+++ b/nixos/tests/mattermost/default.nix
@@ -385,6 +385,11 @@ in
         # Get the initial config
         expect_config(mutable, esr, '.AboutLink == "https://nixos.org" and .HelpLink == "https://search.nixos.org"')
 
+        # Reapplying tmpfiles rules should not delete files that Mattermost is using
+        mutable.succeed("touch /var/lib/mattermost/data/tmp/in-use")
+        mutable.succeed("systemctl restart systemd-tmpfiles-resetup.service")
+        mutable.succeed("test -e /var/lib/mattermost/data/tmp/in-use")
+
         # Edit the config and make a post
         set_config(
           mutable,
