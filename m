From: "uku" <hi@uku.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/nitter: switch to shitter
Date: Tue, 29 Dec 2026 15:45:07 +0000
Message-ID: <608978.patch.dc9c88d96afe@nixpkgs.nixlore.dev>
In-Reply-To: <608978@nixpkgs.nixlore.dev>
References: <608978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608978/commits/dc9c88d96afe5a4cb358112bf6d6c414761fa7be
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2705.section.md | 2 ++
 nixos/modules/services/misc/nitter.nix            | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 154e9057eb7f..96ed85225096 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -144,6 +144,8 @@
 
 - `limine-install-ng`, a Rust rewrite of the Limine bootloader installer, is available for testing. It removes Python from the installer closure and can be enabled with {option}`boot.loader.limine.enableNg`. Unlike the Python installer, it fails the installation when `limine bios-install`, `limine enroll-config` or `sbctl` fail instead of ignoring the error. The Python installer is deprecated and is planned to be replaced by `limine-install-ng` in a future release, so please report any issues.
 
+- `services.nitter` now uses [shitter](https://codeberg.org/shitter/shitter), a maintained fork of nitter by default.
+
 - `services.openssh` now generates an ECDSA NIST P-384 host key at {file}`/etc/ssh/ssh_host_ecdsa_nistp384_key` by default.
 
 - `services.hister` was renamed to `services.nogon`, existing data at `/var/lib/hister` should continue working till nixos 27.11.
diff --git a/nixos/modules/services/misc/nitter.nix b/nixos/modules/services/misc/nitter.nix
index 48ccc617b010..5feacf45b413 100644
--- a/nixos/modules/services/misc/nitter.nix
+++ b/nixos/modules/services/misc/nitter.nix
@@ -74,7 +74,7 @@ in
     services.nitter = {
       enable = lib.mkEnableOption "Nitter, an alternative Twitter front-end";
 
-      package = lib.mkPackageOption pkgs "nitter" { };
+      package = lib.mkPackageOption pkgs "shitter" { };
 
       server = {
         address = lib.mkOption {
