From: "Lukas Gierth" <lukas.gierth@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] purple-ssh: init at 3.34.2
Date: Fri, 13 Nov 2026 09:06:12 +0000
Message-ID: <587566.patch.2fbc500027d1@nixpkgs.nixlore.dev>
In-Reply-To: <587566@nixpkgs.nixlore.dev>
References: <587566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587566/commits/2fbc500027d184be0a96d6d47573a46013e9ab0f
X-GitHub-Login: lukasgierth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261113090612.pSxNvtuZMD46Ctb8OH-OJ1RwB4pPiiYKcJXlV3BNy6E@z>

Assisted-by: goose deepseek/deepseek-v4.1-flash-1017
---
 pkgs/by-name/pu/purple-ssh/package.nix | 78 ++++++++++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/pu/purple-ssh/package.nix

diff --git a/pkgs/by-name/pu/purple-ssh/package.nix b/pkgs/by-name/pu/purple-ssh/package.nix
new file mode 100644
index 000000000000..ed52b5f06d41
--- /dev/null
+++ b/pkgs/by-name/pu/purple-ssh/package.nix
@@ -0,0 +1,78 @@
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
+  version = "3.34.2";
+
+  __structuredAttrs = true;
+  # mockito's tests bind a local socket.
+  __darwinAllowLocalNetworking = true;
+
+  src = fetchFromGitHub {
+    owner = "erickochen";
+    repo = "purple";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-om3KNppxM7c3hcc/tGkXcRTrZMX6ft8PAqU9m2zGcog=";
+  };
+
+  cargoHash = "sha256-Oq6LN3wzSO5vdbYJ82q6RlfgJtbtYC8BIWVXjmkf0N8=";
+
+  nativeBuildInputs = [
+    installShellFiles
+    makeWrapper
+    pkg-config
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ openssl ];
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
