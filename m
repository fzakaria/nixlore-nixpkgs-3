From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] nixos/snapper: clean up hourly by default
Date: Fri, 28 Aug 2026 20:55:10 +0000
Message-ID: <557507.patch.062d8eb581db@nixpkgs.nixlore.dev>
In-Reply-To: <557507@nixpkgs.nixlore.dev>
References: <557507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557507/commits/062d8eb581db17f2ebeb4101a61cec6a73b658a2
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260828205510.unzBIf33UtaDoad_IeevCS3TNk2I_CBexWFm_dftF9M@z>

This aligns with the upstream default
https://github.com/openSUSE/snapper/blob/v0.13.2/data/cleanup.timer#L7

Assisted-by: Claude Code (claude-opus-5-5)
---
 nixos/doc/manual/release-notes/rl-2705.section.md | 2 ++
 nixos/modules/services/misc/snapper.nix           | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 2e9df80a8153..0e8fccfa5a0a 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -154,6 +154,8 @@
 
 - `limine-install-ng`, a Rust rewrite of the Limine bootloader installer, is available for testing. It removes Python from the installer closure and can be enabled with {option}`boot.loader.limine.enableNg`. Unlike the Python installer, it fails the installation when `limine bios-install`, `limine enroll-config` or `sbctl` fail instead of ignoring the error. The Python installer is deprecated and is planned to be replaced by `limine-install-ng` in a future release, so please report any issues.
 
+- [](#opt-services.snapper.cleanupInterval) now defaults to `1h` of awake time instead of `1d`, matching upstream.
+
 - `services.openssh` now generates an ECDSA NIST P-384 host key at {file}`/etc/ssh/ssh_host_ecdsa_nistp384_key` by default.
 
 - `services.hister` was renamed to `services.nogon`, existing data at `/var/lib/hister` should continue working till nixos 27.11.
diff --git a/nixos/modules/services/misc/snapper.nix b/nixos/modules/services/misc/snapper.nix
index ed4d2ca317bc..8af9ae86c7fb 100644
--- a/nixos/modules/services/misc/snapper.nix
+++ b/nixos/modules/services/misc/snapper.nix
@@ -191,7 +191,7 @@ in
 
     cleanupInterval = lib.mkOption {
       type = lib.types.str;
-      default = "1d";
+      default = "1h";
       description = ''
         Cleanup interval.
 
