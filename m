From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/avahi: add /run/avahi-daemon to ReadWritePaths=
Date: Wed, 23 Dec 2026 14:11:53 +0000
Message-ID: <606424.patch.c3e5658e5e19@nixpkgs.nixlore.dev>
In-Reply-To: <606424@nixpkgs.nixlore.dev>
References: <606424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606424/commits/c3e5658e5e198bc9b26c697308e0123501dba399
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd 263 fixes a bug in ProtectSystem=strict that kept /run writable.
With that systemd bug fixed, the avahi-daemon service would only has
read-only access to that directory.

(cherry picked from commit 4857abc1c9461b11364380c401c80459f9f2261b)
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
