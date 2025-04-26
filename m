From: "Patrick" <patrick@failmail.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] feat(firefly-pico): init at 1.13.0
Date: Sat, 26 Apr 2025 13:45:59 +0000
Message-ID: <402036.patch.23cfee052079@nixpkgs.nixlore.dev>
In-Reply-To: <402036@nixpkgs.nixlore.dev>
References: <402036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402036/commits/23cfee052079715d4b9764d34de1ff87d1760725
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (GPT-6.2 Sol, gpt-6.2-sol)
---
 pkgs/by-name/fi/firefly-pico/frontend.nix | 52 ++++++++++++++++
 pkgs/by-name/fi/firefly-pico/package.nix  | 74 +++++++++++++++++++++++
 2 files changed, 126 insertions(+)
 create mode 100644 pkgs/by-name/fi/firefly-pico/frontend.nix
 create mode 100644 pkgs/by-name/fi/firefly-pico/package.nix

diff --git a/pkgs/by-name/fi/firefly-pico/frontend.nix b/pkgs/by-name/fi/firefly-pico/frontend.nix
new file mode 100644
index 000000000000..65302e67b04b
--- /dev/null
+++ b/pkgs/by-name/fi/firefly-pico/frontend.nix
@@ -0,0 +1,52 @@
+{
+  src,
+  version,
+  stdenvNoCC,
+  nodejs,
+  fetchNpmDeps,
+  buildPackages,
+  php84,
+  nixosTests,
+  nix-update-script,
+  meta,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "firefly-pico-frontend";
+  inherit version src;
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  sourceRoot = "source/front";
+
+  nativeBuildInputs = [
+    nodejs
+    nodejs.python
+    buildPackages.npmHooks.npmConfigHook
+  ];
+
+  npmDeps = fetchNpmDeps {
+    inherit (finalAttrs) src;
+    sourceRoot = "source/front";
+    name = "${finalAttrs.pname}-npm-deps";
+    hash = "sha256-CtniuLg9vOV+f+NQPzdKjYXWhPkaWubm+lGpjkvO0gM=";
+  };
+
+  passthru = {
+    phpPackage = php84;
+    tests = nixosTests.firefly-pico;
+    updateScript = nix-update-script { };
+  };
+  env.NUXT_TELEMETRY_DISABLED = 1;
+  buildPhase = ''
+    runHook preBuild
+    npm run generate
+    runHook postBuild
+  '';
+  postInstall = ''
+    mkdir -p $out/share/firefly-pico
+    cp -r .output/public $out/share/firefly-pico/
+  '';
+
+  inherit meta;
+})
diff --git a/pkgs/by-name/fi/firefly-pico/package.nix b/pkgs/by-name/fi/firefly-pico/package.nix
new file mode 100644
index 000000000000..a994c7cdbffd
--- /dev/null
+++ b/pkgs/by-name/fi/firefly-pico/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenvNoCC,
+  nodejs,
+  callPackage,
+  php84,
+  nix-update-script,
+  dataDir ? "/var/lib/firefly-pico",
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "firefly-pico";
+  version = "1.13.0";
+
+  src = fetchFromGitHub {
+    owner = "cioraneanu";
+    repo = "firefly-pico";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-w0AvdhL3F9GQ8uGp+McjnxUZrvO8jn1pFvh5mX3XYKE=";
+  };
+  sourceRoot = "source/back";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  buildInputs = [ php84 ];
+
+  nativeBuildInputs = [
+    nodejs
+    nodejs.python
+    php84.packages.composer
+    php84.composerHooks2.composerInstallHook
+  ];
+
+  composerVendor = php84.mkComposerVendor {
+    inherit (finalAttrs) pname src version;
+    sourceRoot = "source/back";
+    composerNoDev = true;
+    composerNoPlugins = true;
+    composerNoScripts = true;
+    composerStrictValidation = true;
+    strictDeps = true;
+    vendorHash = "sha256-W6mRJGTAUoBwBbqUGFR6iivmK6keAPKuzxzlAgh1oPY=";
+  };
+
+  passthru = {
+    phpPackage = php84;
+    updateScript = nix-update-script { };
+    frontend = callPackage ./frontend.nix {
+      inherit (finalAttrs)
+        src
+        version
+        meta
+        ;
+    };
+  };
+  postInstall = ''
+    chmod +x $out/share/php/firefly-pico/artisan
+    rm -R $out/share/php/firefly-pico/{storage,bootstrap/cache}
+    ln -s ${dataDir}/storage $out/share/php/firefly-pico/storage
+    ln -s ${dataDir}/cache $out/share/php/firefly-pico/bootstrap/cache
+  '';
+
+  meta = {
+    changelog = "https://github.com/cioraneanu/firefly-pico/releases/tag/${finalAttrs.version}";
+    description = "Delightful Firefly III companion web app for effortless transaction tracking";
+    homepage = "https://github.com/cioraneanu/firefly-pico";
+    license = lib.licenses.agpl3Only;
+    maintainers = [
+      lib.maintainers.patrickdag
+    ];
+    hydraPlatforms = lib.platforms.all;
+  };
+})
