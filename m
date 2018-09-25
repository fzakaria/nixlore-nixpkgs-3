From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] journald: forward message to syslog by default if a syslog implementation is installed
Date: Tue, 25 Sep 2018 01:11:16 +0000
Message-ID: <47306.patch.a7c429447182@nixpkgs.nixlore.dev>
In-Reply-To: <47306@nixpkgs.nixlore.dev>
References: <47306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47306/commits/a7c429447182b8bef61f9f76d5b3bcab1337fd90
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 12e029ae57f8..011f3881c66b 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -587,6 +587,14 @@ in
       '';
     };
 
+    services.journald.forwardToSyslog = mkOption {
+      default = (if config.services.rsyslog.enable || config.services.syslog-ng.enable then true else false);
+      type = types.bool;
+      description = ''
+        Whether to forward log messages to syslog.
+      '';
+    };
+
     services.logind.extraConfig = mkOption {
       default = "";
       type = types.lines;
@@ -753,6 +761,9 @@ in
           ForwardToConsole=yes
           TTYPath=${config.services.journald.console}
         ''}
+        ${optionalString (config.services.journald.forwardToSyslog) ''
+          ForwardToSyslog=yes
+        ''}
         ${config.services.journald.extraConfig}
       '';
 
