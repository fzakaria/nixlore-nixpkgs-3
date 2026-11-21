From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] stalwart-keep: init at 1.0.2
Date: Sat, 21 Nov 2026 12:32:42 +0000
Message-ID: <591265.patch.46c00c14bb85@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/46c00c14bb855a5bcdd23433cc660dea54cf6550
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ephemeral key-value store and event stream server for
clustered applications. Intended to be used with `stalwart`
as drop in replacement for `valkey`, or `redis` for in-memory
store.

* changelog: https://github.com/stalwartlabs/keep/releases/tag/v1.0.2
* upstream does not support 32-bit
---
 .../01-remove-cargo-config.patch              |  8 ++
 pkgs/by-name/st/stalwart-keep/package.nix     | 74 +++++++++++++++++++
 2 files changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/st/stalwart-keep/01-remove-cargo-config.patch
 create mode 100644 pkgs/by-name/st/stalwart-keep/package.nix

diff --git a/pkgs/by-name/st/stalwart-keep/01-remove-cargo-config.patch b/pkgs/by-name/st/stalwart-keep/01-remove-cargo-config.patch
new file mode 100644
index 000000000000..7adf52451f1e
--- /dev/null
+++ b/pkgs/by-name/st/stalwart-keep/01-remove-cargo-config.patch
@@ -0,0 +1,8 @@
+diff --git a/.cargo/config.toml b/.cargo/config.toml
+deleted file mode 100644
+index 059c0a6..0000000
+--- a/.cargo/config.toml
++++ /dev/null
+@@ -1,2 +0,0 @@
+-[target.'cfg(all(target_arch = "x86_64", not(target_env = "musl")))']
+-rustflags = ["-C", "target-cpu=x86-64-v2"]
diff --git a/pkgs/by-name/st/stalwart-keep/package.nix b/pkgs/by-name/st/stalwart-keep/package.nix
new file mode 100644
index 000000000000..010fa61868ec
--- /dev/null
+++ b/pkgs/by-name/st/stalwart-keep/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  versionCheckHook,
+
+  aws-lc,
+  pkg-config,
+  zstd,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "stalwart-keep";
+  version = "1.0.2";
+
+  src = fetchFromGitHub {
+    owner = "stalwartlabs";
+    repo = "keep";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2U1jO5nm2qNazNyehRte6GbOycKjcxbEptKH/rgSYoo=";
+  };
+
+  patches = [
+    # support for older cpus
+    ./01-remove-cargo-config.patch
+  ];
+
+  cargoHash = "sha256-GrJ8uKLznlAyXIAZrLuFPV5drxcEV/pzFOigyOKS0vI=";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    aws-lc
+    zstd
+  ];
+
+  cargoBuildFlags = [
+    "-p"
+    "keep-server"
+    "--bin"
+    "keep"
+  ];
+
+  doCheck = true;
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  meta = {
+    description = "Ephemeral key-value store and event stream server for clustered applications";
+    longDescription = ''
+      Stalwart Keep is an ephemeral state and cluster messaging server for clustered applications
+      with a thread-per-core, share-nothing design.
+    '';
+    homepage = "https://github.com/stalwartlabs/keep";
+    changelog = "https://github.com/stalwartlabs/keep/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.OR [
+      lib.licenses.agpl3Only
+      lib.licenses.stalwart
+    ];
+    mainProgram = "keep";
+    maintainers = with lib.maintainers; [
+      debtquity
+    ];
+    platforms = lib.platforms.linux;
+    badPlatforms = [ lib.systems.inspect.patterns.is32bit ];
+  };
+})
