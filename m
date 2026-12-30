From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vim.tests.test-suite: fix on Darwin
Date: Wed, 30 Dec 2026 04:21:16 +0000
Message-ID: <609270.patch.094cc957e2bc@nixpkgs.nixlore.dev>
In-Reply-To: <609270@nixpkgs.nixlore.dev>
References: <609270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609270/commits/094cc957e2bcb30f8b5bd69989750b5ad6792027
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c986d43c27c84bbdd5b83cdb6f0ccc53dfefecfd)
---
 pkgs/applications/editors/vim/test-suite.nix | 52 +++++++++++++++-----
 1 file changed, 39 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/editors/vim/test-suite.nix b/pkgs/applications/editors/vim/test-suite.nix
index 6da8a5c9ad71..0fc2a50fb25b 100644
--- a/pkgs/applications/editors/vim/test-suite.nix
+++ b/pkgs/applications/editors/vim/test-suite.nix
@@ -1,7 +1,11 @@
 {
   lib,
+  stdenv,
   vim,
   bashInteractive,
+  glibtool,
+  locale,
+  perl,
   writableTmpDirAsHomeHook,
 }:
 
@@ -11,23 +15,45 @@ vim.overrideAttrs (old: {
 
   doCheck = true;
 
+  # The macOS pasteboard only exists in login sessions, not in the Nix daemon's.
+  postPatch =
+    old.postPatch
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      substituteInPlace src/clipboard.c --replace-fail \
+        $'CLIPMETHOD_NONE;\n\tgoto exit;' \
+        $'CLIPMETHOD_NONE;\n\tclip_init(FALSE);\n\tgoto exit;'
+    '';
+
   env = old.env or { } // {
     # Test functions matching this Vim regex are skipped; see src/testdir/runtest.vim.
-    TEST_SKIP_PAT = lib.concatMapStringsSep "\\|" (test: "^${test}(") [
-      # The screendump shows "/bin/sh" in the :terminal status line, so the
-      # shell cannot be swapped for bash (see preCheck); the sandbox /bin/sh is
-      # BusyBox ash, whose banner shows up in the dump.
-      "Test_popup_drag_termwin"
-
-      # GetLatestVimScripts downloads plugins from vim.org.
-      "Test_glvs_default_tar_xz"
-      "Test_glvs_default_vba_gz"
-      "Test_glvs_default_vim_bz2"
-      "Test_glvs_default_vmb"
-    ];
+    TEST_SKIP_PAT = lib.concatMapStringsSep "\\|" (test: "^${test}(") (
+      [
+        # The screendump shows "/bin/sh" in the :terminal status line, so the
+        # shell cannot be swapped for bash (see preCheck); the sandbox /bin/sh is
+        # BusyBox ash, whose banner shows up in the dump.
+        "Test_popup_drag_termwin"
+
+        # GetLatestVimScripts downloads plugins from vim.org.
+        "Test_glvs_default_tar_xz"
+        "Test_glvs_default_vba_gz"
+        "Test_glvs_default_vim_bz2"
+        "Test_glvs_default_vmb"
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [
+        # Expects the temporary directory to be a symlink into /private.
+        "Test_terminal_sync_shell_dir"
+      ]
+    );
   };
 
-  nativeCheckInputs = old.nativeCheckInputs or [ ] ++ [ writableTmpDirAsHomeHook ];
+  nativeCheckInputs =
+    old.nativeCheckInputs or [ ]
+    ++ [ writableTmpDirAsHomeHook ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      (glibtool.overrideAttrs { dontDisableStatic = true; })
+      perl
+      locale
+    ];
 
   preCheck = ''
     export TERM=xterm
