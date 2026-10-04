From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] nvidia-x11: check the version of the fetched sources
Date: Sun, 04 Oct 2026 15:02:11 +0000
Message-ID: <570177.patch.9057d7d7a01e@nixpkgs.nixlore.dev>
In-Reply-To: <570177@nixpkgs.nixlore.dev>
References: <570177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570177/commits/9057d7d7a01e12301f67328fb9744e203caeb931
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261004150211.4541JGaylnFHUhMOzkoMvlL1mV_4FxP5B7nwSPT6SAw@z>

A version bump whose hash was not updated can silently reuse the old source
from the store. A second URL and a postFetch make that more likely. Each
component checks the version it actually built:

- nvidia-settings and nvidia-persistenced use versionCheckHook on their
  --version output; nvidia-modprobe gets the same when it moves into the
  driver's branch.
- The open and the non-open kernel modules read MODULE_VERSION back with modinfo
  in installCheckPhase.
- The driver has no executable that reports its version without a loaded driver,
  so it checks that a library in its output is named after the version.
- libXNVCtrl has no version in its output and no program to run, so its
  checkPhase compares NVIDIA_VERSION in the source version.mk with the version it
  is built as.

Assisted-by: omp:DeepSeek V4.1 Flash
---
 pkgs/os-specific/linux/nvidia-x11/generic.nix | 16 +++++++++++++
 .../linux/nvidia-x11/kernel-modules.nix       | 23 +++++++++++++++++++
 .../linux/nvidia-x11/persistenced.nix         |  5 ++++
 .../os-specific/linux/nvidia-x11/settings.nix | 18 +++++++++++++++
 4 files changed, 62 insertions(+)

diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
index e6c1595ae572..4f33a254d03d 100644
--- a/pkgs/os-specific/linux/nvidia-x11/generic.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/generic.nix
@@ -201,6 +201,22 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional (!libsOnly && firmware) "firmware";
   outputDev = if libsOnly then null else "bin";
 
+  # None of the packaged executables reports the driver version without a
+  # loaded driver, so check the unpacked driver itself: its libraries are named
+  # after the version.  This catches an archive whose hash was not updated on a
+  # version bump and which would otherwise be silently reused from the store.
+  # stdenv sets nullglob, so the glob is counted instead of listed.
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    if ! { set -- "$out"/lib/*.so."$version"; [ $# -gt 0 ]; }; then
+      echo "no library is named after version $version, the driver archive is not the expected version:" >&2
+      ls "$out/lib" >&2 || true
+      exit 1
+    fi
+    runHook postInstallCheck
+  '';
+
   dontStrip = true;
   dontPatchELF = true;
 
diff --git a/pkgs/os-specific/linux/nvidia-x11/kernel-modules.nix b/pkgs/os-specific/linux/nvidia-x11/kernel-modules.nix
index 9e6998017f87..0d1e2be113cd 100644
--- a/pkgs/os-specific/linux/nvidia-x11/kernel-modules.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/kernel-modules.nix
@@ -9,6 +9,7 @@
   patches,
   broken,
   hash ? null,
+  kmod,
 }:
 
 assert open -> hash != null;
@@ -50,6 +51,28 @@ stdenv.mkDerivation {
   installTargets = [ "modules_install" ];
   enableParallelBuilding = true;
 
+  # Both variants carry MODULE_VERSION from the sources they were built from, so
+  # reading it back catches a hash left behind on a version bump, which would
+  # otherwise silently reuse the old store tree.
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ kmod ];
+  installCheckPhase = ''
+    runHook preInstallCheck
+    # The kernel also writes the module signing certificate next to the module
+    # as `nvidia.ko.cer`; it is not a module, and modinfo rejects it.
+    module=$(find "$out/lib/modules" \( -name nvidia.ko -o -name 'nvidia.ko.*' \) ! -name '*.cer' -print -quit)
+    if [ -z "$module" ]; then
+      echo "no nvidia.ko found under $out/lib/modules" >&2
+      exit 1
+    fi
+    got=$(modinfo -F version "$module")
+    if [ "$got" != "${nvidia_x11.version}" ]; then
+      echo "nvidia.ko reports version '$got', expected '${nvidia_x11.version}'" >&2
+      exit 1
+    fi
+    runHook postInstallCheck
+  '';
+
   allowedReferences = [ ];
 
   meta = {
diff --git a/pkgs/os-specific/linux/nvidia-x11/persistenced.nix b/pkgs/os-specific/linux/nvidia-x11/persistenced.nix
index 556e53f937af..4c9acba28c52 100644
--- a/pkgs/os-specific/linux/nvidia-x11/persistenced.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/persistenced.nix
@@ -9,6 +9,7 @@ nvidia_x11: sha256:
   pkg-config,
   addDriverRunpath,
   libtirpc,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation {
@@ -35,6 +36,10 @@ stdenv.mkDerivation {
     addDriverRunpath
   ];
 
+  # `nvidia-persistenced --version` prints the built source's version, catching a stale hash
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   buildInputs = [
     libtirpc
   ];
diff --git a/pkgs/os-specific/linux/nvidia-x11/settings.nix b/pkgs/os-specific/linux/nvidia-x11/settings.nix
index e47dc3cb4e61..9e552b3018ac 100644
--- a/pkgs/os-specific/linux/nvidia-x11/settings.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/settings.nix
@@ -21,6 +21,7 @@ nvidia_x11: sha256:
   libglvnd,
   wrapGAppsHook3,
   addDriverRunpath,
+  versionCheckHook,
   withGtk2 ? false,
   withGtk3 ? true,
 }:
@@ -58,6 +59,19 @@ let
       "libXNVCtrl.so"
     ];
 
+    # The library carries no version of its own, so check version.mk in its
+    # source, catching a hash that was not bumped with the version.
+    doCheck = true;
+    checkPhase = ''
+      runHook preCheck
+      if ! grep -q "NVIDIA_VERSION = $version" $src/version.mk; then
+        echo "the source is not nvidia-settings $version:" >&2
+        grep -m1 NVIDIA_VERSION $src/version.mk >&2 || true
+        exit 1
+      fi
+      runHook postCheck
+    '';
+
     patches = [
       # Patch the Makefile to also produce a shared library.
       (
@@ -126,6 +140,10 @@ stdenv.mkDerivation {
   enableParallelBuilding = true;
   makeFlags = [ "NV_USE_BUNDLED_LIBJANSSON=0" ];
 
+  # `nvidia-settings --version` prints the built source's version, catching a stale hash
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   preBuild = ''
     if [ -e src/libXNVCtrl/libXNVCtrl.a ]; then
       ( cd src/libXNVCtrl
