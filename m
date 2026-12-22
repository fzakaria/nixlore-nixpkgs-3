From: "Daniel Drack" <daniel.drack@fullstacks.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mdformat-go: init at 1.8.0
Date: Tue, 22 Dec 2026 07:35:28 +0000
Message-ID: <605895.patch.bc0af5d48fc5@nixpkgs.nixlore.dev>
In-Reply-To: <605895@nixpkgs.nixlore.dev>
References: <605895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605895/commits/bc0af5d48fc5633593e29b5400a3997ac04fc9eb
X-GitHub-Login: DrackThor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/md/mdformat-go/package.nix | 43 +++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/md/mdformat-go/package.nix

diff --git a/pkgs/by-name/md/mdformat-go/package.nix b/pkgs/by-name/md/mdformat-go/package.nix
new file mode 100644
index 000000000000..b424c39d850f
--- /dev/null
+++ b/pkgs/by-name/md/mdformat-go/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "mdformat-go";
+  version = "1.8.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "DrackThor";
+    repo = "mdformat";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/h3gKm9sbFG0NE16lfSiSg6QW/zZ/ZMEd1ZxjtZPPRI=";
+  };
+
+  vendorHash = "sha256-JFrzxduL0Wr3+CGfAmJbAcaCWRP/vLF6nQWds2aamtw=";
+
+  ldflags = [
+    "-s"
+    "-X github.com/drackthor/mdformat/internal/version.BuildVersion=v${finalAttrs.version}"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Markdown formatter applying a configurable, ordered set of rules";
+    homepage = "https://github.com/DrackThor/mdformat";
+    changelog = "https://github.com/DrackThor/mdformat/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drackthor ];
+    mainProgram = "mdformat";
+  };
+})
