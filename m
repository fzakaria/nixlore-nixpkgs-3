From: "Yoan Wainmann" <106609173+YoanWai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] agent-manager: init at 0.43.1
Date: Sat, 24 Oct 2026 16:50:27 +0000
Message-ID: <578383.patch.47c308154314@nixpkgs.nixlore.dev>
In-Reply-To: <578383@nixpkgs.nixlore.dev>
References: <578383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578383/commits/47c308154314aeb5e05bcb4ac9a92998dcbe59ab
X-GitHub-Login: YoanWai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261024165027.U1nYtQoLbZ5SX86TmcU_Beky3PCNeta5vUD8Xk5XXtE@z>

Terminal UI that runs coding agent CLIs side by side, each in its own
tmux session.

https://github.com/YoanWai/agent-manager/releases/tag/v0.43.1

Assisted-by: Grok Bot
---
 pkgs/by-name/ag/agent-manager/package.nix | 98 +++++++++++++++++++++++
 1 file changed, 98 insertions(+)
 create mode 100644 pkgs/by-name/ag/agent-manager/package.nix

diff --git a/pkgs/by-name/ag/agent-manager/package.nix b/pkgs/by-name/ag/agent-manager/package.nix
new file mode 100644
index 000000000000..f9d891473eeb
--- /dev/null
+++ b/pkgs/by-name/ag/agent-manager/package.nix
@@ -0,0 +1,98 @@
+{
+  lib,
+  buildGo127Module,
+  fetchFromGitHub,
+  makeBinaryWrapper,
+  git,
+  procps,
+  tmux,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGo127Module (finalAttrs: {
+  pname = "agent-manager";
+  __structuredAttrs = true;
+  version = "0.43.1";
+
+  src = fetchFromGitHub {
+    owner = "YoanWai";
+    repo = "agent-manager";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-H1vciNZfNeF3WNln7GW6bNB7NMz3soHp9zo4d1GLxos=";
+  };
+
+  vendorHash = "sha256-iIYkIqpO2gjcC8z8jCc57akV0As2CjZQ75FguTmtKqA=";
+
+  # only the root package is a program for users; the rest are repo tooling and examples
+  excludedPackages = [
+    "examples"
+    "tools"
+  ];
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  nativeCheckInputs = [
+    git
+    procps
+    tmux
+  ];
+
+  checkFlags =
+    let
+      skippedTests = [
+        # these tests expect the working directory to be inside a git
+        # repository, but the fetched source has no .git directory
+        "TestBoundMailboxToolsIgnoreAlternateProfile"
+        "TestQuickWorktreeToggle"
+
+        # the test runs a script with PATH=/usr/bin:/bin, where touch does
+        # not exist in the build sandbox
+        "TestAttachScriptTakesBackTheHostsRequest"
+
+        # these tests start a pane running /bin/dash, which does not exist in
+        # the build sandbox
+        "TestRunInPaneDeliversALongCommandToAShellWithoutLineEditing"
+        "TestRunInPaneLeavesTheAgentInFrontAndNoScript"
+      ];
+    in
+    [ "-skip=^${lib.concatStringsSep "$|^" skippedTests}$" ];
+
+  preCheck = ''
+    # tests that start tmux and spawn sessions need an existing home directory
+    export HOME=$(mktemp -d)
+  '';
+
+  postInstall = ''
+    wrapProgram $out/bin/agent-manager \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          git
+          tmux
+        ]
+      }
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal UI that runs coding agent CLIs side by side, each in its own tmux session";
+    homepage = "https://agent-manager.dev";
+    changelog = "https://github.com/YoanWai/agent-manager/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    mainProgram = "agent-manager";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    maintainers = with lib.maintainers; [ YoanWai ];
+  };
+})
