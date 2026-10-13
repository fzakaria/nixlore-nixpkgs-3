From: "Ratchanan Srirattanamet" <peathot@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zoneminder: enable and add logrotate configuration
Date: Tue, 13 Oct 2026 21:05:50 +0000
Message-ID: <573770.patch.5552c9fd55a5@nixpkgs.nixlore.dev>
In-Reply-To: <573770@nixpkgs.nixlore.dev>
References: <573770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573770/commits/5552c9fd55a58e87920987310b7beb429c917c7a
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZoneMinder is one of a few programs that log to log files in addition to
syslog/journal (for more important messages). It also logs relatively
heavily; over time, unrotated log files can grow to over 1 GB in size.

Thus, a logrotate config is necessary to avoid this situation. Add one
based on upstream's configuration, which is shipped in upstream binary
packages.
---
 nixos/doc/manual/release-notes/rl-2705.section.md |  3 +++
 nixos/modules/services/misc/zoneminder.nix        | 15 +++++++++++++++
 2 files changed, 18 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 42ffe6d026bf..d11078396c7f 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -124,6 +124,9 @@
 
 - The `services.tayga` module was reworked to use an RFC 42 style [](#opt-services.tayga.settings) option that maps directly to {manpage}`tayga.conf(5)`. Several options moved into it, e.g. `services.tayga.ipv4.address` is now `services.tayga.settings.ipv4-addr`. The old option names still work but emit a warning.
 
+- The `zoneminder` module now includes a logrotate config to help preventing log files growing too larg
+e.
+
 - `limine-install-ng`, a Rust rewrite of the Limine bootloader installer, is available for testing. It removes Python from the installer closure and can be enabled with {option}`boot.loader.limine.enableNg`. Unlike the Python installer, it fails the installation when `limine bios-install`, `limine enroll-config` or `sbctl` fail instead of ignoring the error. The Python installer is deprecated and is planned to be replaced by `limine-install-ng` in a future release, so please report any issues.
 
 - `services.openssh` now generates an ECDSA NIST P-384 host key at {file}`/etc/ssh/ssh_host_ecdsa_nistp384_key` by default.
diff --git a/nixos/modules/services/misc/zoneminder.nix b/nixos/modules/services/misc/zoneminder.nix
index f85b1e1da9c9..d4f0c31ce072 100644
--- a/nixos/modules/services/misc/zoneminder.nix
+++ b/nixos/modules/services/misc/zoneminder.nix
@@ -331,6 +331,21 @@ in
           };
         };
       };
+
+      logrotate = {
+        enable = true;
+        settings."/var/log/zoneminder/*.log" = {
+          # https://github.com/ZoneMinder/zoneminder/blob/master/misc/logrotate.conf.in
+          missingok = true;
+          notifempty = true;
+          delaycompress = true;
+          compress = true;
+          sharedscripts = true;
+          postrotate = ''
+            ${pkgs.zoneminder}/bin/zmpkg.pl logrot 2>/dev/null >/dev/null || true
+          '';
+        };
+      };
     };
 
     systemd.services = {
