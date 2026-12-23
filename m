From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ms-teams-cli: init at 0.14.0
Date: Wed, 23 Dec 2026 11:05:48 +0000
Message-ID: <606352.patch.beb3b3d00188@nixpkgs.nixlore.dev>
In-Reply-To: <606352@nixpkgs.nixlore.dev>
References: <606352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606352/commits/beb3b3d001887bea07f052dd74401fbbc6fa10ea
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ms/ms-teams-cli/package.nix | 52 ++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/ms/ms-teams-cli/package.nix

diff --git a/pkgs/by-name/ms/ms-teams-cli/package.nix b/pkgs/by-name/ms/ms-teams-cli/package.nix
new file mode 100644
index 000000000000..8055d6c931b8
--- /dev/null
+++ b/pkgs/by-name/ms/ms-teams-cli/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  aws-lc,
+  cacert,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ms-teams-cli";
+  version = "0.14.0";
+  __structuredAttrs = true;
+  __darwinAllowLocalNetworking = true;
+
+  src = fetchFromGitHub {
+    owner = "osodevops";
+    repo = "ms-teams-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-b61CjzEnUqzTNHqNJH14rQON/vXXoMlkKfDbA9B9cxI=";
+  };
+
+  cargoHash = "sha256-kJWPvyeLXvmykqdIslREByKvTREhATRfIUjG/8JlSE0=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    aws-lc
+  ];
+
+  nativeCheckInputs = [ cacert ];
+
+  # buildRustPackage sets RUST_LOG="" by default, which causes tracing_subscriber
+  # to suppress warn! logs that the CLI tests assert on.
+  preCheck = ''
+    unset RUST_LOG
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A fast, single-binary Microsoft Teams CLI built in Rust — agent-first design, structured JSON output, real-time webhooks, and full Graph API coverage";
+    homepage = "https://github.com/osodevops/ms-teams-cli";
+    changelog = "https://github.com/osodevops/ms-teams-cli/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "ms-teams-cli";
+  };
+})
