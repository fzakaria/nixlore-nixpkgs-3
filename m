From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/doc/rl-2705: mention garm 0.2.2
Date: Sun, 27 Dec 2026 18:17:02 +0000
Message-ID: <608155.patch.cefdc404e974@nixpkgs.nixlore.dev>
In-Reply-To: <608155@nixpkgs.nixlore.dev>
References: <608155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608155/commits/cefdc404e974fb463daed5480e691995fc720a92
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2705.section.md | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index f2145f4bce50..9ca4a4e71c32 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -115,6 +115,8 @@
 
 - `matrix-conduit` now uses rocksdb as the default database backend when `system.stateVersion` is set to `"27.05"` or later. A manual migration is necessary if you used sqlite as the backend before.
 
+- `garm` was updated to 0.2.2. Back up its database before switching, as the migration cannot be undone, and run `garm-cli template restore` afterwards. The `mysql` backend and `[[github]]` sections were removed, and `services.garm.settings.default.{callback,metadata,webhook}_url` are no longer applied.
+
 ## Other Notable Changes {#sec-release-27.05-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
@@ -134,6 +136,6 @@
 
 - `services.hister` was renamed to `services.nogon`, existing data at `/var/lib/hister` should continue working till nixos 27.11.
 
-- GARM can be configured declaratively with [services.garm.provision](#opt-services.garm.provision.enable), which applies its admin user, credentials, repositories, pools and scale sets with [garm-reconcile](https://github.com/katexochen/garm-reconcile).
+- GARM can be configured declaratively with [services.garm.provision](#opt-services.garm.provision.enable), which applies the declared state with [garm-reconcile](https://github.com/katexochen/garm-reconcile).
 
 - The new option {option}`boot.loader.limine.installDeviceTree` passes the devicetree blob set by {option}`hardware.deviceTree.name` to Linux, like {option}`boot.loader.systemd-boot.installDeviceTree`.
