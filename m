From: "John Rinehart" <johnrichardrinehart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fsend: init at 1.24.1
Date: Mon, 28 Dec 2026 23:15:49 +0000
Message-ID: <608713.patch.0c0c4fd051c9@nixpkgs.nixlore.dev>
In-Reply-To: <608713@nixpkgs.nixlore.dev>
References: <608713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608713/commits/0c0c4fd051c948ca061c4b32e7842fe10c8450b1
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity using Gemini Carbon (High)
---
 pkgs/by-name/fs/fsend/package.nix | 72 +++++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/fs/fsend/package.nix

diff --git a/pkgs/by-name/fs/fsend/package.nix b/pkgs/by-name/fs/fsend/package.nix
new file mode 100644
index 000000000000..c631c5704178
--- /dev/null
+++ b/pkgs/by-name/fs/fsend/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  buildGo127Module,
+  fetchFromGitHub,
+  installShellFiles,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGo127Module (finalAttrs: {
+  pname = "fsend";
+  version = "1.24.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "polius";
+    repo = "fsend";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-LH3EOtoqP+G40ZyNK9mTkAzG9zarwTlOzEgPjTHA6t0=";
+  };
+
+  vendorHash = "sha256-ETOB3DtDbHBD+haa00AIhbyQUkONX/W7dcszGPWctok=";
+
+  subPackages = [ "cmd/fsend" ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/polius/fsend/internal/version.Version=${finalAttrs.version}"
+  ];
+
+  postBuild = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    go run -tags fsend_man -ldflags "$ldflags" ./cmd/fsend __man manpages
+  '';
+
+  # Run unit tests across all packages (not only subPackages).
+  # Provide writable XDG paths for adrg/xdg init(), and skip the three
+  # TestPairOverInternet_* tests that require a non-loopback interface for
+  # pion/ice host candidate gathering (unavailable in the Nix build sandbox).
+  checkTargets = [ "./..." ];
+  preCheck = ''
+    export HOME="$TMPDIR"
+    export XDG_CONFIG_HOME="$TMPDIR/config"
+    export XDG_CACHE_HOME="$TMPDIR/cache"
+  '';
+  checkFlags = [ "-skip=^TestPairOverInternet_" ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installManPage manpages/*
+    installShellCompletion --cmd fsend \
+      --bash <($out/bin/fsend completion bash) \
+      --fish <($out/bin/fsend completion fish) \
+      --zsh <($out/bin/fsend completion zsh)
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Peer-to-peer, end-to-end encrypted file transfer CLI";
+    homepage = "https://github.com/polius/fsend";
+    changelog = "https://github.com/polius/fsend/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ johnrichardrinehart ];
+    mainProgram = "fsend";
+  };
+})
