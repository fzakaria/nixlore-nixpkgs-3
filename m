From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] buildRubyGem: enable strictDeps and structuredAttrs by default
Date: Mon, 30 Nov 2026 16:58:56 +0000
Message-ID: <595670.patch.06b5a839655d@nixpkgs.nixlore.dev>
In-Reply-To: <595670@nixpkgs.nixlore.dev>
References: <595670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595670/commits/06b5a839655d98b6ee0c861c28679497f5f91b7d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2705.section.md             |  2 ++
 .../ruby-modules/gem-config/default.nix          |  3 ---
 pkgs/development/ruby-modules/gem/default.nix    | 16 ++++++++++++++++
 3 files changed, 18 insertions(+), 3 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index d2d55e4dff0a..256a81b672ad 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -43,6 +43,8 @@
   If a `BackupStorageLocation` or `VolumeSnapshotLocation` uses `spec.config.credentialsFile`, switch to a Kubernetes Secret referenced by `spec.credential`.
   See the [upstream release notes](https://github.com/velero-io/velero/releases/tag/v1.19.0#breaking-changes).
 
+- `buildRubyGem` now enables `strictDeps` and `__structuredAttrs` by default.
+
 - `nitrotpm-tools` has been updated from 1.1.2 to 2.0.0, which contains several breaking changes:
   - `nitro-tpm-attest` now needs the kernel resource manager `/dev/tpmrm0`, and `TPM_RESOURCE_MANAGER_DEVICE` sets its path.
   - On kernels before 6.3, `nitro-tpm-attest` also needs `/dev/tpm0`, and `TPM_DEVICE` now only sets the path of this device.
diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index 7a8e3b8f6a5f..12d79f489080 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -823,8 +823,6 @@ in
       pango
     ];
 
-    strictDeps = true;
-
     # The ruby build script takes care of this
     dontUseCmakeConfigure = true;
 
@@ -1042,7 +1040,6 @@ in
   };
 
   patron = attrs: {
-    strictDeps = true; # order of libraries changes when this is enabled
     buildInputs = [ curl ];
   };
 
diff --git a/pkgs/development/ruby-modules/gem/default.nix b/pkgs/development/ruby-modules/gem/default.nix
index ba2a5dddcb84..4d40681945b5 100644
--- a/pkgs/development/ruby-modules/gem/default.nix
+++ b/pkgs/development/ruby-modules/gem/default.nix
@@ -60,6 +60,8 @@ lib.makeOverridable (
     # At the cost of increasing the store size, you can keep the gems to have closer
     # alignment with what Bundler expects.
     keepGemCache ? false,
+    strictDeps ? true,
+    __structuredAttrs ? true,
     ...
   }@attrs:
 
@@ -106,6 +108,8 @@ lib.makeOverridable (
 
     documentFlag = if document == [ ] then "-N" else "--document ${lib.concatStringsSep "," document}";
 
+    inherit (lib) warn;
+
   in
 
   stdenv.mkDerivation (
@@ -135,6 +139,18 @@ lib.makeOverridable (
 
       inherit src;
 
+      __structuredAttrs =
+        if attrs.__structuredAttrs or false then
+          warn "Explicitly setting `__structuredAttrs = true;` for Ruby package ${name} is redundant" __structuredAttrs
+        else
+          __structuredAttrs;
+
+      strictDeps =
+        if attrs.strictDeps or false then
+          warn "Explicitly setting `strictDeps = true;` for Ruby package ${name} is redundant" strictDeps
+        else
+          strictDeps;
+
       unpackPhase =
         attrs.unpackPhase or ''
           runHook preUnpack
