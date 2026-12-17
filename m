From: "Nick Sweeting" <git@sweeting.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] mercury-parser: use the unmodified npm package and check its CLI and API
Date: Thu, 17 Dec 2026 11:13:31 +0000
Message-ID: <603641.patch.3be460dafdba@nixpkgs.nixlore.dev>
In-Reply-To: <603641@nixpkgs.nixlore.dev>
References: <603641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603641/commits/3be460dafdba44425acc50eeb0ebd2c273df7e4a
X-GitHub-Login: pirate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/me/mercury-parser/package.nix | 27 +++++++++++-----------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/me/mercury-parser/package.nix b/pkgs/by-name/me/mercury-parser/package.nix
index c27c1a5aa55c..6f7f582ed3c0 100644
--- a/pkgs/by-name/me/mercury-parser/package.nix
+++ b/pkgs/by-name/me/mercury-parser/package.nix
@@ -2,7 +2,7 @@
   lib,
   fetchFromGitHub,
   buildNpmPackage,
-  versionCheckHook,
+  nodejs,
 }:
 buildNpmPackage (finalAttrs: {
   pname = "mercury-parser";
@@ -14,22 +14,23 @@ buildNpmPackage (finalAttrs: {
     tag = "v${finalAttrs.version}";
     hash = "sha256-yE/odH1Q0TmiWe0VwcizCxuJuuYard9PEGXQp/5gRpY=";
   };
-  # The CLI parses --version but omits it from the call to its entry point.
-  postPatch = ''
-    substituteInPlace cli.js --replace-fail 'addExtractor || x' 'addExtractor || x, version'
-  '';
   makeCacheWritable = true;
   npmDepsHash = "sha256-/nFa2ohkfBrze5spT1OFYlgjJN5XJSDOufTGMlCe5aQ=";
-  # Keep the npm entry point discoverable via realpath for consumers of the
-  # adjacent parser API. The CLI already has a patched Node shebang.
-  postInstall = ''
-    ln -sfn ../lib/node_modules/@jocmp/mercury-parser/cli.js "$out/bin/mercury-parser"
-  '';
   doInstallCheck = true;
-  postInstallCheck = ''
-    test -f "$(dirname "$(realpath "$out/bin/mercury-parser")")/dist/mercury.js"
+  nativeInstallCheckInputs = [ nodejs ];
+  installCheckPhase = ''
+    runHook preInstallCheck
+    "$out/bin/mercury-parser" --help | grep -F 'mercury-parser url-to-parse'
+    # The CLI has no working version flag. Check the installed package and
+    # load its public API from outside the build directory.
+    cd "$TMPDIR"
+    NODE_PATH="$out/lib/node_modules" node <<'JS'
+    const assert = require("node:assert/strict");
+    assert.equal(require("@jocmp/mercury-parser/package.json").version, "${finalAttrs.version}");
+    assert.equal(typeof require("@jocmp/mercury-parser").parse, "function");
+    JS
+    runHook postInstallCheck
   '';
-  nativeInstallCheckInputs = [ versionCheckHook ];
   meta = {
     description = "Extract article content and metadata from web pages";
     homepage = "https://github.com/jocmp/mercury-parser";
