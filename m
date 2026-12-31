From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/doc/rl-2705: mention that text login managers no longer use Type=idle
Date: Thu, 31 Dec 2026 13:57:08 +0000
Message-ID: <609838.patch.dda0266ac263@nixpkgs.nixlore.dev>
In-Reply-To: <609838@nixpkgs.nixlore.dev>
References: <609838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609838/commits/dda0266ac263f215654d2490fdb8ad043321e7f2
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2705.section.md | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 751c82e4f399..b8e406c8cd81 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -68,6 +68,10 @@
 
 - `services.redshift` has been renamed to `services.gammastep`; `services.redshift` remains as an alias but will use `pkgs.gammastep` instead.
 
+- Without automatic login, greetd with [](#opt-services.greetd.useTextGreeter), ly and lemurs no longer wait for other units before they start.
+  Their modules now conflict with a user-defined `Type = "idle"`.
+  Remove this setting from `systemd.services.greetd.serviceConfig` for greetd, or from `systemd.services.display-manager.serviceConfig` for ly and lemurs.
+
 - `services.forgejo.dump` has been removed because the implementation is inefficient, flawed, and upstream is in the progress of removing it.
   See <https://wiki.nixos.org/wiki/Forgejo> and <https://forgejo.org/docs/latest/admin/setup/backup/> for more information and alternatives.
 
