From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] futo-restic: init at 0.20.0+futo.3
Date: Sun, 20 Dec 2026 02:00:34 +0000
Message-ID: <604904.patch.9b0e3f2e1419@nixpkgs.nixlore.dev>
In-Reply-To: <604904@nixpkgs.nixlore.dev>
References: <604904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604904/commits/9b0e3f2e14191f6c2e76b07ce1a52c6b2a1af0d2
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/restic/futo-restic.nix | 10 +++
 pkgs/by-name/re/restic/generic.nix     | 93 ++++++++++++++++++++++++++
 pkgs/by-name/re/restic/package.nix     | 92 ++-----------------------
 pkgs/top-level/all-packages.nix        |  2 +
 4 files changed, 109 insertions(+), 88 deletions(-)
 create mode 100644 pkgs/by-name/re/restic/futo-restic.nix
 create mode 100644 pkgs/by-name/re/restic/generic.nix

diff --git a/pkgs/by-name/re/restic/futo-restic.nix b/pkgs/by-name/re/restic/futo-restic.nix
new file mode 100644
index 000000000000..33b25f9bf732
--- /dev/null
+++ b/pkgs/by-name/re/restic/futo-restic.nix
@@ -0,0 +1,10 @@
+import ./generic.nix {
+  version = "0.20.0+futo.3";
+  src = {
+    owner = "futo-org";
+    repo = "restic";
+    rev = "194ce8411d68489dfa8122e80a6a263556c8c49a";
+    hash = "sha256-jARGKf9qGbMEH8Y2tQPpGqtXEP67dG0qeegeuOLbFlE=";
+  };
+  vendorHash = "sha256-0X3DE/thqkDe0dKLboz9YrN5xTMwroovEbmjq2PNyek=";
+}
diff --git a/pkgs/by-name/re/restic/generic.nix b/pkgs/by-name/re/restic/generic.nix
new file mode 100644
index 000000000000..f641aedb09ff
--- /dev/null
+++ b/pkgs/by-name/re/restic/generic.nix
@@ -0,0 +1,93 @@
+{
+  version,
+  src,
+  vendorHash,
+}:
+
+{
+  stdenv,
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  makeBinaryWrapper,
+  versionCheckHook,
+  nixosTests,
+  fuse3,
+  openssh,
+  rclone,
+  python3,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "restic";
+  inherit version vendorHash;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub src;
+
+  subPackages = [ "cmd/restic" ];
+
+  nativeBuildInputs = [
+    installShellFiles
+    makeBinaryWrapper
+  ];
+
+  nativeCheckInputs = [ python3 ];
+
+  checkFlags = [
+    # test fails in sandboxed builds
+    "-skip=TestRestoreWithPermissionFailure"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+
+  passthru.tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
+    restic = nixosTests.restic;
+  };
+
+  postPatch = ''
+    rm cmd/restic/cmd_mount_integration_test.go
+  '';
+
+  postInstall = ''
+    wrapProgram $out/bin/restic \
+      --prefix PATH : "${
+        lib.makeBinPath [
+          openssh
+          rclone
+        ]
+      }"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    wrapProgram $out/bin/restic \
+      --suffix PATH : "${lib.makeBinPath [ fuse3 ]}"
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    $out/bin/restic generate \
+      --bash-completion restic.bash \
+      --fish-completion restic.fish \
+      --zsh-completion restic.zsh \
+      --man .
+    installShellCompletion restic.{bash,fish,zsh}
+    installManPage *.1
+  '';
+
+  meta = {
+    homepage = "https://restic.net";
+    changelog = "https://github.com/restic/restic/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    description = "Backup program that is fast, efficient and secure";
+    platforms = with lib.platforms; linux ++ darwin;
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [
+      mbrgm
+      djds
+      dotlambda
+      ryan4yin
+    ];
+    mainProgram = "restic";
+  };
+})
diff --git a/pkgs/by-name/re/restic/package.nix b/pkgs/by-name/re/restic/package.nix
index 6a4fc37a419a..211e42c295c4 100644
--- a/pkgs/by-name/re/restic/package.nix
+++ b/pkgs/by-name/re/restic/package.nix
@@ -1,94 +1,10 @@
-{
-  stdenv,
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  installShellFiles,
-  makeBinaryWrapper,
-  versionCheckHook,
-  nixosTests,
-  fuse3,
-  openssh,
-  rclone,
-  python3,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "restic";
+import ./generic.nix rec {
   version = "0.20.0";
-
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
+  src = {
     owner = "restic";
     repo = "restic";
-    tag = "v${finalAttrs.version}";
+    tag = "v${version}";
     hash = "sha256-gw6lxLeuD33KGpUurYERK4AgntBHe38lmG6coQlFIR0=";
   };
-
   vendorHash = "sha256-0X3DE/thqkDe0dKLboz9YrN5xTMwroovEbmjq2PNyek=";
-
-  subPackages = [ "cmd/restic" ];
-
-  nativeBuildInputs = [
-    installShellFiles
-    makeBinaryWrapper
-  ];
-
-  nativeCheckInputs = [ python3 ];
-
-  checkFlags = [
-    # test fails in sandboxed builds
-    "-skip=TestRestoreWithPermissionFailure"
-  ];
-
-  doInstallCheck = true;
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  versionCheckProgramArg = "version";
-
-  passthru.tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
-    restic = nixosTests.restic;
-  };
-
-  postPatch = ''
-    rm cmd/restic/cmd_mount_integration_test.go
-  '';
-
-  postInstall = ''
-    wrapProgram $out/bin/restic \
-      --prefix PATH : "${
-        lib.makeBinPath [
-          openssh
-          rclone
-        ]
-      }"
-  ''
-  + lib.optionalString stdenv.hostPlatform.isLinux ''
-    wrapProgram $out/bin/restic \
-      --suffix PATH : "${lib.makeBinPath [ fuse3 ]}"
-  ''
-  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    $out/bin/restic generate \
-      --bash-completion restic.bash \
-      --fish-completion restic.fish \
-      --zsh-completion restic.zsh \
-      --man .
-    installShellCompletion restic.{bash,fish,zsh}
-    installManPage *.1
-  '';
-
-  meta = {
-    homepage = "https://restic.net";
-    changelog = "https://github.com/restic/restic/blob/${finalAttrs.src.rev}/CHANGELOG.md";
-    description = "Backup program that is fast, efficient and secure";
-    platforms = with lib.platforms; linux ++ darwin;
-    license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [
-      mbrgm
-      djds
-      dotlambda
-      ryan4yin
-    ];
-    mainProgram = "restic";
-  };
-})
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 564f79099b3a..d628e709c252 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6967,6 +6967,8 @@ with pkgs;
       fusePackages.fuse_3
   );
 
+  futo-restic = callPackage ../by-name/re/restic/futo-restic.nix { };
+
   gpm-ncurses = gpm.override { withNcurses = true; };
 
   btop-cuda = btop.override { cudaSupport = true; };
