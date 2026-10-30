From: "Jan Fooken" <dev@janvhs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] nixos/release-notes: document changes to gnome-initial-setup
Date: Fri, 30 Oct 2026 19:09:21 +0000
Message-ID: <581083.patch.6d4a0392ffea@nixpkgs.nixlore.dev>
In-Reply-To: <581083@nixpkgs.nixlore.dev>
References: <581083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581083/commits/6d4a0392ffeac6be597bf32cf16a71fbb65016a6
X-GitHub-Login: janvhs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2705.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index c2bacf1a64b9..651e5765a688 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -102,6 +102,8 @@
 
 - `services.openssh` now generates an ECDSA NIST P-384 host key at {file}`/etc/ssh/ssh_host_ecdsa_nistp384_key` by default.
 
+- [`services.gnome.gnome-initial-setup.enable`](#opt-services.gnome.gnome-initial-setup.enable) now allows GNOME Initial Setup to run on first boot. Depending on your system configuration (`time.timeZone` and `i18n.imperativeLocale`), some pages are skipped. The vendor configuration can be customised by changing [`services.gnome.gnome-initial-setup.settings`](#opt-services.gnome.gnome-initial-setup.settings). Enabling GNOME Initial Setup while setting `users.mutableUsers = false` will trigger an evaluation assertion, since these two settings are at odds with each other and GNOME Initial Setup will run into errors.
+
 - `services.hister` was renamed to `services.nogon`, existing data at `/var/lib/hister` should continue working till nixos 27.11.
 
 - GARM can be configured declaratively with [services.garm.provision](#opt-services.garm.provision.enable), which applies its admin user, credentials, repositories, pools and scale sets with [garm-reconcile](https://github.com/katexochen/garm-reconcile).
