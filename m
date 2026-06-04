From: "Joel Holdsworth" <joel@airwebreathe.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-surgeon: init at 0.1.17
Date: Thu, 04 Jun 2026 17:39:35 +0000
Message-ID: <528046.patch.776b2ec5240e@nixpkgs.nixlore.dev>
In-Reply-To: <528046@nixpkgs.nixlore.dev>
References: <528046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528046/commits/776b2ec5240ed3bb21c0b420de862768f666bf0a
X-GitHub-Login: jhol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (Claude Opus 4.6)
Assisted-by: Hermes Agent (GPT-6.2 Sol)
Co-authored-by: Adam Dinwoodie <adam@dinwoodie.org>
Signed-off-by: Joel Holdsworth <joel@airwebreathe.org.uk>
---
 .../disable-automatic-update-check.patch      | 26 +++++++
 pkgs/by-name/gi/git-surgeon/package.nix       | 70 +++++++++++++++++++
 2 files changed, 96 insertions(+)
 create mode 100644 pkgs/by-name/gi/git-surgeon/disable-automatic-update-check.patch
 create mode 100644 pkgs/by-name/gi/git-surgeon/package.nix

diff --git a/pkgs/by-name/gi/git-surgeon/disable-automatic-update-check.patch b/pkgs/by-name/gi/git-surgeon/disable-automatic-update-check.patch
new file mode 100644
index 000000000000..5af3f521dbcb
--- /dev/null
+++ b/pkgs/by-name/gi/git-surgeon/disable-automatic-update-check.patch
@@ -0,0 +1,26 @@
+From c33f0b367611550b0d510f6bb0af36cfc9018e5f Mon Sep 17 00:00:00 2001
+From: Adam Dinwoodie <adam@dinwoodie.org>
+Date: Fri, 11 Dec 2026 10:18:00 +0000
+Subject: [PATCH] Invert update check logic
+
+A Nix-packaged version of git-surgeon shouldn't check for updates
+automatically, because automatic updates can't be implemented when the
+package is in the Nix store.  Nonetheless, leave a
+`GIT_SURGEON_UPDATE_CHECK` environment variable to allow users who know
+what they're doing to restore the default upstream behaviour.
+---
+ src/update.rs | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/src/update.rs b/src/update.rs
+--- a/src/update.rs
++++ b/src/update.rs
+@@ -282,6 +282,6 @@ fn is_newer_version(latest: &str, current: &str) -> bool {
+ /// Designed to be completely non-blocking and fail-silent.
+ pub fn check_and_notify() {
+-    // Opt-out via environment variable
+-    if std::env::var("GIT_SURGEON_NO_UPDATE_CHECK").is_ok() {
++    // Opt-in via environment variable
++    if std::env::var("GIT_SURGEON_UPDATE_CHECK").is_err() {
+         return;
+     }
diff --git a/pkgs/by-name/gi/git-surgeon/package.nix b/pkgs/by-name/gi/git-surgeon/package.nix
new file mode 100644
index 000000000000..0176d7aefccc
--- /dev/null
+++ b/pkgs/by-name/gi/git-surgeon/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  gitMinimal,
+  installAgentSkills,
+  nix-update-script,
+  python3,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "git-surgeon";
+  version = "0.1.17";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "raine";
+    repo = "git-surgeon";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SeXHYZwhwvkYxFHW694Cp1VKKeehxgOdfKqShuPI7M4=";
+  };
+
+  cargoHash = "sha256-PbhASsdDxmVcIzV+oHIbpX70zjSeNvkwGcbhQRi88rE=";
+
+  # Nix manages updates; permit an explicit opt-in to update notices.
+  patches = [ ./disable-automatic-update-check.patch ];
+
+  nativeBuildInputs = [ installAgentSkills ];
+
+  # At runtime, use the Git on PATH so users can choose their own Git.
+  # gitMinimal is only needed for the integration tests.
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    gitMinimal
+    (python3.withPackages (p: [
+      p.pytest
+      p.pytest-xdist
+    ]))
+  ];
+
+  doInstallCheck = true;
+
+  postInstallCheck = ''
+    # The tests assume Git initializes repositories with a main branch.
+    GIT_CONFIG_GLOBAL=$(mktemp)
+    export GIT_CONFIG_GLOBAL
+    git config --global init.defaultBranch main
+
+    # Test the installed binary instead of compiling a separate debug build.
+    substituteInPlace tests/conftest.py \
+      --replace-fail \
+        'return Path(__file__).parent.parent / "target" / "debug" / "git-surgeon"' \
+        "return Path(\"$out/bin/git-surgeon\")"
+    pytest tests/ -x -n "$NIX_BUILD_CORES"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Git primitives for autonomous coding agents";
+    homepage = "https://github.com/raine/git-surgeon";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jhol ];
+    mainProgram = "git-surgeon";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
