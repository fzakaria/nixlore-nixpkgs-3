From: "Lin Yinfeng" <lin.yinfeng@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] godns: 3.3.6 -> 3.4.8
Date: Fri, 01 Jan 2027 08:22:45 +0000
Message-ID: <610081.patch.4090408c1c19@nixpkgs.nixlore.dev>
In-Reply-To: <610081@nixpkgs.nixlore.dev>
References: <610081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610081/commits/4090408c1c194492b82d68ea0bbe04871b667f55
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fetch prebuilt web frontend from upstream release asset
- Enable Go unit tests

Assisted-by: Antigravity (Gemini 4 Neon)
---
 pkgs/by-name/go/godns/package.nix | 61 ++++++++++++++++++-------------
 1 file changed, 35 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/go/godns/package.nix b/pkgs/by-name/go/godns/package.nix
index 5c6773dab829..2ed7776200af 100644
--- a/pkgs/by-name/go/godns/package.nix
+++ b/pkgs/by-name/go/godns/package.nix
@@ -2,15 +2,14 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  nodejs,
-  npmHooks,
-  fetchNpmDeps,
+  fetchzip,
   nix-update-script,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "godns";
-  version = "3.3.6";
+  version = "3.4.8";
 
   __structuredAttrs = true;
 
@@ -18,33 +17,18 @@ buildGoModule (finalAttrs: {
     owner = "TimothyYe";
     repo = "godns";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YdIXMVtagF7uA9By6EHVdG2o5UwUi82XkYK26W5Fssg=";
+    hash = "sha256-XOV2fiG8mn/hIECGKzY58LekxaY5knC+vufZ3tqkjlg=";
   };
 
-  vendorHash = "sha256-wGaRJFxuhwwwP7CBZ7eY5uR95EMdpWiJuU43eWXtHNo=";
-  npmDeps = fetchNpmDeps {
-    src = "${finalAttrs.src}/web";
-    hash = "sha256-OsYBmDawDUCt/+s5kyOPawMA9BWQwJhd7TQNc55rPlc=";
-  };
-
-  npmRoot = "web";
-  nativeBuildInputs = [
-    nodejs
-    npmHooks.npmConfigHook
-  ];
+  vendorHash = "sha256-fYI7Mfqdl+v6+WTbnq/En4vMXlk7Tjvw1fpOSb9imAw=";
 
-  overrideModAttrs = oldAttrs: {
-    # Do not add `npmConfigHook` to `goModules`
-    nativeBuildInputs = lib.remove npmHooks.npmConfigHook oldAttrs.nativeBuildInputs;
-    # Do not run `preBuild` when building `goModules`
+  overrideModAttrs = _: _: {
+    # Keep goModules independent of passthru.web (required by nix-update --custom-dep web)
     preBuild = null;
   };
 
-  # Some tests require internet access, broken in sandbox
-  doCheck = false;
-
   preBuild = ''
-    npm --prefix="$npmRoot" run build
+    cp -rT ${finalAttrs.passthru.web} web/out
     go generate ./...
   '';
 
@@ -54,10 +38,35 @@ buildGoModule (finalAttrs: {
     "-X main.Version=${finalAttrs.version}"
   ];
 
-  passthru.updateScript = nix-update-script { };
+  # Skip DNS lookup test that queries 8.8.8.8 over the internet
+  checkFlags = [
+    "-skip=^TestLookupHost_ValidServer$"
+  ];
+
+  # Go unit tests listen on and connect to localhost
+  __darwinAllowLocalNetworking = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "-h";
+
+  passthru = {
+    # TODO: Build web frontend from source once nixpkgs provides a standard Bun dependency fetcher
+    web = fetchzip {
+      url = "https://github.com/TimothyYe/godns/releases/download/v${finalAttrs.version}/godns-web-v${finalAttrs.version}.zip";
+      hash = "sha256-DohXxGshih313K4F5AS+gqszAEmNC5h07uv5sj/Hsok=";
+    };
+
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--custom-dep"
+        "web"
+      ];
+    };
+  };
 
   meta = {
-    description = "Dynamic DNS client tool supports AliDNS, Cloudflare, Google Domains, DNSPod, HE.net & DuckDNS & DreamHost, etc";
+    description = "Self-hosted dynamic DNS (DDNS) client with multi-provider support and a built-in web panel";
     homepage = "https://github.com/TimothyYe/godns";
     changelog = "https://github.com/TimothyYe/godns/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
