From: "Etienne Robert" <etiennerobert33@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/networkmanager: reword ensureProfiles ordering release note
Date: Mon, 07 Dec 2026 13:05:35 +0000
Message-ID: <598758.patch.a51ccd9ea1f8@nixpkgs.nixlore.dev>
In-Reply-To: <598758@nixpkgs.nixlore.dev>
References: <598758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598758/commits/a51ccd9ea1f807fe795c74ed310050a75fd5b0f6
X-GitHub-Login: etrobert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 nixos/doc/manual/release-notes/rl-2705.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 1385c8ef64dc..bd1b2626df3f 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -34,7 +34,7 @@
   - Rebuild existing containers with `--ssh` to authorize the new key, and update scripts that read the key from the old path `/tmp/extra-container-ssh`.
   - Before rebuilding a container that set `extra.enableSSH = true` and was built without `--ssh`, check it for unknown keys as described in the [changelog](https://github.com/extra-container/extra-container/blob/v1.1.0/CHANGELOG.md).
 
-- `NetworkManager-ensure-profiles.service`, which writes [](#opt-networking.networkmanager.ensureProfiles.profiles), now runs before `NetworkManager.service` instead of after it, so `network-online.target` waits for declarative profiles as it does for profiles in `/etc`. Customizations of this unit that need NetworkManager to be running, such as `nmcli` calls in its `postStart` or `after = [ "NetworkManager.service" ]` (which now forms an ordering cycle), should move to a separate unit ordered after `NetworkManager.service`.
+- `NetworkManager-ensure-profiles.service`, which writes [](#opt-networking.networkmanager.ensureProfiles.profiles), now runs before `NetworkManager.service` instead of after it, so `network-online.target` waits for declarative profiles like it does for profiles in `/etc`. Remove any `systemd.services.NetworkManager-ensure-profiles.after = [ "NetworkManager.service" ]` from your configuration: it now forms an ordering cycle. Move `nmcli` calls in this unit's `postStart` to a separate unit ordered after `NetworkManager.service`.
 
 - `runc` was removed from the default runtime list of `podman`. To keep the previous behavior, set `virtualisation.podman.extraRuntimes = [ pkgs.runc ]`.
 
