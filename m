From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lightpanda: init at 1.0.9
Date: Tue, 15 Dec 2026 06:39:06 +0000
Message-ID: <602651.patch.f1ced6eb23f5@nixpkgs.nixlore.dev>
In-Reply-To: <602651@nixpkgs.nixlore.dev>
References: <602651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602651/commits/f1ced6eb23f544ec7a0f9eb015b7786a62de02b8
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (GLM 5.3 Flash)
---
 .../li/lightpanda/macos-framework.patch       |  38 ++++++
 pkgs/by-name/li/lightpanda/package.nix        | 117 ++++++++++++++++++
 pkgs/by-name/li/lightpanda/update.sh          |  68 ++++++++++
 pkgs/by-name/li/lightpanda/v8.nix             |  35 ++++++
 4 files changed, 258 insertions(+)
 create mode 100644 pkgs/by-name/li/lightpanda/macos-framework.patch
 create mode 100644 pkgs/by-name/li/lightpanda/package.nix
 create mode 100755 pkgs/by-name/li/lightpanda/update.sh
 create mode 100644 pkgs/by-name/li/lightpanda/v8.nix

diff --git a/pkgs/by-name/li/lightpanda/macos-framework.patch b/pkgs/by-name/li/lightpanda/macos-framework.patch
new file mode 100644
index 000000000000..5f0305d0b668
--- /dev/null
+++ b/pkgs/by-name/li/lightpanda/macos-framework.patch
@@ -0,0 +1,38 @@
+diff --git a/build.zig b/build.zig
+index deb36bd..bda1835 100644
+--- a/build.zig
++++ b/build.zig
+@@ -597,11 +597,9 @@ fn linkCurl(b: *Build, mod: *Build.Module, deps: Deps, is_tsan: bool, section: b
+ 
+     if (deps.target.result.os.tag == .macos) {
+         // needed for proxying on mac
+-        const framework_path = if (b.graph.environ_map.get("SDKROOT")) |sdk_root|
+-            b.pathJoin(&.{ sdk_root, "System/Library/Frameworks" })
+-        else
+-            "/System/Library/Frameworks";
+-        mod.addSystemFrameworkPath(.{ .cwd_relative = framework_path });
++        const sdk_root = b.graph.environ_map.get("SDKROOT") orelse "/";
++        mod.addSystemFrameworkPath(.{ .cwd_relative = b.pathJoin(&.{ sdk_root, "System/Library/Frameworks" }) });
++        mod.addLibraryPath(.{ .cwd_relative = b.pathJoin(&.{ sdk_root, "usr", "lib" }) });
+         mod.linkFramework("CoreFoundation", .{});
+         mod.linkFramework("SystemConfiguration", .{});
+     }
+@@ -784,6 +782,18 @@ fn buildCurl(
+     mod.addIncludePath(dep.path("lib"));
+     mod.addIncludePath(dep.path("include"));
+ 
++    // The lightpanda module gets the framework path in linkCurl, but macos.c
++    // is compiled here, in the curl C module. The SDK comes from SDKROOT,
++    // exported by the darwin stdenv's apple-sdk setup hook.
++    if (target.result.os.tag == .macos) {
++        const sdk_root = b.graph.environ_map.get("SDKROOT") orelse "/";
++        const framework_path = b.pathJoin(&.{ sdk_root, "System/Library/Frameworks" });
++        mod.addSystemFrameworkPath(.{ .cwd_relative = framework_path });
++        // Framework .tbd files reference /usr/lib/*.dylib; in the nix sandbox
++        // the only copies are inside the SDK.
++        mod.addLibraryPath(.{ .cwd_relative = b.pathJoin(&.{ sdk_root, "usr", "lib" }) });
++    }
++
+     const os = target.result.os.tag;
+     const abi = target.result.abi;
+ 
diff --git a/pkgs/by-name/li/lightpanda/package.nix b/pkgs/by-name/li/lightpanda/package.nix
new file mode 100644
index 000000000000..2e4522d6dded
--- /dev/null
+++ b/pkgs/by-name/li/lightpanda/package.nix
@@ -0,0 +1,117 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  callPackage,
+  rustPlatform,
+  zig,
+  glibc,
+  autoPatchelfHook,
+  patchelf,
+  versionCheckHook,
+}:
+
+let
+  # Prebuilt V8 static library; synced with lightpanda's pin by ./update.sh.
+  v8 = callPackage ./v8.nix { };
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lightpanda";
+  version = "1.0.9";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "lightpanda-io";
+    repo = "browser";
+    tag = finalAttrs.version;
+    hash = "sha256-Nq+7Lg2wiIFVyqxVpJBcofbzZE0niOTQCfcoy3QX9Ec=";
+  };
+
+  patches = [ ./macos-framework.patch ];
+
+  # Rust FFI, built from src/rust of the same source tree.
+  rustFfi = rustPlatform.buildRustPackage {
+    pname = "lightpanda-ffi";
+    inherit (finalAttrs) version;
+    src = fetchFromGitHub {
+      owner = "lightpanda-io";
+      repo = "browser";
+      tag = finalAttrs.version;
+      hash = "sha256-Nq+7Lg2wiIFVyqxVpJBcofbzZE0niOTQCfcoy3QX9Ec=";
+      sparseCheckout = [ "src/rust" ];
+    };
+    sourceRoot = "source/src/rust";
+    cargoHash = "sha256-c8hvq7ZcD0cRwW4RDDQFYwIR3wLnnH7kzH0BU50MN4k=";
+    # Tests spawn V8 isolates, which fail under the build sandbox.
+    doCheck = false;
+  };
+
+  # Zig packages from build.zig.zon, prefetched so the build needs no network.
+  zigDeps = zig.fetchDeps {
+    pname = "lightpanda";
+    inherit (finalAttrs) version src;
+    fetchAll = true;
+    hash = "sha256-q2kSRPMPK9qjLvFRa1ywL2skz447M+iDb8wXLFn3tdk=";
+  };
+
+  nativeBuildInputs = [
+    zig
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    autoPatchelfHook
+    patchelf
+  ];
+
+  dontSetZigDefaultFlags = true;
+
+  zigBuildFlagsArray = [
+    "-Doptimize=ReleaseFast"
+    "-Dprebuilt_v8_path=${v8}"
+    "-Dprebuilt_rust_path=${finalAttrs.rustFfi}/lib/liblightpanda_ffi.a"
+    "-Dsnapshot_path=../../snapshot.bin"
+    "-Dversion=${finalAttrs.version}"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    "-Dtarget=${stdenv.hostPlatform.parsed.cpu.name}-linux-gnu.${glibc.version}"
+  ];
+
+  postConfigure = ''
+    ln -s ${finalAttrs.zigDeps} "$ZIG_GLOBAL_CACHE_DIR/p"
+  '';
+
+  # Snapshot must be generated by the same binary that embeds it.
+  preBuild = ''
+    zig build extras -Doptimize=ReleaseFast \
+      ${lib.optionalString stdenv.hostPlatform.isLinux "-Dtarget=${stdenv.hostPlatform.parsed.cpu.name}-linux-gnu.${glibc.version}"} \
+      -Dprebuilt_v8_path=${v8} \
+      -Dprebuilt_rust_path=${finalAttrs.rustFfi}/lib/liblightpanda_ffi.a
+    ${lib.optionalString stdenv.hostPlatform.isLinux ''
+      patchelf --set-interpreter "$(cat "$NIX_CC/nix-support/dynamic-linker")" zig-out/bin/lightpanda-snapshot-creator
+    ''}
+    ./zig-out/bin/lightpanda-snapshot-creator src/snapshot.bin
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "version";
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Headless browser designed for AI and automation";
+    homepage = "https://lightpanda.io";
+    changelog = "https://github.com/lightpanda-io/browser/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.agpl3Only;
+    mainProgram = "lightpanda";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "aarch64-darwin"
+    ];
+    maintainers = with lib.maintainers; [ aaronjheng ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
diff --git a/pkgs/by-name/li/lightpanda/update.sh b/pkgs/by-name/li/lightpanda/update.sh
new file mode 100755
index 000000000000..e4bfac9ca7d1
--- /dev/null
+++ b/pkgs/by-name/li/lightpanda/update.sh
@@ -0,0 +1,68 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl gnugrep gnused yq nix-update
+set -eu -o pipefail
+
+PACKAGE_DIR=$(dirname "$(readlink --canonicalize-existing "${BASH_SOURCE[0]}")")
+OUTPUT_FILE="$PACKAGE_DIR/v8.nix"
+
+cd "$PACKAGE_DIR"
+NIXPKGS_ROOT=$(git rev-parse --show-toplevel)
+cd "$NIXPKGS_ROOT"
+
+# Step 1: bump version, src hash and cargoHash in package.nix.
+nix-update "${1:-lightpanda}"
+
+VERSION=$(nix-instantiate --raw --eval -E "with import ./. {}; lightpanda.version")
+
+ACTION_URL="https://raw.githubusercontent.com/lightpanda-io/browser/${VERSION}/.github/actions/install/action.yml"
+ZIG_V8_TAG=$(curl -fsSL "$ACTION_URL" | yq -r '.inputs."zig-v8".default')
+V8_VERSION=$(curl -fsSL "$ACTION_URL" | yq -r '.inputs.v8.default')
+
+CURRENT_TAG=$(sed -n 's/^  tag = "\(v[0-9.]*\)";/\1/p' "$OUTPUT_FILE")
+if [ "$CURRENT_TAG" == "$ZIG_V8_TAG" ] && grep -q "libc_v8_${V8_VERSION}_" "$OUTPUT_FILE"; then
+  echo "v8 is already at ${ZIG_V8_TAG} (V8 ${V8_VERSION}), nothing to do."
+  exit 0
+fi
+
+fetch_hash() {
+  local platform=$1
+  nix-prefetch-url --type sha256 "https://github.com/lightpanda-io/zig-v8-fork/releases/download/${ZIG_V8_TAG}/libc_v8_${V8_VERSION}_${platform}.a" \
+    | xargs nix hash convert --to sri --hash-algo sha256
+}
+
+cat >"$OUTPUT_FILE" <<EOF
+# Prebuilt V8 static library for lightpanda. Synced with lightpanda's pin by
+# ./update.sh.
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+let
+  tag = "${ZIG_V8_TAG}";
+  v8Version = "${V8_VERSION}";
+  assets = {
+    aarch64-darwin = {
+      name = "macos_aarch64";
+      hash = "$(fetch_hash macos_aarch64)";
+    };
+    aarch64-linux = {
+      name = "linux_aarch64";
+      hash = "$(fetch_hash linux_aarch64)";
+    };
+    x86_64-linux = {
+      name = "linux_x86_64";
+      hash = "$(fetch_hash linux_x86_64)";
+    };
+  };
+  asset = assets.\${stdenv.hostPlatform.system};
+in
+fetchurl {
+  url = "https://github.com/lightpanda-io/zig-v8-fork/releases/download/\${tag}/libc_v8_\${v8Version}_\${asset.name}.a";
+  inherit (asset) hash;
+  meta.sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+}
+EOF
+
+echo "Updated v8 to ${ZIG_V8_TAG} (V8 ${V8_VERSION})."
diff --git a/pkgs/by-name/li/lightpanda/v8.nix b/pkgs/by-name/li/lightpanda/v8.nix
new file mode 100644
index 000000000000..8dbb59046106
--- /dev/null
+++ b/pkgs/by-name/li/lightpanda/v8.nix
@@ -0,0 +1,35 @@
+# Prebuilt V8 static library for lightpanda. Synced with lightpanda's pin by
+# ./update.sh.
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+let
+  tag = "v0.6.4";
+  v8Version = "15.5.35.13";
+  assets = {
+    aarch64-darwin = {
+      name = "macos_aarch64";
+      hash = "sha256-zhkb5ef3yJqCCVfCxzy5R+iK3DwQi4SlxfzjL/IWfXY=";
+    };
+    aarch64-linux = {
+      name = "linux_aarch64";
+      hash = "sha256-7aNirIJFnutzyh1dD8kl1Jee/8KQ84ZB/MGIyelEBhI=";
+    };
+    x86_64-linux = {
+      name = "linux_x86_64";
+      hash = "sha256-sZhih4IsZObQ09TOusoFBPtLcsG3quavBPpu5bmIWwg=";
+    };
+  };
+  asset = assets.${stdenv.hostPlatform.system};
+in
+fetchurl {
+  url = "https://github.com/lightpanda-io/zig-v8-fork/releases/download/${tag}/libc_v8_${v8Version}_${asset.name}.a";
+  inherit (asset) hash;
+  meta = {
+    license = lib.licenses.bsd3;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+}
