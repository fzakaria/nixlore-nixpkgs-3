From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nix: add uid-range to the default system features
Date: Thu, 31 Dec 2026 20:53:28 +0000
Message-ID: <609952.patch.5b3483c664cd@nixpkgs.nixlore.dev>
In-Reply-To: <609952@nixpkgs.nixlore.dev>
References: <609952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609952/commits/5b3483c664cdc78f1bdecd8775f713020906b009
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix and Lix enable this feature by default on Linux, but the list that
NixOS writes to nix.conf left it out.
---
 nixos/doc/manual/development/running-nixos-tests.section.md | 4 +---
 nixos/doc/manual/release-notes/rl-2705.section.md           | 4 ++++
 nixos/modules/config/nix.nix                                | 3 ++-
 nixos/modules/profiles/nix-builder.nix                      | 5 +----
 4 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/nixos/doc/manual/development/running-nixos-tests.section.md b/nixos/doc/manual/development/running-nixos-tests.section.md
index 3b1093f20a2a..c61d31821ce3 100644
--- a/nixos/doc/manual/development/running-nixos-tests.section.md
+++ b/nixos/doc/manual/development/running-nixos-tests.section.md
@@ -36,7 +36,6 @@ configured with the following settings:
 {
   nix.settings = {
     auto-allocate-uids = true;
-    extra-system-features = [ "uid-range" ];
     experimental-features = [
       "auto-allocate-uids"
       "cgroups"
@@ -46,8 +45,7 @@ configured with the following settings:
 ```
 
 See the documentation of the settings
-[`auto-allocate-uids`](https://nix.dev/manual/nix/stable/command-ref/conf-file#conf-auto-allocate-uids),
-[`uid-range`](https://nix.dev/manual/nix/stable/command-ref/conf-file.html?highlight=uid-range#conf-system-features), and
+[`auto-allocate-uids`](https://nix.dev/manual/nix/stable/command-ref/conf-file#conf-auto-allocate-uids) and
 [`cgroups`](https://nix.dev/manual/nix/stable/development/experimental-features#xp-feature-cgroups)
 for more information.
 
diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 2e9df80a8153..4ee857cdc278 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -156,6 +156,10 @@
 
 - `services.openssh` now generates an ECDSA NIST P-384 host key at {file}`/etc/ssh/ssh_host_ecdsa_nistp384_key` by default.
 
+- [](#opt-nix.settings.system-features) now includes `uid-range` by default, matching the defaults of Nix and Lix on Linux.
+  Derivations that require `uid-range` still need `auto-allocate-uids` and cgroups to build.
+  Without these settings, Nix now tries such a build locally and fails if all remote builders are busy, instead of waiting for a free one.
+
 - `services.hister` was renamed to `services.nogon`, existing data at `/var/lib/hister` should continue working till nixos 27.11.
 
 - GARM can be configured declaratively with [services.garm.provision](#opt-services.garm.provision.enable), which applies its admin user, credentials, repositories, pools and scale sets with [garm-reconcile](https://github.com/katexochen/garm-reconcile).
diff --git a/nixos/modules/config/nix.nix b/nixos/modules/config/nix.nix
index 17d9ddddd5cd..6f0108f12c7d 100644
--- a/nixos/modules/config/nix.nix
+++ b/nixos/modules/config/nix.nix
@@ -36,6 +36,7 @@ let
     "benchmark"
     "big-parallel"
     "kvm"
+    "uid-range"
   ]
   ++ optionals (pkgs.stdenv.hostPlatform ? gcc.arch) (
     # a builder can run code for `gcc.arch` and inferior architectures
@@ -374,7 +375,7 @@ in
               # We expose system-featuers here and in config below.
               # This allows users to access the default value via `options.nix.settings.system-features`
               default = defaultSystemFeatures;
-              defaultText = literalExpression ''[ "nixos-test" "benchmark" "big-parallel" "kvm" "gccarch-<arch>" ]'';
+              defaultText = literalExpression ''[ "nixos-test" "benchmark" "big-parallel" "kvm" "uid-range" "gccarch-<arch>" ]'';
               description = ''
                 The set of features supported by the machine. Derivations
                 can express dependencies on system features through the
diff --git a/nixos/modules/profiles/nix-builder.nix b/nixos/modules/profiles/nix-builder.nix
index 377ca093f460..e9eda2827149 100644
--- a/nixos/modules/profiles/nix-builder.nix
+++ b/nixos/modules/profiles/nix-builder.nix
@@ -145,10 +145,7 @@ in
         "auto-allocate-uids"
         "cgroups"
       ];
-      extra-system-features = [
-        "uid-range"
-        "devnet"
-      ];
+      extra-system-features = [ "devnet" ];
       extra-sandbox-paths = [ "/dev/net" ];
     };
 
