From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] opensshPackages: drop
Date: Mon, 28 Dec 2026 23:21:36 +0000
Message-ID: <608718.patch.6b32bc333637@nixpkgs.nixlore.dev>
In-Reply-To: <608718@nixpkgs.nixlore.dev>
References: <608718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608718/commits/6b32bc333637419e3afab3739a2e6fa2ed6238cc
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228232136.hT4sdtjka5k3r3n2EN_oUVdKc0JM-4KC8D-JdVDiPPQ@z>

Signed-off-by: Anish Pallati <i@anish.land>
---
 doc/release-notes/rl-2705.section.md     |  3 +++
 nixos/tests/openssh.nix                  |  6 +++---
 pkgs/tools/networking/openssh/common.nix |  2 +-
 pkgs/top-level/aliases.nix               |  1 +
 pkgs/top-level/all-packages.nix          | 13 ++-----------
 5 files changed, 10 insertions(+), 15 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index ba5d5168ccb8..54eabe08e6ef 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -27,6 +27,9 @@
 - `thaw` has been updated to [3.0.1](https://github.com/thaw-app/Thaw/releases/tag/3.0.1) and now requires Apple silicon and macOS 27 or later.
   On macOS 26, use `thaw_2` to stay on Thaw 2.1.0.
 
+- `opensshPackages` has been removed. Use the top-level `openssh`, `openssh_hpn` and `openssh_gssapi` instead.
+  This also fixes the system-wide configuration in `/etc/ssh` being ignored, as `opensshPackages` was built with an invalid path.
+
 - `comodoro` 3.0.0 brings breaking changes.
   It drops the configuration wizard, renames the per-second hook `on-<cycle>-running` to `on-<cycle>-tick`, and changes the JSON-RPC wire, so a running server must be restarted after upgrading.
   See the [release notes](https://github.com/pimalaya/comodoro/releases/tag/v3.0.0) and the [migration guide](https://github.com/pimalaya/comodoro/blob/v3.0.0/MIGRATION.md).
diff --git a/nixos/tests/openssh.nix b/nixos/tests/openssh.nix
index 304a647e1fe8..49a80108668f 100644
--- a/nixos/tests/openssh.nix
+++ b/nixos/tests/openssh.nix
@@ -188,7 +188,7 @@ in
       {
         services.openssh = {
           enable = true;
-          package = pkgs.opensshPackages.openssh.override {
+          package = pkgs.openssh.override {
             linkOpenssl = false;
           };
           hostKeys = [
@@ -238,7 +238,7 @@ in
       {
         services.openssh = {
           enable = true;
-          package = pkgs.opensshPackages.openssh.override {
+          package = pkgs.openssh.override {
             withPAM = false;
           };
           settings = {
@@ -255,7 +255,7 @@ in
       {
         services.openssh = {
           enable = true;
-          package = pkgs.opensshPackages.openssh.override {
+          package = pkgs.openssh.override {
             withPAM = false;
           };
           settings = {
diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index 07ab0540a25e..f6ac8f8347e3 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -28,7 +28,7 @@
   pkg-config,
   pam,
   libredirect,
-  etcDir ? null,
+  etcDir ? "/etc/ssh",
   withKerberos ? false,
   withLdns ? false,
   withSelinux ? false,
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 7f04f03469da..039e8dea68b5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2198,6 +2198,7 @@ mapAliases {
   openmpCheckPhaseHook = warnAlias "'openmpCheckPhaseHook' has been renamed to 'checkPhaseThreadLimitHook' to reflect its handling of all known thread-limiting mechanisms during check phase" checkPhaseThreadLimitHook; # Added 2026-07-09
   openmw-tes3mp = throw "'openmw-tes3mp' has been removed due to lack of maintenance upstream"; # Added 2025-08-30
   openslp = throw "'openslp' has been removed because upstream has not released since 2013 and the package has an unfixable UDP reflection vulnerability (CVE-2023-29552)."; # Added 2026-09-02
+  opensshPackages = throw "'opensshPackages' has been removed. Use the top-level 'openssh', 'openssh_hpn' and 'openssh_gssapi' instead"; # Added 2026-12-28
   openssl_1_1 = throw "'openssl_1_1' has been removed, because it was end of life'"; # Added 2026-07-24
   openssl_3 = throw "'openssl_3' has been removed, because it was end of life"; # Added 2026-09-17
   openssl_3_0 = throw "'openssl_3_0' has been removed, because it was end of life"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8e5b50fb1256..380ed625684e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2259,11 +2259,7 @@ with pkgs;
 
   openscadPackages = lib.recurseIntoAttrs (callPackage ../top-level/openscad-packages.nix { });
 
-  opensshPackages = dontRecurseIntoAttrs (callPackage ../tools/networking/openssh { });
-
-  openssh = opensshPackages.openssh.override {
-    etcDir = "/etc/ssh";
-  };
+  inherit (callPackage ../tools/networking/openssh { }) openssh openssh_hpn;
 
   opensshTest = openssh.tests.openssh;
 
@@ -2271,16 +2267,11 @@ with pkgs;
     withKerberos = true;
   };
 
-  openssh_hpn = opensshPackages.openssh_hpn.override {
-    etcDir = "/etc/ssh";
-  };
-
   openssh_hpnWithKerberos = openssh_hpn.override {
     withKerberos = true;
   };
 
-  openssh_gssapi = opensshPackages.openssh_gssapi.override {
-    etcDir = "/etc/ssh";
+  openssh_gssapi = (callPackage ../tools/networking/openssh { }).openssh_gssapi.override {
     withKerberos = true;
   };
 
