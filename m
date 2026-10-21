From: "Guillaume Fournier" <me@guif.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mitos-unwrapped: init at 0.4.0
Date: Wed, 21 Oct 2026 09:06:07 +0000
Message-ID: <576743.patch.5bb7f72f8e4c@nixpkgs.nixlore.dev>
In-Reply-To: <576743@nixpkgs.nixlore.dev>
References: <576743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576743/commits/5bb7f72f8e4cf44dcbf4cd3e8e4a67e1cba73152
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mitos-unwrapped/package.nix | 89 +++++++++++++++++++++
 1 file changed, 89 insertions(+)
 create mode 100644 pkgs/by-name/mi/mitos-unwrapped/package.nix

diff --git a/pkgs/by-name/mi/mitos-unwrapped/package.nix b/pkgs/by-name/mi/mitos-unwrapped/package.nix
new file mode 100644
index 000000000000..007c594df7d5
--- /dev/null
+++ b/pkgs/by-name/mi/mitos-unwrapped/package.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  runCommand,
+  installShellFiles,
+  copyDesktopItems,
+  pkg-config,
+  aws-lc,
+  git,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mitos-unwrapped";
+  version = "0.4.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "mitos-editor";
+    repo = "mitos";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-CELZL9dEBaVV1/UKiHG6ZQTIXRnooIIOC6X4vMu5y5I=";
+  };
+
+  cargoHash = "sha256-GCUg2ZAnSnO9gY/zv8AjlrF+U7+FaYZul5LJnA8HHj4=";
+
+  nativeBuildInputs = [
+    installShellFiles
+    copyDesktopItems
+    pkg-config
+  ];
+  buildInputs = [ aws-lc ];
+  nativeCheckInputs = [ git ];
+  useNextest = true;
+
+  # these need grammars, which are only added by the mitos wrapper
+  checkFlags =
+    lib.concatMap
+      (t: [
+        "--skip"
+        t
+      ])
+      [
+        "application::render::tests::opening_a_file_publishes_ready_syntax_before_input_frame"
+        "application::render::tests::ready_syntax_is_published_before_first_frame"
+        "application::render::tests::syntax_finishing_during_grace_is_in_the_first_frame"
+        "application::render::tests::syntax_grace_includes_newly_visible_unfocused_splits"
+        "ui::editor::render::syntax_cache::rendering_tests::publication_and_geometry_changes_match_fresh_rendering"
+        "ui::markdown::tests::code_spans_preserve_unicode_overlays_tabs_and_line_endings"
+        "ui::picker::preview::syntax_preview_tests::cached_previews_refresh_language_resources_and_ignore_old_results"
+        "ui::picker::preview::syntax_preview_tests::changing_selection_cancels_the_previous_preview_and_allows_returning"
+        "ui::picker::preview::syntax_preview_tests::preview_highlights_after_50_ms_without_restarting_or_switching_queues"
+        "ui::picker::preview::syntax_preview_tests::queued_results_cannot_publish_to_hidden_or_replaced_previews"
+        "ui::picker::preview::syntax_preview_tests::replacement_preserves_highlighted_preview"
+      ];
+
+  env = {
+    # don't fetch grammars in build.rs
+    MITOS_DISABLE_AUTO_GRAMMAR_BUILD = "1";
+    # adds a `#:schema` line pointing at this release's JSON schemas
+    MITOS_SCHEMA_RELEASE_TAG = finalAttrs.src.tag;
+    # copy only runtime/ to keep the source out of the closure
+    MITOS_DEFAULT_RUNTIME = runCommand "mitos-default-runtime" { } ''
+      cp -r --no-preserve=mode ${finalAttrs.src}/runtime $out
+      rm -rf $out/grammars
+    '';
+  };
+
+  desktopItems = [ "${finalAttrs.src}/contrib/Mitos.desktop" ];
+
+  postInstall = ''
+    installShellCompletion contrib/completion/ms.{bash,fish,zsh}
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Fast and minimal modal text editor, forked from Helix";
+    homepage = "https://github.com/mitos-editor/mitos";
+    changelog = "https://github.com/mitos-editor/mitos/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mpl20;
+    mainProgram = "ms";
+    maintainers = with lib.maintainers; [ giomf ];
+  };
+})
