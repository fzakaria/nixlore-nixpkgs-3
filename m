From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snyk: 1.1309.1 -> 1.1310.0
Date: Fri, 18 Dec 2026 17:37:06 +0000
Message-ID: <604320.patch.fa8e7e3c542d@nixpkgs.nixlore.dev>
In-Reply-To: <604320@nixpkgs.nixlore.dev>
References: <604320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604320/commits/fa8e7e3c542d649303115e3668e484b92c4c3213
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/sn/snyk/package.nix | 24 ++++++++++++++++--------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/sn/snyk/package.nix b/pkgs/by-name/sn/snyk/package.nix
index 81d4fe253d1c..85f77a922f6c 100644
--- a/pkgs/by-name/sn/snyk/package.nix
+++ b/pkgs/by-name/sn/snyk/package.nix
@@ -12,15 +12,15 @@ buildNpmPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "snyk";
-  version = "1.1309.1";
+  version = "1.1310.0";
 
   src = fetchFromGitHub {
     owner = "snyk";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sWjTxATKNI30h4vbHOZ/aCaOaFxmmYG2tup9hMfqG/s=";
+    hash = "sha256-ViLCNgugBftLmdxxn7XsGJhpCKnXwVVCVKrl3T5B35Q=";
 
-    # TODO: Remove once https://github.com/snyk/cli/pull/6924 is released.
+    # Upstream omits resolved URLs and integrity hashes from the lockfile.
     postFetch = ''
       ${lib.getExe npm-lockfile-fix} $out/package-lock.json
     '';
@@ -28,22 +28,30 @@ buildNpmPackage (finalAttrs: {
 
   npmDepsFetcherVersion = 2;
 
-  npmDepsHash = "sha256-zTbYT/Xki/q7I4R1mFFd7O3HKc7N/vUdb2SR1LntHnE=";
+  npmDepsHash = "sha256-T5jmIzbTB2k3vV3wKQFcB4hkDoCxLglWUzSD9wK3ics=";
 
   nodejs = nodejs_24;
 
   postPatch = ''
     substituteInPlace package.json \
       --replace-fail '"version": "1.0.0-monorepo"' '"version": "${finalAttrs.version}"'
-  '';
 
-  postInstall = ''
-    # Remove dangling symlinks created during installation (remove -delete to just see the files, or -print '%l\n' to see the target
-    find -L $out -type l -print -delete
+    # Keep Node on PATH when npm sources $stdenv/setup to patch tsc's shebang.
+    export stdenv _PATH="$PATH"
   '';
 
+  # Run @snyk/cli-interface's prepare script only after npm patches its shebangs.
+  npmInstallFlagsArray = [ "--ignore-scripts=false" ];
+  # The nested npm ci needs TypeScript even during npm prune.
+  env.npmInstallFlags = "--include=dev";
+
   npmBuildScript = "build:prod";
 
+  postInstall = ''
+    # Remove dangling links to local workspaces.
+    find "$out/lib/node_modules" -xtype l -delete
+  '';
+
   passthru.tests.version = testers.testVersion {
     package = snyk;
   };
