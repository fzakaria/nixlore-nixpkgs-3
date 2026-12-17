From: "John Rinehart" <johnrichardrinehart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargoSetupHook: bridge PKG_CONFIG*_FOR_BUILD to HOST_PKG_CONFIG*
Date: Thu, 17 Dec 2026 00:18:33 +0000
Message-ID: <603459.patch.a33e4cab8766@nixpkgs.nixlore.dev>
In-Reply-To: <603459@nixpkgs.nixlore.dev>
References: <603459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603459/commits/a33e4cab8766ac61398bf5ea13a2043b77020764
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When cross-compiling Rust crates whose build-dependencies or proc-macros
link system C libraries via the pkg-config crate (for example onig_sys
via syntect), pkg-config-wrapper exports PKG_CONFIG_FOR_BUILD and
PKG_CONFIG_PATH_FOR_BUILD for build-platform dependencies from
depsBuildBuild.

The Rust pkg-config crate does not read PKG_CONFIG*_FOR_BUILD; it reads
HOST_PKG_CONFIG and HOST_PKG_CONFIG_PATH instead. Without those
variables set, build scripts either fail to find build-platform .pc
files or accidentally resolve host-platform libraries from
PKG_CONFIG_PATH.

Bridge PKG_CONFIG_FOR_BUILD and PKG_CONFIG_PATH_FOR_BUILD to
HOST_PKG_CONFIG and HOST_PKG_CONFIG_PATH in cargoSetupHook when unset,
and default PKG_CONFIG_ALLOW_CROSS=1 when cross-compiling, so both
buildRustPackage and custom Cargo-invoking derivations cross-compile
cleanly out of the box.
---
 .../build-support/rust/hooks/cargo-setup-hook.sh | 16 +++++++++++++++-
 pkgs/build-support/rust/hooks/default.nix        |  4 ++++
 2 files changed, 19 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
index 6cafeef0e3d1..9bec20f59e4a 100644
--- a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
+++ b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
@@ -156,7 +156,21 @@ cargoSetupBuildJobs() {
   export CARGO_BUILD_JOBS="${CARGO_BUILD_JOBS:-$NIX_BUILD_CORES}"
 }
 
-postUnpackHooks+=(cargoSetupBuildJobs)
+# Bridge pkg-config-wrapper's *_FOR_BUILD environment variables to the
+# HOST_PKG_CONFIG* variables read by Rust's pkg-config crate so build scripts
+# and proc-macros with native C build-dependencies find build-platform .pc
+# files when cross-compiling.
+cargoSetupPkgConfig() {
+  if [ -n "${PKG_CONFIG_FOR_BUILD-}" ] && [ -z "${HOST_PKG_CONFIG-}" ]; then
+    export HOST_PKG_CONFIG="$PKG_CONFIG_FOR_BUILD"
+  fi
+  if [ -n "${PKG_CONFIG_PATH_FOR_BUILD-}" ] && [ -z "${HOST_PKG_CONFIG_PATH-}" ]; then
+    export HOST_PKG_CONFIG_PATH="$PKG_CONFIG_PATH_FOR_BUILD"
+  fi
+  @crossPkgConfigAllowCross@
+}
+
+postUnpackHooks+=(cargoSetupBuildJobs cargoSetupPkgConfig)
 
 if [[ -z "${dontCargoUseSystemLibs-}" ]]; then
   preConfigureHooks+=(cargoUseSystemLibs)
diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
index d17c6c0b4a12..ce1c4faf67ab 100644
--- a/pkgs/build-support/rust/hooks/default.nix
+++ b/pkgs/build-support/rust/hooks/default.nix
@@ -82,6 +82,10 @@
       # inputs do not cause us to find the wrong `diff`.
       diff = "${lib.getBin diffutils}/bin/diff";
 
+      crossPkgConfigAllowCross = lib.optionalString (
+        stdenv.hostPlatform.config != stdenv.targetPlatform.config
+      ) ''export PKG_CONFIG_ALLOW_CROSS="''${PKG_CONFIG_ALLOW_CROSS:-1}"'';
+
       cargoConfig =
         lib.optionalString (stdenv.hostPlatform.config != stdenv.targetPlatform.config) ''
           [target."${stdenv.targetPlatform.rust.rustcTarget}"]
