From: "Stefan Kuhn" <stefan@kuhn.bayern>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd: Add suspend-then-hibernate
Date: Tue, 26 Mar 2019 20:49:56 +0000
Message-ID: <58404.patch.3cd3c26c201b@nixpkgs.nixlore.dev>
In-Reply-To: <58404@nixpkgs.nixlore.dev>
References: <58404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58404/commits/3cd3c26c201b4d413bc11e9552d71a7776f87862
X-GitHub-Login: Semptic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit enables nixos to use suspend-then-hibernate.
This adds suspend-then-hibernate systemd service/target and
also adds the according settings for sleep.conf.
---
 nixos/modules/system/boot/systemd.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 18ee2ef1b8f5..c1ccb20887c9 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -108,11 +108,13 @@ let
       # Hibernate / suspend.
       "hibernate.target"
       "suspend.target"
+      "suspend-then-hibernate.target"
       "sleep.target"
       "hybrid-sleep.target"
       "systemd-hibernate.service"
       "systemd-hybrid-sleep.service"
       "systemd-suspend.service"
+      "systemd-suspend-then-hibernate.service"
 
       # Reboot stuff.
       "reboot.target"
@@ -673,6 +675,28 @@ in
       '';
     };
 
+    services.sleep.hibernateDelaySec = mkOption {
+      default = 3600;
+      type = types.int;
+      description = ''
+        The amount of time in seconds that will pass before the system is automatically
+        put into hibernate when using 
+        <link xlink:href="https://www.freedesktop.org/software/systemd/man/systemd-suspend-then-hibernate.service.html">
+        systemd-suspend-then-hibernate.service(8)</link>.
+      '';
+    };
+
+    services.sleep.extraConfig = mkOption {
+      default = "";
+      type = types.lines;
+      example = "AllowHybridSleep=no";
+      description = ''
+        Extra config options for systemd-sleep.conf. See
+        <link xlink:href="https://www.freedesktop.org/software/systemd/man/systemd-sleep.conf.html">
+        systemd-sleep.conf(5)</link> for available options.
+      '';
+    };
+
     systemd.tmpfiles.rules = mkOption {
       type = types.listOf types.str;
       default = [];
@@ -819,6 +843,8 @@ in
 
       "systemd/sleep.conf".text = ''
         [Sleep]
+        HibernateDelaySec=${toString config.services.sleep.hibernateDelaySec}
+        ${config.services.sleep.extraConfig}
       '';
 
       "tmpfiles.d/systemd.conf".source = "${systemd}/example/tmpfiles.d/systemd.conf";
