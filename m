From: "Issai H" <git@issai.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] betaflight-app: 2026.6.2 -> 2026.12.1
Date: Wed, 09 Dec 2026 04:56:01 +0000
Message-ID: <599691.patch.771638df884f@nixpkgs.nixlore.dev>
In-Reply-To: <599691@nixpkgs.nixlore.dev>
References: <599691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599691/commits/771638df884fff9afa8179e417f98b9de58df3dc
X-GitHub-Login: TheLimifiedLime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/betaflight-app/package.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/be/betaflight-app/package.nix b/pkgs/by-name/be/betaflight-app/package.nix
index 252d13ef21c0..4ba13779f40c 100644
--- a/pkgs/by-name/be/betaflight-app/package.nix
+++ b/pkgs/by-name/be/betaflight-app/package.nix
@@ -16,23 +16,23 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "betaflight-app";
-  version = "2026.6.2";
+  version = "2026.12.1";
   __structuredAttrs = true;
   src = fetchFromGitHub {
     owner = "betaflight";
     repo = "betaflight-app";
     tag = "${finalAttrs.version}";
-    hash = "sha256-vh95IiGBaMLtmn87f/fsvP5qM+DgU7CP1+19t3oi5rs=";
+    hash = "sha256-N233ZgcZBgfSiSCUaZhK7CUnd+kX5n7o935//EBetSY=";
   };
 
-  cargoHash = "sha256-UNrUFmGfnryO4RWnst64C0AQN2cR+ioTtybtl6azMcA=";
+  cargoHash = "sha256-smQSwJ6WKYEgsQ0yIq+mk4UxVrs4oYhDaqmj9YwrXAc=";
   cargoRoot = "src-tauri";
 
   buildAndTestSubdir = finalAttrs.cargoRoot;
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-M6k/wXnLgmt2HyfnDW0XcOY/zfngjaDRHoASGkngfX0=";
+    hash = "sha256-z+5I5eC4xmqQuiffXF5qL5cPbGdpxPR6O5XvcmGT8+8=";
     fetcherVersion = 2;
   };
 
@@ -51,9 +51,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   postPatch = ''
-    # Replace commitHash used by the app
-    substituteInPlace vite.config.js \
-      --replace-fail 'child.execSync("git rev-parse --short HEAD").toString().trim()' '"${finalAttrs.src.rev}"'
+    # substitute the commit hash with the version as the app tries to call out to git for it.
+    substituteInPlace scripts/git-commit-hash.ts \
+      --replace-fail 'exec = execFileSync,' 'exec = () => "${finalAttrs.version}",'
+    # edit the test to expect the version instead of a commit hash
+    substituteInPlace test/scripts/git_commit_hash.test.ts \
+      --replace-fail 'expect(getCommitHash()).toMatch(/^[0-9a-f]{4,40}$/);' \
+                     'expect(getCommitHash()).toBe("${finalAttrs.version}");'
   '';
 
   checkPhase = ''
