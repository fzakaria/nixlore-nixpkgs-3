From: "rachyandco" <alexis+github@roussel-zeter.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nym-vpn-app: init at 2026.18.1
Date: Sat, 16 May 2026 14:16:26 +0000
Message-ID: <520938.patch.e7db09bb19ad@nixpkgs.nixlore.dev>
In-Reply-To: <520938@nixpkgs.nixlore.dev>
References: <520938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520938/commits/e7db09bb19ad17559ea19df2780a9ba2e48ffa1d
X-GitHub-Login: rachyandco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ny/nym-vpn-app/package.nix | 94 +++++++++++++++++++++++++
 1 file changed, 94 insertions(+)
 create mode 100644 pkgs/by-name/ny/nym-vpn-app/package.nix

diff --git a/pkgs/by-name/ny/nym-vpn-app/package.nix b/pkgs/by-name/ny/nym-vpn-app/package.nix
new file mode 100644
index 000000000000..82123fc807de
--- /dev/null
+++ b/pkgs/by-name/ny/nym-vpn-app/package.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  rustPlatform,
+  fetchNpmDeps,
+  nym-vpnd,
+  aws-lc,
+  cargo-tauri,
+  glib-networking,
+  libgit2,
+  libayatana-appindicator,
+  nodejs,
+  npmHooks,
+  openssl,
+  pkg-config,
+  protobuf,
+  sqlite,
+  webkitgtk_4_1,
+  wrapGAppsHook4,
+  zstd,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nym-vpn-app";
+
+  __structuredAttrs = true;
+
+  # The app talks to the daemon over gRPC and must match its version. The
+  # update script of nym-vpnd also updates the hashes of this package.
+  inherit (nym-vpnd) version src;
+
+  cargoRoot = "nym-vpn-app/src-tauri";
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+
+  cargoHash = "sha256-ajJ5tgm/61TnjtaZcSpoX9xuRQtlImNrjRHs+9Uqq6c=";
+
+  # This build script syncs a file of the nym workspace, which is not part of
+  # the vendored crate.
+  postPatch = ''
+    echo 'fn main() {}' > "$cargoDepsCopy"/source-git-*/nym-network-defaults-*/build.rs
+
+    # The tray icon library is loaded with dlopen.
+    substituteInPlace "$cargoDepsCopy"/*/libappindicator-sys-*/src/lib.rs \
+      --replace-fail "libayatana-appindicator3.so.1" \
+        "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
+  '';
+
+  npmRoot = "nym-vpn-app";
+  npmDeps = fetchNpmDeps {
+    name = "nym-vpn-app-${finalAttrs.version}-npm-deps";
+    inherit (finalAttrs) src;
+    sourceRoot = "${finalAttrs.src.name}/nym-vpn-app";
+    hash = "sha256-yrbAzLKWuVlMEMcrjiZp0A+/oIMMml6T8riIsLqOS1U=";
+  };
+
+  # There is no git repository to read these from.
+  env = {
+    VERGEN_GIT_BRANCH = "HEAD";
+    VERGEN_GIT_COMMIT_TIMESTAMP = "1970-01-01T00:00:00Z";
+    VERGEN_GIT_SHA = finalAttrs.src.tag;
+  };
+
+  nativeBuildInputs = [
+    cargo-tauri.hook
+    nodejs
+    npmHooks.npmConfigHook
+    pkg-config
+    protobuf
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    aws-lc
+    glib-networking
+    libayatana-appindicator
+    libgit2
+    openssl
+    sqlite
+    webkitgtk_4_1
+    zstd
+  ];
+
+  # The test suite regenerates TypeScript bindings in the source tree.
+  doCheck = false;
+
+  meta = {
+    description = "Desktop client for NymVPN, a VPN client for the Nym mixnet";
+    homepage = "https://nymvpn.com";
+    changelog = "https://github.com/nymtech/nym-vpn-client/releases/tag/nym-vpn-v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ rachyandco ];
+    mainProgram = "nym-vpn-app";
+    platforms = lib.platforms.linux;
+  };
+})
