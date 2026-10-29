From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] authentik: 2026.5.6 -> 2026.8.7
Date: Thu, 29 Oct 2026 18:09:20 +0000
Message-ID: <580618.patch.1b21fc1c5f82@nixpkgs.nixlore.dev>
In-Reply-To: <580618@nixpkgs.nixlore.dev>
References: <580618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580618/commits/1b21fc1c5f82419716cabb219d446e79b97f9889
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Jan van Brügge <supermanitu@gmail.com>
---
 pkgs/by-name/au/authentik/ldap.nix     |   4 +-
 pkgs/by-name/au/authentik/outposts.nix |   3 +-
 pkgs/by-name/au/authentik/package.nix  | 241 +++++++++++++------------
 pkgs/by-name/au/authentik/proxy.nix    |  34 +++-
 pkgs/by-name/au/authentik/radius.nix   |   4 +-
 5 files changed, 156 insertions(+), 130 deletions(-)

diff --git a/pkgs/by-name/au/authentik/ldap.nix b/pkgs/by-name/au/authentik/ldap.nix
index bf6b88202e11..daf995aad535 100644
--- a/pkgs/by-name/au/authentik/ldap.nix
+++ b/pkgs/by-name/au/authentik/ldap.nix
@@ -1,11 +1,11 @@
 {
-  buildGoModule,
+  buildGo127Module,
   authentik,
   apiGoVendorHook,
   vendorHash,
 }:
 
-buildGoModule {
+buildGo127Module {
   pname = "authentik-ldap-outpost";
   inherit (authentik) version src;
   inherit vendorHash;
diff --git a/pkgs/by-name/au/authentik/outposts.nix b/pkgs/by-name/au/authentik/outposts.nix
index 0548c36e888d..7eea7f9c9f77 100644
--- a/pkgs/by-name/au/authentik/outposts.nix
+++ b/pkgs/by-name/au/authentik/outposts.nix
@@ -3,9 +3,10 @@
   authentik,
   apiGoVendorHook ? authentik.apiGoVendorHook,
   vendorHash ? authentik.proxy.vendorHash,
+  cargoHash ? authentik.worker.cargoHash,
 }:
 {
   ldap = callPackage ./ldap.nix { inherit apiGoVendorHook vendorHash; };
-  proxy = callPackage ./proxy.nix { inherit apiGoVendorHook vendorHash; };
+  proxy = callPackage ./proxy.nix { inherit cargoHash; };
   radius = callPackage ./radius.nix { inherit apiGoVendorHook vendorHash; };
 }
diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
index 76499e757bb0..3d875222d7b5 100644
--- a/pkgs/by-name/au/authentik/package.nix
+++ b/pkgs/by-name/au/authentik/package.nix
@@ -2,43 +2,49 @@
   lib,
   stdenvNoCC,
   callPackages,
-  cacert,
   clangStdenv,
   cmake,
   fetchFromGitHub,
-  buildGoModule,
-  buildNpmPackage,
+  fetchPnpmDeps,
+  aws-lc,
+  buildGo127Module,
   bash,
   chromedriver,
-  nodejs_24,
+  nodejs_26,
   python314,
   makeWrapper,
   openapi-generator-cli,
   perl,
+  pnpm_12,
+  pnpmBuildHook,
+  pnpmConfigHook,
+  pkg-config,
   rustPlatform,
   go,
   typescript_7,
+  zstd,
   makeSetupHook,
   writeShellScript,
 }:
 
 let
-  nodejs = nodejs_24;
+  nodejs = nodejs_26;
+  pnpm = pnpm_12;
 
-  version = "2026.5.6";
-
-  cargoPackageFlags = [
-    "--package"
-    "authentik"
-  ];
+  version = "2026.8.7";
 
   src = fetchFromGitHub {
     owner = "goauthentik";
     repo = "authentik";
     tag = "version/${version}";
-    hash = "sha256-/HdXzjjvuSW7zjbCNJKm3Fj8gvIwfrDf8mOYev0yuIg=";
+    hash = "sha256-O76dXzlBCc5L7Ewry7Kl2FRhYZ/GBw7O5JCKgLRVI6M=";
   };
 
+  cargoHash = "sha256-I54bGW6e6Mv/8AQAbRyCcL7AZgdgfvaFZkqypMPMzPA=";
+  websiteHash = "sha256-jABdo9uLHj01CGxOSmt1kqsL6EZ1fABwXGuhDXBaHbM=";
+  webuiHash = "sha256-b7zWY1iDqjfnlAWtPBefkhJzaZNl4H7eNHReXTauINc=";
+  proxyVendorHash = "sha256-iFcZo1ZeIAKu58/5YTNyN3H47jGdmD+pLcJCqEe50Zo=";
+
   meta = {
     description = "Authentication glue you need";
     changelog = "https://github.com/goauthentik/authentik/releases/tag/version%2F${version}";
@@ -122,101 +128,69 @@ let
     '';
   };
 
-  website-deps = buildNpmPackage {
+  website-deps = fetchPnpmDeps {
     pname = "authentik-website-deps";
-    inherit src version meta;
+    inherit
+      src
+      version
+      meta
+      pnpm
+      ;
 
     sourceRoot = "${src.name}/website";
+    pnpmRoot = "website";
+    fetcherVersion = 5;
 
-    inherit nodejs;
-    npmDepsHash = "sha256-5zAsS+Jw/hcBOws+MvFGZMMSn+NNKcpUmmkd9NO9fTY=";
-    npmDepsFetcherVersion = 2;
-    makeCacheWritable = true;
-    npmInstallFlags = [ "--legacy-peer-deps" ];
-    npmRebuildFlags = [ "--ignore-scripts" ];
-    dontNpmBuild = true;
-
-    # dependencies of workspace projects are installed into separate node_modules folders with
-    # symlinks between them, so we have to copy all of them
-    installPhase = ''
-      mkdir $out
-      echo "Copying node_modules folders:"
-      find -type d -name node_modules -prune -print -exec mkdir -p $out/{} \; -exec cp -rT {} $out/{} \;
-    '';
-
-    dontCheckForBrokenSymlinks = true;
-    dontPatchShebangs = true;
+    hash = websiteHash;
   };
 
   website = stdenvNoCC.mkDerivation {
     pname = "authentik-website";
     inherit src version meta;
 
-    nativeBuildInputs = [ nodejs ];
-
-    sourceRoot = "${src.name}/website";
-
-    buildPhase = ''
-      runHook preBuild
-
-      buildRoot=$PWD
-      pushd ${website-deps}
-      find -type d -name node_modules -prune -print -exec cp -rT {} $buildRoot/{} \;
-      popd
+    nativeBuildInputs = [
+      nodejs
+      pnpm
+      pnpmConfigHook
+      pnpmBuildHook
+    ];
 
-      chmod -R +w node_modules
+    pnpmBuildScript = "build:api";
+    pnpmRoot = "website";
+    pnpmDeps = website-deps;
 
-      pushd node_modules/.bin
-      patchShebangs $(readlink docusaurus) $(readlink run-s)
-      popd
-      npm run build:api
+    preBuild = ''
+      patchShebangs --build website/node_modules/.bin/docusaurus
 
-      runHook postBuild
+      mkdir -p packages/docusaurus-config/node_modules/@goauthentik
+      ln -s ../../../website/node_modules/deepmerge-ts packages/docusaurus-config/node_modules/deepmerge-ts
+      ln -s ../../../website/node_modules/prism-react-renderer packages/docusaurus-config/node_modules/prism-react-renderer
+      ln -s ../../../fonts packages/docusaurus-config/node_modules/@goauthentik/fonts
     '';
 
     installPhase = ''
+      runHook preInstall
+
       mkdir $out
-      cp -r api/build $out/help
+      cp -r website/api/build $out/help
+
+      runHook postInstall
     '';
   };
 
-  # prefetch-npm-deps does not save all dependencies even though the lockfile is fine
-  webui-deps = stdenvNoCC.mkDerivation {
+  webui-deps = fetchPnpmDeps {
     pname = "authentik-webui-deps";
-    inherit src version meta;
+    inherit
+      src
+      version
+      meta
+      pnpm
+      ;
 
     sourceRoot = "${src.name}/web";
+    fetcherVersion = 5;
 
-    outputHash =
-      {
-        "aarch64-linux" = "sha256-ZdfDKrrcVpNImY8cYa9CPEwI7tuaoPn3kM6MXGGio2U=";
-        "x86_64-linux" = "sha256-p6xjAinU2Isl/uYgoJuacqHN7jBnbWam40J6AQudbtQ=";
-      }
-      .${stdenvNoCC.hostPlatform.system} or (throw "authentik-webui-deps: unsupported host platform");
-    outputHashMode = "recursive";
-
-    nativeBuildInputs = [
-      nodejs
-      cacert
-    ];
-
-    buildPhase = ''
-      chmod -R +w . ../packages/client-ts
-      npm ci --cache ./cache --ignore-scripts
-
-      rm -r ./cache node_modules/.package-lock.json
-    '';
-
-    # dependencies of workspace projects are installed into separate node_modules folders with
-    # symlinks between them, so we have to copy all of them
-    installPhase = ''
-      mkdir $out
-      echo "Copying node_modules folders:"
-      find -type d -name node_modules -prune -print -exec mkdir -p $out/{} \; -exec cp -rT {} $out/{} \;
-    '';
-
-    dontCheckForBrokenSymlinks = true;
-    dontPatchShebangs = true;
+    hash = webuiHash;
   };
 
   webui = stdenvNoCC.mkDerivation {
@@ -227,39 +201,24 @@ let
 
     nativeBuildInputs = [
       nodejs
+      pnpm
+      pnpmConfigHook
+      pnpmBuildHook
     ];
 
+    pnpmDeps = webui-deps;
+
     postPatch = ''
       substituteInPlace packages/core/version/node.js \
         --replace-fail 'import PackageJSON from "../../../../package.json" with { type: "json" };' "" \
         --replace-fail '(PackageJSON.version);' '"${version}";'
     '';
 
-    buildPhase = ''
-      runHook preBuild
-
-      buildRoot=$PWD
-      pushd ${webui-deps}
-      find -type d -name node_modules -prune -print -exec cp -rT {} $buildRoot/{} \;
-      popd
-
-      chmod -R +w node_modules/@goauthentik
-      rm -R node_modules/@goauthentik/api
+    preBuild = ''
+      rm node_modules/@goauthentik/api
       ln -sn ${client-ts} node_modules/@goauthentik/api
-
-      pushd node_modules/.bin
-      patchShebangs $(readlink rollup)
-      patchShebangs $(readlink wireit)
-      patchShebangs $(readlink lit-localize)
-      popd
-
-      npm run build
-
-      runHook postBuild
     '';
 
-    CHROMEDRIVER_FILEPATH = lib.getExe chromedriver;
-
     installPhase = ''
       runHook preInstall
       mkdir $out
@@ -268,8 +227,10 @@ let
       runHook postInstall
     '';
 
-    NODE_ENV = "production";
-    NODE_OPTIONS = "--openssl-legacy-provider";
+    env = {
+      NODE_ENV = "production";
+      CHROMEDRIVER_FILEPATH = lib.getExe chromedriver;
+    };
 
     npmInstallFlags = [
       "--include=dev"
@@ -340,6 +301,7 @@ let
         nativeBuildInputs = with final; [ pyprojectVersionPatchHook ];
 
         pythonRelaxDeps = [
+          "cron-converter"
           "structlog"
         ];
 
@@ -440,6 +402,7 @@ let
             ldap3
             lxml
             msgraph-sdk
+            msgspec
             opencontainers
             packaging
             paramiko
@@ -448,6 +411,7 @@ let
             pydantic-scim
             pyjwt
             pyrad
+            pyroscope-io
             python-kadmin-rs
             pyyaml
             requests-oauthlib
@@ -488,30 +452,70 @@ let
 
   inherit (python.pkgs) authentik-django;
 
-  worker = (rustPlatform.buildRustPackage.override { stdenv = clangStdenv; }) {
+  # Upstream builds the bundled AWS-LC FIPS 4 module, which has no release Nixpkgs can package yet.
+  # authentik needs it only when `compliance.fips.enabled` is set; drop this once FIPS 4 is packaged.
+  # Cargo drops the now-unused aws-lc-fips-sys from Cargo.lock itself: the build runs without --locked.
+  disableFips = ''
+    sed -i -E 's/"fips",? ?//' Cargo.toml
+    if grep -q '"fips"' Cargo.toml; then
+      echo "Cargo.toml still enables fips" >&2
+      exit 1
+    fi
+  '';
+
+  worker = (rustPlatform.buildRustPackage.override { stdenv = clangStdenv; }) (finalAttrs: {
     pname = "authentik-worker";
-    inherit version src meta;
+    inherit
+      version
+      src
+      meta
+      cargoHash
+      ;
+
+    postPatch = disableFips + ''
+      substituteInPlace src/server/mod.rs \
+        --replace-fail './lifecycle' "${authentik-django}/lifecycle"
+      substituteInPlace src/server/static.rs \
+        --replace-fail '"./web' "\"${authentik-django}/web"
+    '';
 
-    cargoHash = "sha256-bpS1cXIG8srVE4tTS1rXL6R+ZBE65BZTlMghSPiAJy4=";
+    preBuild = ''
+      ln -s ${webui}/dist web/dist
+    '';
 
     nativeBuildInputs = [
       cmake
       go
       perl
+      pkg-config
     ];
 
-    buildInputs = [ python ];
+    buildInputs = [
+      aws-lc
+      python
+      zstd
+    ];
 
     env = {
       PYO3_PYTHON = lib.getExe python;
       RUSTFLAGS = "--cfg tokio_unstable";
+      GOTOOLCHAIN = "local";
+      AWS_LC_FIPS_SYS_HOST_CC = "${clangStdenv.cc}/bin/${clangStdenv.cc.targetPrefix}cc";
     };
 
-    cargoBuildFlags = cargoPackageFlags;
+    cargoBuildFlags = [
+      "--package"
+      "authentik"
+    ];
+
+    passthru = {
+      inherit (finalAttrs) env;
+      inherit disableFips;
+    };
 
     # Upstream currently has no Rust tests in this package.
     doCheck = false;
-  };
+  });
 
   # Provide a setup-hook to configure the Go source tree with up-to-date API bindings.
   # This is done to avoid the `vendorHash` depending on anything in the `client-go` build (e.g.
@@ -539,7 +543,7 @@ let
         ''
       );
 
-  proxy = buildGoModule {
+  proxy = buildGo127Module {
     pname = "authentik-proxy";
     inherit version src meta;
 
@@ -559,7 +563,7 @@ let
     # calculate the vendorHash without other dependencies, so it is only based on the `go.sum` file
     overrideModAttrs.postPatch = "";
 
-    vendorHash = "sha256-EVDOZ4USaJoIBDB8mM4ZSBfsSc1d/NOm1Qv/hUJ+8f4=";
+    vendorHash = proxyVendorHash;
 
     postInstall = ''
       mv $out/bin/server $out/bin/authentik-server
@@ -601,7 +605,12 @@ stdenvNoCC.mkDerivation {
   '';
 
   passthru = {
-    inherit proxy worker apiGoVendorHook;
+    inherit
+      proxy
+      worker
+      apiGoVendorHook
+      cargoHash
+      ;
     outposts = callPackages ./outposts.nix {
       inherit (proxy) vendorHash;
       inherit apiGoVendorHook;
diff --git a/pkgs/by-name/au/authentik/proxy.nix b/pkgs/by-name/au/authentik/proxy.nix
index f1db56006460..7f8ca192ea9d 100644
--- a/pkgs/by-name/au/authentik/proxy.nix
+++ b/pkgs/by-name/au/authentik/proxy.nix
@@ -1,24 +1,40 @@
 {
-  buildGoModule,
+  rustPlatform,
   authentik,
-  apiGoVendorHook,
-  vendorHash,
+  pkg-config,
+  aws-lc,
+  cacert,
+  zstd,
+  cargoHash,
 }:
 
-buildGoModule {
+rustPlatform.buildRustPackage {
   pname = "authentik-proxy-outpost";
   inherit (authentik) version src;
-  inherit vendorHash;
+  inherit (authentik.worker) env nativeBuildInputs;
 
-  nativeBuildInputs = [ apiGoVendorHook ];
+  postPatch = authentik.worker.disableFips;
+  inherit cargoHash;
 
-  env.CGO_ENABLED = 0;
+  buildInputs = [
+    aws-lc
+    zstd
+  ];
 
-  subPackages = [ "cmd/proxy" ];
+  nativeCheckInputs = [
+    cacert
+  ];
+
+  buildNoDefaultFeatures = true;
+  buildFeatures = [ "proxy" ];
+  cargoBuildFlags = [
+    "--package"
+    "authentik"
+  ];
 
   meta = authentik.meta // {
     description = "Authentik proxy outpost which is used for HTTP reverse proxy authentication";
     homepage = "https://goauthentik.io/docs/providers/proxy/";
-    mainProgram = "proxy";
+    mainProgram = "authentik";
   };
 }
diff --git a/pkgs/by-name/au/authentik/radius.nix b/pkgs/by-name/au/authentik/radius.nix
index ba348a72515f..54bc30ffea54 100644
--- a/pkgs/by-name/au/authentik/radius.nix
+++ b/pkgs/by-name/au/authentik/radius.nix
@@ -1,11 +1,11 @@
 {
-  buildGoModule,
+  buildGo127Module,
   authentik,
   apiGoVendorHook,
   vendorHash,
 }:
 
-buildGoModule {
+buildGo127Module {
   pname = "authentik-radius-outpost";
   inherit (authentik) version src;
   inherit vendorHash;
