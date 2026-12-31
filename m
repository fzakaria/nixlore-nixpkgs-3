From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] zitadel: 2.71.7 -> 4.22.0
Date: Thu, 31 Dec 2026 20:53:39 +0000
Message-ID: <609953.patch.95d02dd44b18@nixpkgs.nixlore.dev>
In-Reply-To: <609953@nixpkgs.nixlore.dev>
References: <609953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609953/commits/95d02dd44b18c4af490c07fda289f3c5822e9ab3
X-GitHub-Login: fraggerfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231205339.67Y8gIT8xfM54uYTmsD4xP-GBqxwnhE01WIaWQHEm_s@z>

https://github.com/zitadel/zitadel/releases/tag/v3.0.0
https://github.com/zitadel/zitadel/releases/tag/v4.0.0
https://github.com/zitadel/zitadel/releases/tag/v4.22.0

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../console-use-local-protobuf-plugins.patch  | 21 ------
 pkgs/by-name/zi/zitadel/console.nix           | 70 ++++++++++++++----
 pkgs/by-name/zi/zitadel/package.nix           | 73 +++++++++++--------
 3 files changed, 99 insertions(+), 65 deletions(-)
 delete mode 100644 pkgs/by-name/zi/zitadel/console-use-local-protobuf-plugins.patch

diff --git a/pkgs/by-name/zi/zitadel/console-use-local-protobuf-plugins.patch b/pkgs/by-name/zi/zitadel/console-use-local-protobuf-plugins.patch
deleted file mode 100644
index 4babb92b25f9..000000000000
--- a/pkgs/by-name/zi/zitadel/console-use-local-protobuf-plugins.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --git a/console/buf.gen.yaml b/console/buf.gen.yaml
-index 1737c2ded..d6affa8bc 100644
---- a/console/buf.gen.yaml
-+++ b/console/buf.gen.yaml
-@@ -3,12 +3,12 @@ version: v1
- managed:
-   enabled: true
- plugins:
--  - plugin: buf.build/protocolbuffers/js
-+  - plugin: js
-     out: src/app/proto/generated
-     opt: import_style=commonjs,binary
--  - plugin: buf.build/grpc/web
-+  - plugin: grpc-web
-     out: src/app/proto/generated
-     opt: import_style=typescript,mode=grpcweb
--  - plugin: buf.build/grpc-ecosystem/openapiv2
-+  - plugin: openapiv2
-     out: src/app/proto/generated
-     opt: allow_delete_body
-\ No newline at end of file
diff --git a/pkgs/by-name/zi/zitadel/console.nix b/pkgs/by-name/zi/zitadel/console.nix
index 46b62a41c40e..083bb7642880 100644
--- a/pkgs/by-name/zi/zitadel/console.nix
+++ b/pkgs/by-name/zi/zitadel/console.nix
@@ -6,17 +6,21 @@
 
 {
   stdenv,
-  fetchYarnDeps,
-  yarnConfigHook,
-  yarnBuildHook,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  pnpm_10,
   nodejs,
 
   grpc-gateway,
+  protoc-gen-es,
   protoc-gen-grpc-web,
   protoc-gen-js,
 }:
 
 let
+  pnpm = pnpm_10;
+
+  # Generated code for the API v1 endpoints, used by the console directly.
   protobufGenerated = generateProtobufCode {
     pname = "zitadel-console";
     inherit version;
@@ -28,35 +32,71 @@ let
     workDir = "console";
     bufArgs = "../proto --include-imports --include-wkt";
     outputPath = "src/app/proto";
-    hash = "sha256-UzmwUUYg0my3noAQNtlUEBQ+K6GVnBSkWj4CzoaoLKw=";
+    hash = "sha256-rKUvvJU/edaAtlTGYD11YXZ+//0f6BEeyUHNbZ8aZFI=";
+  };
+
+  # Generated code for the @zitadel/proto workspace package, used by the
+  # console through @zitadel/client.
+  protobufGeneratedEs = generateProtobufCode {
+    pname = "zitadel-proto-es";
+    inherit version;
+    nativeBuildInputs = [ protoc-gen-es ];
+    workDir = "packages/zitadel-proto";
+    bufArgs = "../../proto";
+    installPhase = ''
+      mkdir $out
+      cp -r cjs es types $out
+    '';
+    hash = "sha256-wqi93eg0rG01kvKV84XeZ7og+L74NTHpLsw7bw47LwY=";
   };
 in
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "zitadel-console";
   inherit version;
 
   src = zitadelRepo;
 
-  sourceRoot = "${zitadelRepo.name}/console";
+  pnpmWorkspaces = [ "@zitadel/console..." ];
 
-  offlineCache = fetchYarnDeps {
-    yarnLock = "${zitadelRepo}/console/yarn.lock";
-    hash = "sha256-ekgLd5DTOBZWuT63QnTjx40ZYvLKZh+FXCn+h5vj9qQ=";
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      pnpmWorkspaces
+      ;
+    inherit pnpm;
+    fetcherVersion = 3;
+    hash = "sha256-HD7xb5P1Kii79SCLsGBYuJVV1zG9AEBuVML4ytvWt4k=";
   };
 
   nativeBuildInputs = [
-    yarnConfigHook
-    yarnBuildHook
     nodejs
+    pnpm
+    pnpmConfigHook
   ];
 
-  preBuild = ''
-    cp -r ${protobufGenerated} src/app/proto
+  env = {
+    CI = true;
+    NG_CLI_ANALYTICS = "false";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    cp -r ${protobufGenerated} console/src/app/proto
+    cp -r ${protobufGeneratedEs}/* packages/zitadel-proto/
+    chmod -R u+w console/src/app/proto packages/zitadel-proto
+
+    pnpm --filter @zitadel/client build
+    pnpm --filter @zitadel/console build
+
+    runHook postBuild
   '';
 
   installPhase = ''
     runHook preInstall
-    cp -r dist/console "$out"
+    cp -r console/dist/console "$out"
     runHook postInstall
   '';
-}
+})
diff --git a/pkgs/by-name/zi/zitadel/package.nix b/pkgs/by-name/zi/zitadel/package.nix
index 0caeffbb724c..493e2a1e7e22 100644
--- a/pkgs/by-name/zi/zitadel/package.nix
+++ b/pkgs/by-name/zi/zitadel/package.nix
@@ -3,27 +3,30 @@
   buildGoModule,
   callPackage,
   fetchFromGitHub,
+  fetchpatch2,
   lib,
 
   buf,
   cacert,
   grpc-gateway,
+  protoc-gen-connect-go,
   protoc-gen-go,
   protoc-gen-go-grpc,
   protoc-gen-validate,
   sass,
   statik,
+  versionCheckHook,
 }:
 
 let
-  version = "2.71.7";
+  version = "4.22.0";
   zitadelRepo = fetchFromGitHub {
     owner = "zitadel";
     repo = "zitadel";
-    rev = "v${version}";
-    hash = "sha256-0ZOiwJ/ehDBkbd7iTTyVJzLj6Etph5/oxrDrck30ZL8=";
+    tag = "v${version}";
+    hash = "sha256-NaXwu+s+X1WpIKbQAtbizyA1rMEpJ2BPJs2KGn5kvo4=";
   };
-  goModulesHash = "sha256-iZCjHSpQ7Gy41Dd4svRLbyEh1N8VE8U0uCOlN9rfJQU=";
+  goModulesHash = "sha256-I06cv6p8YkEiYEAVUS+Ad6LBL7YQNiHsbg3DwDNY5vY=";
 
   buildZitadelProtocGen =
     name:
@@ -59,7 +62,10 @@ let
       nativeBuildInputs ? [ ],
       bufArgs ? "",
       workDir ? ".",
-      outputPath,
+      outputPath ? null,
+      installPhase ? ''
+        cp -r ${outputPath} $out
+      '',
       hash,
     }:
     stdenv.mkDerivation {
@@ -67,7 +73,6 @@ let
       inherit version;
 
       src = zitadelRepo;
-      patches = [ ./console-use-local-protobuf-plugins.patch ];
 
       nativeBuildInputs = nativeBuildInputs ++ [
         buf
@@ -79,9 +84,7 @@ let
         HOME=$TMPDIR buf generate ${bufArgs}
       '';
 
-      installPhase = ''
-        cp -r ${outputPath} $out
-      '';
+      inherit installPhase;
 
       outputHashMode = "recursive";
       outputHashAlgo = "sha256";
@@ -94,13 +97,14 @@ let
     nativeBuildInputs = [
       grpc-gateway
       protoc-gen-authoption
+      protoc-gen-connect-go
       protoc-gen-go
       protoc-gen-go-grpc
       protoc-gen-validate
       protoc-gen-zitadel
     ];
     outputPath = ".artifacts";
-    hash = "sha256-rc5A2bQ2iWkybprQ7IWsQ/LLAQxPqhlxzVvPn8Ec56E=";
+    hash = "sha256-zmPiMOg+WXzIC1gmaeFZjOSk+hLgNiLrNPF5GxNCZGw=";
   };
 in
 buildGoModule rec {
@@ -109,6 +113,17 @@ buildGoModule rec {
 
   src = zitadelRepo;
 
+  patches = [
+    # Fix setup of databases created by 2.71.x, which fails at step 64 with
+    # "type eventstore.command2[] does not exist".
+    # https://github.com/zitadel/zitadel/issues/13039
+    (fetchpatch2 {
+      name = "zitadel-setup-create-command2-type.patch";
+      url = "https://github.com/zitadel/zitadel/commit/c4ac8a10324a6f4fcbaaf44b5aa4c97ceb2411df.patch?full_index=1";
+      hash = "sha256-/ptaQgaCIVElv1xpEjd+HEr761FtnV9mheNW+mnqyZU=";
+    })
+  ];
+
   nativeBuildInputs = [
     sass
     statik
@@ -116,10 +131,16 @@ buildGoModule rec {
 
   proxyVendor = true;
   vendorHash = goModulesHash;
+  subPackages = [ "." ];
   ldflags = [ "-X 'github.com/zitadel/zitadel/cmd/build.version=${version}'" ];
 
   # Adapted from Makefile in repo, with dependency fetching and protobuf codegen
   # bits removed
+  postPatch = ''
+    substituteInPlace internal/api/ui/login/static/resources/generate.go \
+      --replace-fail "go:generate pnpm sass" "go:generate sass"
+  '';
+
   preBuild = ''
     mkdir -p pkg/grpc
     cp -r ${protobufGenerated}/grpc/github.com/zitadel/zitadel/pkg/grpc/* pkg/grpc
@@ -131,8 +152,8 @@ buildGoModule rec {
     go generate internal/notification/statik/generate.go
     go generate internal/statik/generate.go
 
-    mkdir -p docs/apis/assets
-    go run internal/api/assets/generator/asset_generator.go -directory=internal/api/assets/generator/ -assets=docs/apis/assets/assets.md
+    mkdir -p apps/docs/content/apis/assets
+    go run internal/api/assets/generator/asset_generator.go -directory=internal/api/assets/generator/ -assets=apps/docs/content/apis/assets/assets.mdx
 
     cp -r ${passthru.console}/* internal/api/ui/console/static
   '';
@@ -144,6 +165,9 @@ buildGoModule rec {
     install -Dm755 $GOPATH/bin/zitadel $out/bin/
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   passthru = {
     console = callPackage (import ./console.nix {
       inherit generateProtobufCode version zitadelRepo;
@@ -155,24 +179,15 @@ buildGoModule rec {
     homepage = "https://zitadel.com/";
     downloadPage = "https://github.com/zitadel/zitadel/releases";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    license = lib.licenses.asl20;
+    license = [
+      lib.licenses.agpl3Only
+      # apps/docs, proto
+      lib.licenses.asl20
+      # packages/zitadel-client, packages/zitadel-proto (bundled into the console)
+      lib.licenses.mit
+    ];
     sourceProvenance = [ lib.sourceTypes.fromSource ];
     maintainers = [ lib.maintainers.nrabulinski ];
-    knownVulnerabilities = [
-      "CVE-2026-27840: truncated opaque tokens are still valid"
-      "CVE-2026-27945: potential SSRF via Actions"
-      "CVE-2026-27946: users can self-verify email/phone via UpdateHumanUser API"
-      "CVE-2026-33132: missing enforcement of organization scopes"
-      "CVE-2026-54693: users can self-verify email/phone via API"
-      "CVE-2026-55669: missing token audience (aud) validation in JWT IdP provider"
-      "CVE-2026-55670: cross-tenant user leakage via recycled identifiers"
-      "CVE-2026-55672: missing client_id binding in OIDC code exchange and refresh token flows"
-      "CVE-2026-56664: missing token lifecycle (exp and iat) validation in JWT IdP provider"
-      "CVE-2026-56666: email auto-linking does not check IdP-side email verification"
-      "CVE-2026-56668: unauthorized token privilege escalation in OAuth2 token exchange"
-      "CVE-2026-76081: improper role revocation on granted projects during multiple role deletions"
-      "CVE-2026-105214: SSRF via organization domain HTTP verification"
-      "CVE-2026-105215: account pre-hijacking via forged external IdP callback"
-    ];
+    mainProgram = "zitadel";
   };
 }
