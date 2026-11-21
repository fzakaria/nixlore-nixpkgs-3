From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] ms-teams-cli: init at 0.14.0
Date: Sat, 21 Nov 2026 12:31:22 +0000
Message-ID: <591265.patch.56b8488f1563@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/56b8488f1563a6b73a59c9bf94657b6eb8e78826
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ms/ms-teams-cli/package.nix | 63 ++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/ms/ms-teams-cli/package.nix

diff --git a/pkgs/by-name/ms/ms-teams-cli/package.nix b/pkgs/by-name/ms/ms-teams-cli/package.nix
new file mode 100644
index 000000000000..adf24276dba4
--- /dev/null
+++ b/pkgs/by-name/ms/ms-teams-cli/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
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
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    # rustls-platform-verifier calls Security.framework (trustd), which is
+    # blocked in the Darwin Nix sandbox (OSStatus -26276).
+    "--skip=a_command_holds_presence_through_set_presence_when_asked"
+    "--skip=a_command_sends_no_presence_write_by_default"
+    "--skip=a_root_trusted_through_ssl_cert_file_gets_requests_through_an_inspecting_proxy"
+    "--skip=chat_members_add_keeps_the_location_id_when_the_read_back_fails"
+    "--skip=chat_members_add_reads_the_member_back_after_an_empty_201"
+  ];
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
