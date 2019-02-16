From: =?utf-8?q?Mateusz_Go=C5=82=C4=99biewski?= <mateusz@golebiewski.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/logind: Add option for HandleLidSwitchExternalPower
Date: Sat, 16 Feb 2019 23:21:21 +0000
Message-ID: <55920.patch.fb9619ca03f4@nixpkgs.nixlore.dev>
In-Reply-To: <55920@nixpkgs.nixlore.dev>
References: <55920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55920/commits/fb9619ca03f4057c8a03daa131bd8ba8fa5a48cb
X-GitHub-Login: matix2267
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default according to `man logind.conf` is to perform the same action as in
HandleLidSwitch.
---
 nixos/modules/system/boot/systemd.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 58812bf33d9b..9fdef0251d70 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -650,6 +650,18 @@ in
       '';
     };
 
+    services.logind.lidSwitchExternalPower = mkOption {
+      default = config.services.logind.lidSwitch;
+      example = "ignore";
+      type = logindHandlerType;
+
+      description = ''
+        Specifies what to do when the laptop lid is closed and the system is
+        on external power. By default use the same action as specified in
+        services.logind.lidSwitch.
+      '';
+    };
+
     systemd.user.extraConfig = mkOption {
       default = "";
       type = types.lines;
@@ -797,6 +809,7 @@ in
         KillUserProcesses=${if config.services.logind.killUserProcesses then "yes" else "no"}
         HandleLidSwitch=${config.services.logind.lidSwitch}
         HandleLidSwitchDocked=${config.services.logind.lidSwitchDocked}
+        HandleLidSwitchExternalPower=${config.services.logind.lidSwitchExternalPower}
         ${config.services.logind.extraConfig}
       '';
 
