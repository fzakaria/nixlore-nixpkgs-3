From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] fixed a typo
Date: Tue, 25 Sep 2018 01:11:17 +0000
Message-ID: <47306.patch.f0b711951ff0@nixpkgs.nixlore.dev>
In-Reply-To: <47306@nixpkgs.nixlore.dev>
References: <47306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47306/commits/f0b711951ff0d467d84180f9dcaa17159b86bd37
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 011f3881c66b..4ae0d090b3ea 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -588,7 +588,7 @@ in
     };
 
     services.journald.forwardToSyslog = mkOption {
-      default = (if config.services.rsyslog.enable || config.services.syslog-ng.enable then true else false);
+      default = (if config.services.rsyslogd.enable || config.services.syslog-ng.enable then true else false);
       type = types.bool;
       description = ''
         Whether to forward log messages to syslog.
