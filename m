From: "Nick Sweeting" <git@sweeting.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] mercury-parser: preserve the npm entry point for module discovery
Date: Thu, 17 Dec 2026 11:13:30 +0000
Message-ID: <603641.patch.98ab5370a258@nixpkgs.nixlore.dev>
In-Reply-To: <603641@nixpkgs.nixlore.dev>
References: <603641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603641/commits/98ab5370a258c9a8e213a4962287aeb06c2ebdc2
X-GitHub-Login: pirate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217111330.S2A7cpnmFIeCNJZPkFawXk6wKTymT-QzhRXiPlGl5lk@z>

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/me/mercury-parser/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/me/mercury-parser/package.nix b/pkgs/by-name/me/mercury-parser/package.nix
index 5f5b2c1dbae6..c27c1a5aa55c 100644
--- a/pkgs/by-name/me/mercury-parser/package.nix
+++ b/pkgs/by-name/me/mercury-parser/package.nix
@@ -20,7 +20,15 @@ buildNpmPackage (finalAttrs: {
   '';
   makeCacheWritable = true;
   npmDepsHash = "sha256-/nFa2ohkfBrze5spT1OFYlgjJN5XJSDOufTGMlCe5aQ=";
+  # Keep the npm entry point discoverable via realpath for consumers of the
+  # adjacent parser API. The CLI already has a patched Node shebang.
+  postInstall = ''
+    ln -sfn ../lib/node_modules/@jocmp/mercury-parser/cli.js "$out/bin/mercury-parser"
+  '';
   doInstallCheck = true;
+  postInstallCheck = ''
+    test -f "$(dirname "$(realpath "$out/bin/mercury-parser")")/dist/mercury.js"
+  '';
   nativeInstallCheckInputs = [ versionCheckHook ];
   meta = {
     description = "Extract article content and metadata from web pages";
