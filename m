From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] ledfx: remove aiosendspin
Date: Wed, 23 Dec 2026 16:08:23 +0000
Message-ID: <606534.patch.55bf9d1c8d2c@nixpkgs.nixlore.dev>
In-Reply-To: <606534@nixpkgs.nixlore.dev>
References: <606534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606534/commits/55bf9d1c8d2c5a174863dec61b7db38d526a458d
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2705.section.md | 2 ++
 pkgs/by-name/le/ledfx/package.nix    | 3 ++-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index befc56ba0ca3..041444eb0603 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -48,6 +48,8 @@
   If a `BackupStorageLocation` or `VolumeSnapshotLocation` uses `spec.config.credentialsFile`, switch to a Kubernetes Secret referenced by `spec.credential`.
   See the [upstream release notes](https://github.com/velero-io/velero/releases/tag/v1.19.0#breaking-changes).
 
+- `ledfx` no longer has support for `aiosendspin` as the current version 14 is incomptabile
+
 - `renovate` has been updated to major version 45, which contains breaking changes. See the [upstream release notes](https://github.com/renovatebot/renovate/releases/tag/45.0.0).
 
 - `nitrotpm-tools` has been updated from 1.1.2 to 2.0.0, which contains several breaking changes:
diff --git a/pkgs/by-name/le/ledfx/package.nix b/pkgs/by-name/le/ledfx/package.nix
index 7a8e337ac48a..92148947a1e6 100644
--- a/pkgs/by-name/le/ledfx/package.nix
+++ b/pkgs/by-name/le/ledfx/package.nix
@@ -19,6 +19,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   pythonRelaxDeps = true;
 
   pythonRemoveDeps = [
+    # aiosendspin 14 is not compatible with the app
+    "aiosendspin"
     # not packaged
     "rpi-ws281x"
     "xled"
@@ -66,7 +68,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     packaging
     samplerate-ledfx
     audio-hotplug
-    aiosendspin
     pyflac
     dbus-fast
   ];
