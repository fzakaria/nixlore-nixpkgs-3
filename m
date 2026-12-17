From: "Nick Sweeting" <git@sweeting.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] mercury-parser: init at 3.1.2
Date: Thu, 17 Dec 2026 11:13:26 +0000
Message-ID: <603641.patch.680d1d5b4ec6@nixpkgs.nixlore.dev>
In-Reply-To: <603641@nixpkgs.nixlore.dev>
References: <603641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603641/commits/680d1d5b4ec6fa0036542b75210a877afb57dfef
X-GitHub-Login: pirate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217111326.e-SEeeTcz10gXuD0syWb3qZvgxDZSOE9eSa2UDxDDcs@z>

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/me/mercury-parser/package.nix | 31 ++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/me/mercury-parser/package.nix

diff --git a/pkgs/by-name/me/mercury-parser/package.nix b/pkgs/by-name/me/mercury-parser/package.nix
new file mode 100644
index 000000000000..fbeb3ee495bf
--- /dev/null
+++ b/pkgs/by-name/me/mercury-parser/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildNpmPackage,
+  versionCheckHook,
+}:
+buildNpmPackage (finalAttrs: {
+  pname = "mercury-parser";
+  version = "3.1.2";
+  src = fetchFromGitHub {
+    owner = "jocmp";
+    repo = "mercury-parser";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-yE/odH1Q0TmiWe0VwcizCxuJuuYard9PEGXQp/5gRpY=";
+  };
+  # The CLI parses --version but omits it from the call to its entry point.
+  postPatch = ''
+    substituteInPlace cli.js --replace-fail 'addExtractor || x' 'addExtractor || x, version'
+  '';
+  makeCacheWritable = true;
+  npmDepsHash = "sha256-/nFa2ohkfBrze5spT1OFYlgjJN5XJSDOufTGMlCe5aQ=";
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  meta = {
+    description = "Extract article content and metadata from web pages";
+    homepage = "https://github.com/jocmp/mercury-parser";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.pirate ];
+    mainProgram = "mercury-parser";
+  };
+})
