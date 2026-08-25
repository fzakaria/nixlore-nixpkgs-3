From: "Cryolitia PukNgae" <Cryolitia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fstrim: disable by default in containers
Date: Tue, 25 Aug 2026 20:46:54 +0000
Message-ID: <556531.patch.394f9ff1bf98@nixpkgs.nixlore.dev>
In-Reply-To: <556531@nixpkgs.nixlore.dev>
References: <556531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556531/commits/394f9ff1bf98514142774d678467b691f487ca44
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260825204654.47I_bKO37N__7vgmJ2Jq9imPZBDNPJCSUAJAnb9mv6k@z>

Containers do not manage the underlying block devices, so discarding unused blocks is the responsibility of the host. Running fstrim inside a container is therefore ineffective and may fail when discard operations are unavailable.

Keep fstrim enabled by default on physical hosts and virtual machines, while allowing container users to enable it explicitly when needed.

Signed-off-by: Cryolitia PukNgae <Cryolitia@gmail.com>
---
 nixos/doc/manual/release-notes/rl-2705.section.md | 2 ++
 nixos/modules/services/misc/fstrim.nix            | 3 ++-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 356f75459de8..29e99afae922 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -50,6 +50,8 @@
   - Rebuild existing containers with `--ssh` to authorize the new key, and update scripts that read the key from the old path `/tmp/extra-container-ssh`.
   - Before rebuilding a container that set `extra.enableSSH = true` and was built without `--ssh`, check it for unknown keys as described in the [changelog](https://github.com/extra-container/extra-container/blob/v1.1.0/CHANGELOG.md).
 
+- [`services.fstrim.enable`](#opt-services.fstrim.enable) now defaults to `false` when [`boot.isContainer`](#opt-boot.isContainer) is `true`. Containers that rely on periodic TRIM, for example with passed-through SSDs, must explicitly set `services.fstrim.enable = true;`.
+
 - `services.wiki-js.package` has been added and must be explicity set if `system.stateVersion` is older than 27.05, otherwise it defaults to `wiki-js_3`
 
 - `bootvine` was updated to 0.5.0. It now draws with the colours of the terminal it runs on: the keys under `colors` in [](#opt-services.bootvine.settings) take terminal palette indices such as `11`, and `console-palette` was removed. Set the colours themselves with [](#opt-console.colors) or [](#opt-services.kmscon.config). The settings are now written to {file}`/etc/bootvine.toml`, and the units come from the package. `nix run nixpkgs#bootvine -- defaults --format nix` prints every key with its default.
diff --git a/nixos/modules/services/misc/fstrim.nix b/nixos/modules/services/misc/fstrim.nix
index 6e115d99dcd9..cf7cbd3e2764 100644
--- a/nixos/modules/services/misc/fstrim.nix
+++ b/nixos/modules/services/misc/fstrim.nix
@@ -17,7 +17,8 @@ in
       enable = (
         lib.mkEnableOption "periodic SSD TRIM of mounted partitions in background"
         // {
-          default = true;
+          default = !config.boot.isContainer;
+          defaultText = lib.literalExpression "!config.boot.isContainer";
         }
       );
 
