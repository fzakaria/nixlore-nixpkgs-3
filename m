From: "SimplyMao" <maoirymden@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/doc/rl-2705: mention niri oo7 default
Date: Tue, 29 Dec 2026 15:19:54 +0000
Message-ID: <608972.patch.01b8c63f0c88@nixpkgs.nixlore.dev>
In-Reply-To: <608972@nixpkgs.nixlore.dev>
References: <608972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608972/commits/01b8c63f0c88748a4d608558bc5e3c599521e755
X-GitHub-Login: SimplyMao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 nixos/doc/manual/release-notes/rl-2705.section.md | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 154e9057eb7f..1bb356b3e521 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -151,3 +151,15 @@
 - GARM can be configured declaratively with [services.garm.provision](#opt-services.garm.provision.enable), which applies its admin user, credentials, repositories, pools and scale sets with [garm-reconcile](https://github.com/katexochen/garm-reconcile).
 
 - The new option {option}`boot.loader.limine.installDeviceTree` passes the devicetree blob set by {option}`hardware.deviceTree.name` to Linux, like {option}`boot.loader.systemd-boot.installDeviceTree`.
+
+- Niri now uses oo7 as its default Secret service instead of gnome-keyring. Existing gnome-keyring keyrings are migrated to oo7 at first login.
+
+  To switch back to gnome-keyring, set:
+
+  ```nix
+  { services.gnome.gnome-keyring.enable = true; }
+  ```
+
+  Passwords saved in oo7 are not copied back to gnome-keyring.
+
+  If you disabled gnome-keyring to use another Secret service, also set `services.oo7.enable = false`.
