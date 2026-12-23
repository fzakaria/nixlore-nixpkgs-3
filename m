From: "Rajveer Singh" <therajveersingh@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixbox-cli: init at 0.5.5
Date: Wed, 23 Dec 2026 03:50:00 +0000
Message-ID: <606263.patch.cb809167d444@nixpkgs.nixlore.dev>
In-Reply-To: <606263@nixpkgs.nixlore.dev>
References: <606263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606263/commits/cb809167d4440ec07a0c36ebaf924ea5d641a0c8
X-GitHub-Login: SINGH-RAJVEER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6.2-sol)
---
 pkgs/by-name/ni/nixbox-cli/package.nix | 77 ++++++++++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/ni/nixbox-cli/package.nix

diff --git a/pkgs/by-name/ni/nixbox-cli/package.nix b/pkgs/by-name/ni/nixbox-cli/package.nix
new file mode 100644
index 000000000000..280906a7da52
--- /dev/null
+++ b/pkgs/by-name/ni/nixbox-cli/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  makeWrapper,
+  pkg-config,
+  aws-lc,
+  gh,
+  git,
+  jujutsu,
+  nix,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "nixbox-cli";
+  version = "0.5.5";
+
+  src = fetchFromGitHub {
+    owner = "SINGH-RAJVEER";
+    repo = "nixbox";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Qu49MUl0W0Xx5J0qndqo+cQQzlE99H7NsNyZRaMmVC0=";
+  };
+
+  cargoDepsName = "nixbox-${finalAttrs.version}";
+  cargoHash = "sha256-0otLI6lWXZv0sP1LAWvP7h7vu8xBi0ADPBdQ2I6jJiM=";
+
+  cargoBuildFlags = [
+    "-p"
+    "nixbox-cli"
+  ];
+  cargoTestFlags = finalAttrs.cargoBuildFlags ++ [
+    "-p"
+    "nixbox-cmd"
+  ];
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    makeWrapper
+    pkg-config
+  ];
+  buildInputs = [ aws-lc ];
+  nativeCheckInputs = [
+    git
+    jujutsu
+  ];
+
+  postFixup = ''
+    for executable in nixbox-cli nb; do
+      wrapProgram "$out/bin/$executable" \
+        --suffix PATH : ${
+          lib.makeBinPath [
+            gh
+            git
+            jujutsu
+            nix
+          ]
+        }
+    done
+  '';
+
+  meta = {
+    description = "Command-line package manager for NixOS and Home Manager";
+    homepage = "https://github.com/SINGH-RAJVEER/nixbox";
+    changelog = "https://github.com/SINGH-RAJVEER/nixbox/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ rajveer ];
+    mainProgram = "nixbox-cli";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "aarch64-darwin"
+    ];
+  };
+})
