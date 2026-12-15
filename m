From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/avahi: add /run/avahi-daemon to ReadWritePaths=
Date: Tue, 15 Dec 2026 02:51:41 +0000
Message-ID: <602614.patch.4857abc1c946@nixpkgs.nixlore.dev>
In-Reply-To: <602614@nixpkgs.nixlore.dev>
References: <602614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602614/commits/4857abc1c9461b11364380c401c80459f9f2261b
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd 263 fixes a bug in ProtectSystem=strict that kept /run writable.
With that systemd bug fixed, the avahi-daemon service would only has
read-only access to that directory.
---
 nixos/modules/services/networking/avahi-daemon.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/avahi-daemon.nix b/nixos/modules/services/networking/avahi-daemon.nix
index e2cf429c860b..a198b9e3fe6a 100644
--- a/nixos/modules/services/networking/avahi-daemon.nix
+++ b/nixos/modules/services/networking/avahi-daemon.nix
@@ -581,6 +581,7 @@ in
           Type = "dbus";
           ExecStart = "${cfg.package}/sbin/avahi-daemon --syslog -f ${avahiDaemonConf} ${lib.optionalString cfg.debug "--debug"}";
           ConfigurationDirectory = "avahi/services";
+          ReadWritePaths = [ "/run/avahi-daemon" ];
 
           # Hardening
           CapabilityBoundingSet = [
