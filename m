From: "rachyandco" <alexis+github@roussel-zeter.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nym-vpnc: init at 2026.18.1
Date: Sat, 16 May 2026 14:16:25 +0000
Message-ID: <520938.patch.d6aa0a404117@nixpkgs.nixlore.dev>
In-Reply-To: <520938@nixpkgs.nixlore.dev>
References: <520938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520938/commits/d6aa0a4041173c39de6284e0174230bdb9feee45
X-GitHub-Login: rachyandco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ny/nym-vpnc/package.nix | 70 ++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/ny/nym-vpnc/package.nix

diff --git a/pkgs/by-name/ny/nym-vpnc/package.nix b/pkgs/by-name/ny/nym-vpnc/package.nix
new file mode 100644
index 000000000000..0f8f8f81c142
--- /dev/null
+++ b/pkgs/by-name/ny/nym-vpnc/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  rustPlatform,
+  nym-vpnd,
+  aws-lc,
+  dbus,
+  libmnl,
+  libnftnl,
+  pkg-config,
+  protobuf,
+  sqlite,
+  versionCheckHook,
+  zstd,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nym-vpnc";
+
+  __structuredAttrs = true;
+
+  # Same Cargo workspace as the daemon, which the CLI must match.
+  inherit (nym-vpnd)
+    version
+    src
+    cargoRoot
+    cargoDeps
+    postPatch
+    ;
+
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+
+  cargoBuildFlags = [ "--package=nym-vpnc" ];
+
+  # There is no git repository to read these from.
+  env = {
+    VERGEN_GIT_BRANCH = "HEAD";
+    VERGEN_GIT_COMMIT_TIMESTAMP = "1970-01-01T00:00:00Z";
+    VERGEN_GIT_SHA = finalAttrs.src.tag;
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    protobuf
+  ];
+
+  buildInputs = [
+    aws-lc
+    dbus
+    libmnl
+    libnftnl
+    sqlite
+    zstd
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  # The test suite needs network access.
+  doCheck = false;
+
+  meta = {
+    description = "Command line client for the NymVPN daemon";
+    homepage = "https://nymvpn.com";
+    changelog = "https://github.com/nymtech/nym-vpn-client/releases/tag/nym-vpn-v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ rachyandco ];
+    mainProgram = "nym-vpnc";
+    platforms = lib.platforms.linux;
+  };
+})
