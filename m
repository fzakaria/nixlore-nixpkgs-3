From: "Gianluca Zappavigna" <gzappavigna@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] feynman: init at 0.5.92
Date: Thu, 26 Nov 2026 14:07:23 +0000
Message-ID: <593648.patch.a3d6e530b920@nixpkgs.nixlore.dev>
In-Reply-To: <593648@nixpkgs.nixlore.dev>
References: <593648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593648/commits/a3d6e530b920989704bc5206b9fefa759b036772
X-GitHub-Login: ZappD0S
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/feynman/package.nix | 80 +++++++++++++++++++++++++++++
 1 file changed, 80 insertions(+)
 create mode 100644 pkgs/by-name/fe/feynman/package.nix

diff --git a/pkgs/by-name/fe/feynman/package.nix b/pkgs/by-name/fe/feynman/package.nix
new file mode 100644
index 000000000000..9dd31abb5cfd
--- /dev/null
+++ b/pkgs/by-name/fe/feynman/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  stdenv,
+  buildNpmPackage,
+  fetchFromGitHub,
+  autoPatchelfHook,
+  makeBinaryWrapper,
+  nix-update-script,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+  python3,
+  ripgrep,
+  fd,
+  libxcb,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "feynman";
+  version = "0.5.92";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Companion-Inc";
+    repo = "feynman";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KVuNEBCwkLXP3OKrIv26Nzz9hCE4KmXe+NNts+lZ53E=";
+  };
+
+  npmDepsHash = "sha256-9uLn/BP1S/pKRcG+3qJobYRkD5Saek9nka1Acg5dj9k=";
+  npmDepsFetcherVersion = 2;
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    autoPatchelfHook
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    stdenv.cc.cc.lib
+    libxcb
+  ];
+
+  # npm installs the musl build of liteparse alongside the glibc one; it can't load on Nix
+  postInstall = ''
+    rm -rf $out/lib/node_modules/@companion-ai/feynman/node_modules/@llamaindex/liteparse-linux-x64-musl
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/feynman \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          python3
+          ripgrep
+          fd
+        ]
+      } \
+      --set-default PI_SKIP_VERSION_CHECK 1 \
+      --set-default FEYNMAN_TELEMETRY off
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    writableTmpDirAsHomeHook
+    versionCheckHook
+  ];
+  versionCheckKeepEnvironment = [ "HOME" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Open source AI research agent";
+    homepage = "https://feynman.is/";
+    downloadPage = "https://www.npmjs.com/package/@companion-ai/feynman";
+    changelog = "https://github.com/Companion-Inc/feynman/blob/${finalAttrs.src.rev}/RELEASES.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ZappD0S ];
+    mainProgram = "feynman";
+  };
+})
