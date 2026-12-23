From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lazypeon: init at 0.1.1
Date: Wed, 23 Dec 2026 00:19:44 +0000
Message-ID: <606219.patch.c699a801cf83@nixpkgs.nixlore.dev>
In-Reply-To: <606219@nixpkgs.nixlore.dev>
References: <606219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606219/commits/c699a801cf83b5205df55cd0e0f6df8344d691fb
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/la/lazypeon/package.nix | 65 ++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/la/lazypeon/package.nix

diff --git a/pkgs/by-name/la/lazypeon/package.nix b/pkgs/by-name/la/lazypeon/package.nix
new file mode 100644
index 000000000000..91e78b9ac852
--- /dev/null
+++ b/pkgs/by-name/la/lazypeon/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  fetchFromGitHub,
+  aws-lc,
+  nix-update-script,
+  pkg-config,
+  pkgsCross,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "lazypeon";
+  version = "0.1.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Faugus";
+    repo = "lazypeon";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-gD89ehdS1Kij5o4cRSBKb4zC5lRNGKwkd53ztfhMtpI=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ aws-lc ];
+
+  cargoHash = "sha256-p15S9jaiXUjkD+6rjcdF5uc7tFh3d9As9bubQ773sfA=";
+
+  postInstall = ''
+    install -Dm644 ${lib.getExe finalAttrs.passthru.gamelogin} -t $out/libexec/openbnet
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  cargoTestFlags = [ "--workspace" ];
+
+  passthru = {
+    gamelogin = pkgsCross.mingw-ucrt-x86_64-llvm.rustPlatform.buildRustPackage {
+      inherit (finalAttrs) version src cargoDeps;
+      __structuredAttrs = true;
+      buildAndTestSubdir = "crates/openbnet-gamelogin";
+      # avoid needing libunwind.dll
+      env.CARGO_TARGET_X86_64_PC_WINDOWS_GNULLVM_RUSTFLAGS = "-C target-feature=+crt-static";
+      pname = "openbnet-gamelogin";
+      meta = finalAttrs.meta // {
+        description = "Windows helper that hands a Battle.net login to a game";
+        mainProgram = "openbnet-gamelogin.exe";
+        platforms = lib.platforms.windows;
+      };
+    };
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Command-line Battle.net client built on openbnet";
+    homepage = "https://github.com/Faugus/lazypeon";
+    changelog = "https://github.com/Faugus/lazypeon/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ keenanweaver ];
+    platforms = lib.platforms.linux;
+    mainProgram = "lazypeon";
+  };
+})
