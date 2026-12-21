From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/18] qui: build the frontend as passthru.web
Date: Mon, 21 Dec 2026 23:17:44 +0000
Message-ID: <605759.patch.fb596456ad56@nixpkgs.nixlore.dev>
In-Reply-To: <605759@nixpkgs.nixlore.dev>
References: <605759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605759/commits/fb596456ad56d951fb89bd36bc7044b72803758c
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221231744.kRQ1lQGS7WKofyYX12P3ZuOxNuHKVqywk-yGUwqG_-8@z>

Assisted-by: OpenCode (Claude Opus 5.5)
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
