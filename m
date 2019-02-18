From: =?utf-8?q?Mateusz_Go=C5=82=C4=99biewski?= <mateusz@golebiewski.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/logind: Add defaultText to config option since it's not static value.
Date: Mon, 18 Feb 2019 19:32:21 +0000
Message-ID: <56012.patch.ddcf4853866f@nixpkgs.nixlore.dev>
In-Reply-To: <56012@nixpkgs.nixlore.dev>
References: <56012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56012/commits/ddcf4853866fdce7709a60fa4afa7c5ac41984ec
X-GitHub-Login: matix2267
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 9fdef0251d70..6fd8ff443101 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -593,7 +593,7 @@ in
 
     services.journald.forwardToSyslog = mkOption {
       default = config.services.rsyslogd.enable || config.services.syslog-ng.enable;
-      defaultText = "config.services.rsyslogd.enable || config.services.syslog-ng.enable";
+      defaultText = "services.rsyslogd.enable || services.syslog-ng.enable";
       type = types.bool;
       description = ''
         Whether to forward log messages to syslog.
@@ -652,6 +652,7 @@ in
 
     services.logind.lidSwitchExternalPower = mkOption {
       default = config.services.logind.lidSwitch;
+      defaultText = "services.logind.lidSwitch";
       example = "ignore";
       type = logindHandlerType;
 
