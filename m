From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencommit: 3.3.12 -> 4.0.1
Date: Sat, 12 Dec 2026 23:33:04 +0000
Message-ID: <601591.patch.066d57f215a4@nixpkgs.nixlore.dev>
In-Reply-To: <601591@nixpkgs.nixlore.dev>
References: <601591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601591/commits/066d57f215a47961a8bf7f2088f8bd23736a2eb1
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 doc/release-notes/rl-2705.section.md   |  5 +++++
 pkgs/by-name/op/opencommit/package.nix | 12 +++++++++---
 2 files changed, 14 insertions(+), 3 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index bb757c7658de..fe85e4275979 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -30,6 +30,11 @@
 
 - `rauthy` has been updated from 0.37 to 0.38, which contains breaking changes. See the [upstream changelog](https://github.com/sebadob/rauthy/releases/tag/v0.38.0) for more details.
 
+- `opencommit` 4.0.1 only reads commit message formatting options from the repository's `.env` file.
+  Set other options in the shell or with `oco config set`. Use `OCO_API_KEY` for providers that require a key.
+  `oco --yes` no longer prompts, stages files or pushes commits.
+  See the [4.0.0 release notes](https://github.com/di-sukharev/opencommit/releases/tag/v4.0.0) for provider changes and migration instructions.
+
 - `secretive` has been updated from 3.0.4 to 4.0.0, which requires macOS 15 or later. See the [upstream release notes](https://github.com/maxgoedjen/secretive/releases/tag/v4.0.0).
 
 - The `velero` 1.19.0 server skips existing Restic backups during sync and can no longer restore them.
diff --git a/pkgs/by-name/op/opencommit/package.nix b/pkgs/by-name/op/opencommit/package.nix
index 79ea75b926b4..4b094185d21f 100644
--- a/pkgs/by-name/op/opencommit/package.nix
+++ b/pkgs/by-name/op/opencommit/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
+  gitMinimal,
   nix-update-script,
   npm-lockfile-fix,
 }:
@@ -10,23 +11,28 @@ buildNpmPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "opencommit";
-  version = "3.3.12";
+  version = "4.0.1";
 
   src = fetchFromGitHub {
     owner = "di-sukharev";
     repo = "opencommit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5mI7D+KUXkLLuRi18IqI+xOiW49YKNbvG6MkAzbfl6I=";
+    hash = "sha256-kdzXBTTWVa/lc9kyqzuu74eKbBrUYS9ywzjSmnTg3xY=";
     postFetch = ''
       # Fix lockfile issues with bundled dependencies
       ${lib.getExe npm-lockfile-fix} $out/package-lock.json
     '';
   };
 
-  npmDepsHash = "sha256-m4TtvXOffgJV6ZlhGLslnllOdRTl4Q5EriE6r24QYVI=";
+  npmDepsHash = "sha256-utR+6h+H49oJeGPi/RncqCBor6pcmGVdnf/uhIvoFo4=";
 
   doCheck = true;
 
+  # The tests start HTTP servers on 127.0.0.1.
+  __darwinAllowLocalNetworking = true;
+
+  nativeCheckInputs = [ gitMinimal ];
+
   checkPhase = ''
     runHook preCheck
     npm run test:unit
