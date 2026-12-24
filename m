From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] qui: build the frontend as passthru.web
Date: Thu, 24 Dec 2026 09:40:58 +0000
Message-ID: <606832.patch.4d4621f037d0@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/4d4621f037d0768d0818486b140fe9439795cc4b
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094058.-mMWrWT3sHVem1prOwyllj3fnJoNbuDtI3DiPhchc2U@z>

Assisted-by: OpenCode (Claude Opus 5.5)
(cherry picked from commit fb596456ad56d951fb89bd36bc7044b72803758c)
---
 pkgs/by-name/qu/qui/package.nix | 74 +++++++++++++++------------------
 1 file changed, 34 insertions(+), 40 deletions(-)

diff --git a/pkgs/by-name/qu/qui/package.nix b/pkgs/by-name/qu/qui/package.nix
index 9007a7a68824..0ac44d938abf 100644
--- a/pkgs/by-name/qu/qui/package.nix
+++ b/pkgs/by-name/qu/qui/package.nix
@@ -21,43 +21,10 @@ buildGoModule (finalAttrs: {
     hash = "sha256-32/OOLeD8y/Qc42OSbwhD/Et1t7vWJzUJ3Y77YEezpk=";
   };
 
-  qui-web = stdenvNoCC.mkDerivation (finalAttrs': {
-    pname = "${finalAttrs.pname}-web";
-    inherit (finalAttrs) src version;
-
-    nativeBuildInputs = [
-      nodejs
-      pnpmConfigHook
-      pnpm_11
-    ];
-
-    sourceRoot = "${finalAttrs.src.name}/web";
-
-    pnpmDeps = fetchPnpmDeps {
-      inherit (finalAttrs')
-        pname
-        version
-        src
-        sourceRoot
-        ;
-      pnpm = pnpm_11;
-      fetcherVersion = 4;
-      hash = "sha256-8cJSVX/9PISOxoPgWChzj8vm/NSzbBsTZEc7t//Ue7g=";
-    };
-
-    postBuild = ''
-      pnpm run build
-    '';
-
-    installPhase = ''
-      cp -r dist $out
-    '';
-  });
-
   vendorHash = "sha256-K7JiV/R0RENiT7wcMLF5QiLUdGd1RxmYkfnOy9zcXJk=";
 
   preBuild = ''
-    cp -rT ${finalAttrs.qui-web} web/dist
+    cp -rT ${finalAttrs.passthru.web} web/dist
   '';
 
   excludedPackages = [
@@ -94,13 +61,40 @@ buildGoModule (finalAttrs: {
   __darwinAllowLocalNetworking = true;
 
   passthru = {
-    updateScript = nix-update-script {
-      extraArgs = [
-        "--subpackage"
-        "qui-web"
-      ];
-    };
+    updateScript = nix-update-script { extraArgs = [ "--subpackage=web" ]; };
     tests.testService = nixosTests.qui;
+    web = stdenvNoCC.mkDerivation (finalAttrs': {
+      pname = "${finalAttrs.pname}-web";
+      inherit (finalAttrs) src version;
+
+      nativeBuildInputs = [
+        nodejs
+        pnpmConfigHook
+        pnpm_11
+      ];
+
+      sourceRoot = "${finalAttrs'.src.name}/web";
+
+      pnpmDeps = fetchPnpmDeps {
+        inherit (finalAttrs')
+          pname
+          version
+          src
+          sourceRoot
+          ;
+        pnpm = pnpm_11;
+        fetcherVersion = 4;
+        hash = "sha256-8cJSVX/9PISOxoPgWChzj8vm/NSzbBsTZEc7t//Ue7g=";
+      };
+
+      postBuild = ''
+        pnpm run build
+      '';
+
+      installPhase = ''
+        cp -r dist "$out"
+      '';
+    });
   };
 
   meta = {
