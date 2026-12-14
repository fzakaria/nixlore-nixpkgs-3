From: "Janis Lange" <janis-lange@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rust-anything: init at 6.0.0
Date: Mon, 14 Dec 2026 12:22:53 +0000
Message-ID: <602302.patch.3eaaf1faddc0@nixpkgs.nixlore.dev>
In-Reply-To: <602302@nixpkgs.nixlore.dev>
References: <602302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602302/commits/3eaaf1faddc0622b1591fea4737a53c29bbe38ae
X-GitHub-Login: monda72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rust-anything/package.nix | 54 +++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/ru/rust-anything/package.nix

diff --git a/pkgs/by-name/ru/rust-anything/package.nix b/pkgs/by-name/ru/rust-anything/package.nix
new file mode 100644
index 000000000000..978f3a38b74d
--- /dev/null
+++ b/pkgs/by-name/ru/rust-anything/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  perl,
+  procps,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rust-anything";
+  version = "6.0.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "erkamyaman";
+    repo = "rust-anything";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8RC/JmOG0Fk9hpf1OF68hjAUBbv1wro4xsjRMx2eZT8=";
+  };
+
+  cargoHash = "sha256-HVsC/bFrRkkVKWUl9RIOo66qs0rgvtBwsyHQ2klz060=";
+
+  # some tests bind and connect to localhost sockets
+  __darwinAllowLocalNetworking = true;
+
+  # the integration tests in tests/ use external toolchains (node, go, etc.),
+  # so only the unit tests are run
+  cargoTestFlags = [
+    "--lib"
+    "--bins"
+  ];
+
+  # a few unit tests spawn ps, kill and perl
+  nativeCheckInputs = [
+    perl
+    procps
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Migrate an app to Rust piece by piece, checked against the original's recorded behavior";
+    homepage = "https://rustanything.ai";
+    changelog = "https://github.com/erkamyaman/rust-anything/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    mainProgram = "rust-anything";
+    maintainers = with lib.maintainers; [ monda72 ];
+  };
+})
