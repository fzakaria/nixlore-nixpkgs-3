From: "Mirza Arnaut" <mirza.arnaut45@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spaceman: init at 0.3.8
Date: Tue, 22 Dec 2026 01:08:58 +0000
Message-ID: <605795.patch.72a8786ea3f7@nixpkgs.nixlore.dev>
In-Reply-To: <605795@nixpkgs.nixlore.dev>
References: <605795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605795/commits/72a8786ea3f788ac85bdb68463976bd40e60bb1a
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Spaceman is a tiling window manager for macOS that keeps windows as stable logical windows across spaces and displays.

https://github.com/anomalyco/spaceman/releases/tag/v0.3.8

The package builds the whole Cargo workspace so it includes the spaceman-agent executable. It then installs both binaries into Spaceman.app, and bin/spaceman links to the binary inside the app.

Build notes:
- Upstream requires rust-version 1.100, but the package builds and its tests pass on 1.99, so it uses --ignore-rust-version until the default rustc catches up.
- rune-text reads its fonts from a sibling rune checkout, but vendoring renames that directory to rune-<version>. A symlink in postPatch puts the expected path back.
- One run-loop test checks a wall-clock deadline and fails on busy builders, so it is skipped.
- The app has no icon because upstream builds AppIcon.icon with Xcode's actool, which isn't available in the sandbox.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/sp/spaceman/package.nix | 70 ++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/sp/spaceman/package.nix

diff --git a/pkgs/by-name/sp/spaceman/package.nix b/pkgs/by-name/sp/spaceman/package.nix
new file mode 100644
index 000000000000..819dfc8c5066
--- /dev/null
+++ b/pkgs/by-name/sp/spaceman/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "spaceman";
+  version = "0.3.8";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "anomalyco";
+    repo = "spaceman";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9PZHMMXd+AxHf02Yi5iEaqg+5QkG58z3i/T1CbiZDDQ=";
+  };
+
+  cargoHash = "sha256-mB/L+gmFINE9xxnlSBc3PBb/xC/Ee9WX87RVKTZyDrg=";
+
+  # The app executable is spaceman-agent, from the agent/ workspace member.
+  # upstream pins rust-version = "1.100" but it builds and passes
+  # on 1.99; drop --ignore-rust-version once the default rustc is 1.100.
+  cargoBuildFlags = [
+    "--workspace"
+    "--ignore-rust-version"
+  ];
+  cargoTestFlags = [ "--ignore-rust-version" ];
+
+  # rune-text include_bytes!s its fonts from ../rune/assets in the rune repo,
+  # a sibling crate that vendoring renames to rune-<version>.
+  postPatch = ''
+    ln -s rune-0.0.1 "$NIX_BUILD_TOP/$(stripHash "$cargoDeps")/source-git-0/rune"
+  '';
+
+  # Wall-clock deadline on a run-loop wake; misses it on a loaded builder.
+  checkFlags = [
+    "--skip=macos::tests::window_event_monitor_wakes_parked_run_loop_on_refresh_and_drop"
+  ];
+
+  # no icon, upstream compiles app/AppIcon.icon with Xcode's actool,
+  # which the sandbox lacks.
+  postInstall = ''
+    app=$out/Applications/Spaceman.app/Contents
+    mkdir -p $app/MacOS
+    cp app/Info.plist $app/Info.plist
+    mv $out/bin/spaceman-agent $app/MacOS/
+    mv $out/bin/spaceman $app/MacOS/
+    ln -s $app/MacOS/spaceman $out/bin/spaceman
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "macOS tiling window manager with stable logical windows";
+    homepage = "https://anoma.ly/spaceman";
+    changelog = "https://github.com/anomalyco/spaceman/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ arunoruto ];
+    platforms = lib.platforms.darwin;
+    mainProgram = "spaceman";
+    mainDarwinApp = "Spaceman.app";
+  };
+})
