From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] some cleanup as suggested by @fpletz
Date: Tue, 25 Sep 2018 01:11:19 +0000
Message-ID: <47306.patch.4fafd8d0cb2f@nixpkgs.nixlore.dev>
In-Reply-To: <47306@nixpkgs.nixlore.dev>
References: <47306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47306/commits/4fafd8d0cb2f88363b2980d31d9d2e977a8cb261
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 4ae0d090b3ea..bc97f61746ab 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -588,7 +588,8 @@ in
     };
 
     services.journald.forwardToSyslog = mkOption {
-      default = (if config.services.rsyslogd.enable || config.services.syslog-ng.enable then true else false);
+      default = config.services.rsyslogd.enable || config.services.syslog-ng.enable;
+      defaultText = "config.services.rsyslogd.enable || config.services.syslog-ng.enable";
       type = types.bool;
       description = ''
         Whether to forward log messages to syslog.
