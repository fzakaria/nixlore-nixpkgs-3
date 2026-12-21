From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gcr-ssh-agent: add assertion for yubikey-agent
Date: Mon, 21 Dec 2026 11:36:27 +0000
Message-ID: <605458.patch.1026e2e6b119@nixpkgs.nixlore.dev>
In-Reply-To: <605458@nixpkgs.nixlore.dev>
References: <605458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605458/commits/1026e2e6b1199fe9719a32080ea643e1507f3bfa
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only one ssh agent can be enabled at the same time.
Some desktop environments (like GNOME) enable gcr-ssh-agent, and then
enabling yubikey-agent does do nothing.

Add an assertion, the same way this is already done for ssh-agent, so
users know to disable gcr-ssh-agent.
---
 .../services/desktops/gnome/gcr-ssh-agent.nix | 22 ++++++++++++++-----
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix b/nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix
index eb1bad3b15c4..0ff3e6105978 100644
--- a/nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix
+++ b/nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix
@@ -10,6 +10,8 @@ let
   opts = options.services.gnome.gcr-ssh-agent;
   sshCfg = config.programs.ssh;
   sshOpts = options.programs.ssh;
+  yubikeyAgentCfg = config.services.yubikey-agent;
+  yubikeyAgentOpts = options.services.yubikey-agent;
 in
 {
   meta = {
@@ -33,12 +35,20 @@ in
   };
 
   config = lib.mkIf cfg.enable {
-    assertions = lib.singleton {
-      assertion = !sshCfg.startAgent;
-      message = ''
-        `${sshOpts.startAgent}' (defined in ${lib.showFiles sshOpts.startAgent.files}) and `${opts.enable}' (defined in ${lib.showFiles opts.enable.files}) cannot both be enabled at the same time.
-        These options conflict because only one SSH agent can be installed at a time.'';
-    };
+    assertions = [
+      {
+        assertion = !sshCfg.startAgent;
+        message = ''
+          `${sshOpts.startAgent}' (defined in ${lib.showFiles sshOpts.startAgent.files}) and `${opts.enable}' (defined in ${lib.showFiles opts.enable.files}) cannot both be enabled at the same time.
+          These options conflict because only one SSH agent can be installed at a time.'';
+      }
+      {
+        assertion = !yubikeyAgentCfg.enable;
+        message = ''
+          `${yubikeyAgentOpts.enable}` (defined in ${lib.showFiles yubikeyAgentOpts.enable.files}) and `${opts.enable}` (defined in ${lib.showFiles opts.enable.files}) cannot both be enabled at the same time.
+          These options conflict because only one SSH agent can be installed at a time.'';
+      }
+    ];
 
     systemd = {
       packages = [ cfg.package ];
