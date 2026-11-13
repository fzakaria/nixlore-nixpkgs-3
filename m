From: "Lukas Gierth" <lukas.gierth@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] purple-ssh: init at 3.35.0
Date: Fri, 13 Nov 2026 09:06:12 +0000
Message-ID: <587566.patch.3828ec17f1f7@nixpkgs.nixlore.dev>
In-Reply-To: <587566@nixpkgs.nixlore.dev>
References: <587566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587566/commits/3828ec17f1f7671869f6bdb4d235276e4fb14bc8
X-GitHub-Login: lukasgierth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes the nix-darwin test fix: nix-darwin's /etc/zshenv replaces PATH in
every zsh, `zsh -c` included, so the fake docker the container tests put in
PATH is not found. Exporting __NIX_DARWIN_SET_ENVIRONMENT_DONE in preCheck
skips that setup; sandboxed darwin builders have no nix-darwin and are
unaffected.

Release notes: https://github.com/erickochen/purple/releases/tag/v3.35.0

Assisted-by: goose deepseek/deepseek-v4.1-flash-1017
Co-authored-by: Pi AI Agent (deepseek-v4.1-flash-1017) <pi@users.noreply.local>
---
 pkgs/by-name/pu/purple-ssh/package.nix | 83 ++++++++++++++++++++++++++
 1 file changed, 83 insertions(+)
 create mode 100644 pkgs/by-name/pu/purple-ssh/package.nix

diff --git a/pkgs/by-name/pu/purple-ssh/package.nix b/pkgs/by-name/pu/purple-ssh/package.nix
new file mode 100644
index 000000000000..5fd90c942f18
--- /dev/null
+++ b/pkgs/by-name/pu/purple-ssh/package.nix
@@ -0,0 +1,83 @@
+{
+  fetchFromGitHub,
+  installShellFiles,
+  lib,
+  makeWrapper,
+  nix-update-script,
+  openssh,
+  openssl,
+  pkg-config,
+  rustPlatform,
+  stdenv,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "purple-ssh";
+  version = "3.35.0";
+
+  __structuredAttrs = true;
+  # mockito's tests bind a local socket.
+  __darwinAllowLocalNetworking = true;
+
+  src = fetchFromGitHub {
+    owner = "erickochen";
+    repo = "purple";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-VaAlNwoylHwqZb8n9a5q88ZipPb533M0Dmsk5d4jpL8=";
+  };
+
+  cargoHash = "sha256-fp3cILjkDFWj0ouhebbwEejceNGc9uRR2JO0OwlGLWg=";
+
+  nativeBuildInputs = [
+    installShellFiles
+    makeWrapper
+    pkg-config
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ openssl ];
+
+  # nix-darwin's /etc/zshenv replaces PATH, hiding the test's fake docker.
+  preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    export __NIX_DARWIN_SET_ENVIRONMENT_DONE=1
+  '';
+
+  nativeCheckInputs = [
+    openssh
+    writableTmpDirAsHomeHook
+  ];
+
+  checkFlags = [
+    # Assumes /bin/sh is not bash: in the sandbox, bash prefixes the wrapped
+    # run's error with "line 0:", so it differs from the plain run.
+    "--skip=snippet::tests::test_wrap_interactive_runs_plainly_on_other_login_shells"
+    # Hardcodes PATH=/usr/bin:/bin:/usr/local/bin and expects ssh there.
+    "--skip=a_host_ssh_reports_as_direct_is_answered_on_a_prompt_it_cannot_place"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd purple \
+      --bash <($out/bin/purple --completions bash) \
+      --fish <($out/bin/purple --completions fish) \
+      --zsh <($out/bin/purple --completions zsh)
+  '';
+
+  # ssh, scp, ssh-keygen and ssh-add are used for every core action
+  postFixup = ''
+    wrapProgram $out/bin/purple --suffix PATH : ${lib.makeBinPath [ openssh ]}
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal SSH manager and SSH config editor";
+    homepage = "https://getpurple.sh";
+    license = lib.licenses.mit;
+    mainProgram = "purple";
+    maintainers = [ lib.maintainers.lukasgierth ];
+    platforms = lib.platforms.unix;
+  };
+})
