From: "repparw" <ubritos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] task-master-ai: fix startup and lockfile updates
Date: Sun, 26 Apr 2026 16:56:14 +0000
Message-ID: <513740.patch.b59e4dab58e8@nixpkgs.nixlore.dev>
In-Reply-To: <513740@nixpkgs.nixlore.dev>
References: <513740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513740/commits/b59e4dab58e8bb3aec78b5124b8ad1ac477b0e95
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6.3 Astra)
---
 pkgs/by-name/ta/task-master-ai/package.nix | 33 ++++++++++++++++++----
 1 file changed, 28 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ta/task-master-ai/package.nix b/pkgs/by-name/ta/task-master-ai/package.nix
index 697eace3932f..1e0063d9c68d 100644
--- a/pkgs/by-name/ta/task-master-ai/package.nix
+++ b/pkgs/by-name/ta/task-master-ai/package.nix
@@ -17,10 +17,20 @@ buildNpmPackage (finalAttrs: {
     hash = "sha256-W3kih+wuYdNCi/i/aA/m3w/s/ndVQ0LAGsD+660lxaU=";
   };
 
+  # nix-update generates the lockfile at postUnpack, before postPatch.
+  unpackPhase = ''
+    runHook preUnpack
+    unpackFile "$src"
+    sourceRoot=package
+    jq --tab 'del(.workspaces, .devDependencies, .scripts)' package/package.json > package.json
+    mv package.json package/package.json
+    cp ${./package-lock.json} package/package-lock.json
+    runHook postUnpack
+  '';
+
+  # fetchNpmDeps runs its own unpack phase.
   postPatch = ''
-    ${lib.getExe jq} 'del(.workspaces, .devDependencies, .scripts)' package.json > package.json.tmp
-    mv package.json.tmp package.json
-    cp ${./package-lock.json} package-lock.json
+    cp -f ${./package-lock.json} package-lock.json
   '';
 
   npmDepsHash = "sha256-yvFzWnjteHwWRQGGNBVkzcJ8NgMgNdbhw/YdpNvBEJQ=";
@@ -29,6 +39,12 @@ buildNpmPackage (finalAttrs: {
 
   dontNpmBuild = true;
 
+  # https://github.com/eyaltoledano/claude-task-master/issues/1725
+  postInstall = ''
+    substituteInPlace "$out"/lib/node_modules/task-master-ai/dist/commands-*.js \
+      --replace-fail 'let e=await import(`react`),t=await bt();' 'let t=await bt(),e=t&&await import(`react`);'
+  '';
+
   npmFlags = [ "--ignore-scripts" ];
 
   makeWrapperArgs = [
@@ -38,19 +54,26 @@ buildNpmPackage (finalAttrs: {
     (lib.makeBinPath [ nodejs ])
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--generate-lockfile" ];
+  };
 
   env = {
     PUPPETEER_SKIP_DOWNLOAD = 1;
   };
 
   nativeInstallCheckInputs = [ versionCheckHook ];
+  installCheckPhase = ''
+    runHook preInstallCheck
+    HOME="$TMPDIR" "$out/bin/task-master" tui > /dev/null
+    runHook postInstallCheck
+  '';
   doInstallCheck = true;
   versionCheckProgram = "${placeholder "out"}/bin/task-master";
 
   meta = {
     description = "Node.js agentic AI workflow orchestrator";
-    homepage = "https://task-master.dev";
+    homepage = "https://github.com/eyaltoledano/claude-task-master";
     changelog = "https://github.com/eyaltoledano/claude-task-master/blob/task-master-ai@${finalAttrs.version}/CHANGELOG.md";
     license = with lib.licenses; [
       mit
