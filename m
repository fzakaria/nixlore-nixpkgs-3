From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] services.mopidy.configuration is required
Date: Sat, 30 Jul 2016 18:10:19 +0000
Message-ID: <17385.patch.d9233d070956@nixpkgs.nixlore.dev>
In-Reply-To: <17385@nixpkgs.nixlore.dev>
References: <17385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17385/commits/d9233d0709560a8617256d7e52a8aaf09aa5bdd5
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #17381
---
 nixos/modules/services/audio/mopidy.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/audio/mopidy.nix b/nixos/modules/services/audio/mopidy.nix
index 9981b065f28d..49d64a3127fc 100644
--- a/nixos/modules/services/audio/mopidy.nix
+++ b/nixos/modules/services/audio/mopidy.nix
@@ -70,6 +70,11 @@ in {
   ###### implementation
 
   config = mkIf cfg.enable {
+    assertions = [
+      { assertion = cfg.configuration != "" && cfg.configuration != null;
+        message = "services.mopidy.configuration must be set";
+      }
+    ];
 
     systemd.services.mopidy = {
       wantedBy = [ "multi-user.target" ];
