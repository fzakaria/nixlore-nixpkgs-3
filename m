From: "Rajveer Singh" <therajveersingh@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixbox-tui: init at 0.5.5
Date: Wed, 23 Dec 2026 03:49:57 +0000
Message-ID: <606263.patch.faf293fb65c5@nixpkgs.nixlore.dev>
In-Reply-To: <606263@nixpkgs.nixlore.dev>
References: <606263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606263/commits/faf293fb65c5bb4aacfa84fce5d01ebb12601070
X-GitHub-Login: SINGH-RAJVEER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223034957.4PMA2DmRakBnwFiloYkTMWXEjUJnijd93j_TSycyPBU@z>

Assisted-by: Codex (gpt-6.2-sol)
---
 pkgs/by-name/ni/nixbox-tui/package.nix | 62 ++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/ni/nixbox-tui/package.nix

diff --git a/pkgs/by-name/ni/nixbox-tui/package.nix b/pkgs/by-name/ni/nixbox-tui/package.nix
new file mode 100644
index 000000000000..9f643b4056ef
--- /dev/null
+++ b/pkgs/by-name/ni/nixbox-tui/package.nix
@@ -0,0 +1,62 @@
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
+  pname = "nixbox-tui";
+  version = "0.5.5";
+
+  src = fetchFromGitHub {
+    owner = "SINGH-RAJVEER";
+    repo = "nixbox";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Qu49MUl0W0Xx5J0qndqo+cQQzlE99H7NsNyZRaMmVC0=";
+  };
+
+  cargoHash = "sha256-0otLI6lWXZv0sP1LAWvP7h7vu8xBi0ADPBdQ2I6jJiM=";
+
+  cargoBuildFlags = [
+    "-p"
+    "nixbox-tui"
+  ];
+  cargoTestFlags = finalAttrs.cargoBuildFlags;
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    makeWrapper
+    pkg-config
+  ];
+  buildInputs = [ aws-lc ];
+  nativeCheckInputs = [ git ];
+
+  postFixup = ''
+    wrapProgram "$out/bin/nixbox" \
+      --suffix PATH : ${
+        lib.makeBinPath [
+          gh
+          git
+          jujutsu
+          nix
+        ]
+      }
+  '';
+
+  meta = {
+    description = "Terminal UI for managing packages in NixOS and Home Manager configurations";
+    homepage = "https://github.com/SINGH-RAJVEER/nixbox";
+    changelog = "https://github.com/SINGH-RAJVEER/nixbox/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ rajveer ];
+    mainProgram = "nixbox";
+    platforms = lib.platforms.linux;
+  };
+})
