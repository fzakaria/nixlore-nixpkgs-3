From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] isponsorblocktv: use DynamicUser
Date: Fri, 17 Jul 2026 19:49:14 +0000
Message-ID: <543034.patch.73f2eaa6585f@nixpkgs.nixlore.dev>
In-Reply-To: <543034@nixpkgs.nixlore.dev>
References: <543034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543034/commits/73f2eaa6585f72d1efdf56e3c45401c008dd6fa5
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 +-
 .../services/networking/isponsorblocktv.nix   | 22 ++++---------------
 2 files changed, 5 insertions(+), 19 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 3e7a55264460..b048c843fd34 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -247,7 +247,7 @@
 
 - [ollaya](https://ollaya.dev), a server for local decision models, with an Ollama-style CLI and a TypeSafe-compatible API. Available as [services.ollaya](#opt-services.ollaya.enable).
 
-- [isponsorblocktv](https://github.com/dmunozv04/iSponsorBlockTV), an application that connects to your YouTube TV app and automatically skips segments (like Sponsors or intros) in YouTube videos using the SponsorBlock API. Available as [services.isponsorblocktv](#opt-services.isponsorblocktv.enable), which adds a dedicated user and group, a systemd service for the main program, and its setup script `isponsorblocktv-setup` package, which needs to be run manually. See [upstream usage doc](https://github.com/dmunozv04/iSponsorBlockTV#usage)
+- [isponsorblocktv](https://github.com/dmunozv04/iSponsorBlockTV), an application that connects to your YouTube TV app and automatically skips segments (like Sponsors or intros) in YouTube videos using the SponsorBlock API. Available as [services.isponsorblocktv](#opt-services.isponsorblocktv.enable), which runs with a dynamically allocated user and provides a systemd service for the main program, and a setup script `isponsorblocktv-setup` package, which needs to be run manually. See [upstream usage doc](https://github.com/dmunozv04/iSponsorBlockTV#usage)
 
 - [Spotify Soloist](https://developer.spotify.com/documentation/soloist), a headless Spotify Connect client. Available as [services.soloist](#opt-services.soloist.enable).
 
diff --git a/nixos/modules/services/networking/isponsorblocktv.nix b/nixos/modules/services/networking/isponsorblocktv.nix
index f5afe1145c2d..d92c9e88af67 100644
--- a/nixos/modules/services/networking/isponsorblocktv.nix
+++ b/nixos/modules/services/networking/isponsorblocktv.nix
@@ -8,19 +8,17 @@ let
   cfg = config.services.isponsorblocktv;
   systemd-run = lib.getExe' pkgs.systemd "systemd-run";
   isponsorblocktv-pkg = lib.getExe cfg.package;
-  # The setup package needs to be run manually. See https://github.com/dmunozv04/iSponsorBlockTV#usage
+
+  # The setup service needs to be run manually. See https://github.com/dmunozv04/iSponsorBlockTV#usage
   isponsorblocktv-setup = ''
     exec ${systemd-run} \
       --pty \
       --wait \
-      --unit=isponsorblocktv-setup \
       --description="iSponsorBlockTV CLI configurator" \
-      --property=User=isponsorblocktv \
-      --property=Group=isponsorblocktv \
+      --property=DynamicUser=yes \
       --property=WorkingDirectory=/var/lib/isponsorblocktv \
       --property=StateDirectory=isponsorblocktv \
       --property=StateDirectoryMode=0700 \
-      --property=ReadWritePaths=/var/lib/isponsorblocktv \
       --property=ProtectSystem=strict \
       --property=ProtectHome=yes \
       --property=PrivateTmp=yes \
@@ -61,14 +59,6 @@ in
       (pkgs.writeShellScriptBin "isponsorblocktv-setup" isponsorblocktv-setup)
     ];
 
-    users.users.isponsorblocktv = {
-      isSystemUser = true;
-      group = "isponsorblocktv";
-      description = "iSponsorBlockTV service account";
-    };
-
-    users.groups.isponsorblocktv = { };
-
     systemd.services.isponsorblocktv = {
       description = "iSponsorBlockTV - SponsorBlock client for YouTube TV";
       documentation = [ "https://github.com/dmunozv04/iSponsorBlockTV" ];
@@ -83,12 +73,9 @@ in
         ExecStart = "${isponsorblocktv-pkg} --data /var/lib/isponsorblocktv";
         WorkingDirectory = "/var/lib/isponsorblocktv";
 
-        User = "isponsorblocktv";
-        Group = "isponsorblocktv";
-
+        DynamicUser = true;
         StateDirectory = "isponsorblocktv"; # /var/lib/isponsorblocktv
         StateDirectoryMode = "0700";
-        RuntimeDirectoryMode = "0700";
 
         Restart = "always";
         RestartSec = "10s";
@@ -99,7 +86,6 @@ in
         ProtectHome = true;
         PrivateTmp = true;
         PrivateDevices = true;
-        ReadWritePaths = [ "/var/lib/isponsorblocktv" ];
 
         NoNewPrivileges = true;
         CapabilityBoundingSet = "";
