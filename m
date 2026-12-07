From: "Harshith Madhadi" <harshith@nothr.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zasper: init at 2.3.1
Date: Mon, 07 Dec 2026 09:45:30 +0000
Message-ID: <598685.patch.04fd61729d9e@nixpkgs.nixlore.dev>
In-Reply-To: <598685@nixpkgs.nixlore.dev>
References: <598685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598685/commits/04fd61729d9ecb666b0dadd794cdb517e9e45201
X-GitHub-Login: NotHr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 pkgs/by-name/za/zasper/package.nix | 78 ++++++++++++++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/za/zasper/package.nix

diff --git a/pkgs/by-name/za/zasper/package.nix b/pkgs/by-name/za/zasper/package.nix
new file mode 100644
index 000000000000..ce374895c3f4
--- /dev/null
+++ b/pkgs/by-name/za/zasper/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  buildGoModule,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nodejs_22,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "zasper";
+  version = "2.3.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "zasper-io";
+    repo = "zasper";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-r3c5wUGOWMqyGcWu6OLphx3f0RT9/xbd7o+AHQlAhHI=";
+  };
+
+  vendorHash = "sha256-RLrxeBYqLPbfTVb4pAsnX3Pk62e6D7JyTAPHedpYJhc=";
+
+  # The Go binary embeds ui/build (see spa.go), so the web UI is built first.
+  ui = buildNpmPackage {
+    pname = "${finalAttrs.pname}-ui";
+    inherit (finalAttrs) version src;
+    sourceRoot = "${finalAttrs.src.name}/ui";
+
+    __structuredAttrs = true;
+
+    strictDeps = true;
+
+    nodejs = nodejs_22;
+
+    npmDepsHash = "sha256-oUod24CF7K9A8CYSF6VaCiRGZqWxVNG6fDjV6UNzEeY=";
+
+    installPhase = ''
+      runHook preInstall
+      cp -r build $out
+      runHook postInstall
+    '';
+  };
+
+  preBuild = ''
+    cp -r ${finalAttrs.ui} ui/build
+    chmod -R u+w ui/build
+  '';
+
+  # Only build the main binary; skip test helpers such as internal/agents/agenttest/fakeagent.
+  subPackages = [ "." ];
+
+  ldflags = [
+    "-s"
+    "-X main.version=${finalAttrs.version}"
+    "-X main.installMethod=nix"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru = {
+    inherit (finalAttrs) ui;
+    updateScript = nix-update-script { extraArgs = [ "--subpackage=ui" ]; };
+  };
+
+  meta = {
+    description = "High-performance IDE for Jupyter notebooks";
+    homepage = "https://zasper.io";
+    changelog = "https://github.com/zasper-io/zasper/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ nothr ];
+    mainProgram = "zasper";
+    platforms = lib.platforms.unix;
+  };
+})
