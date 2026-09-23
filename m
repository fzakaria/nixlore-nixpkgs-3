From: "Romain Delhommais" <romain@delhommais.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opengym: init at 1.4.7
Date: Wed, 23 Sep 2026 17:58:48 +0000
Message-ID: <566279.patch.a4f4432c12aa@nixpkgs.nixlore.dev>
In-Reply-To: <566279@nixpkgs.nixlore.dev>
References: <566279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566279/commits/a4f4432c12aabc853c32cb1e805db604a12c07bc
X-GitHub-Login: luuumine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opengym/frontend.nix | 33 +++++++++++++++
 pkgs/by-name/op/opengym/media.nix    | 30 +++++++++++++
 pkgs/by-name/op/opengym/package.nix  | 63 ++++++++++++++++++++++++++++
 pkgs/by-name/op/opengym/update.sh    | 10 +++++
 4 files changed, 136 insertions(+)
 create mode 100644 pkgs/by-name/op/opengym/frontend.nix
 create mode 100644 pkgs/by-name/op/opengym/media.nix
 create mode 100644 pkgs/by-name/op/opengym/package.nix
 create mode 100755 pkgs/by-name/op/opengym/update.sh

diff --git a/pkgs/by-name/op/opengym/frontend.nix b/pkgs/by-name/op/opengym/frontend.nix
new file mode 100644
index 000000000000..428c6a2273c2
--- /dev/null
+++ b/pkgs/by-name/op/opengym/frontend.nix
@@ -0,0 +1,33 @@
+{
+  buildNpmPackage,
+  src,
+  version,
+  pkg-config,
+  python3,
+  vips,
+}:
+
+buildNpmPackage {
+  pname = "opengym-frontend";
+  inherit version src;
+
+  sourceRoot = "${src.name}/frontend";
+  npmDepsHash = "sha256-wcNuMPEOTnYj4ALVWl9YT+8UXnha8p8lHDTAKIuiiDQ=";
+
+  makeCacheWritable = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    python3
+  ];
+  buildInputs = [ vips ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -R dist/* $out/
+
+    runHook postInstall
+  '';
+}
diff --git a/pkgs/by-name/op/opengym/media.nix b/pkgs/by-name/op/opengym/media.nix
new file mode 100644
index 000000000000..f8abf65a2735
--- /dev/null
+++ b/pkgs/by-name/op/opengym/media.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  stdenvNoCC,
+  src,
+  version,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "opengym-media";
+  inherit version src;
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -R catalogue/media/* $out/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Exercise stills and animations for openGym (Gym Visual)";
+    homepage = "https://github.com/DuarteSantos8/openGym";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ luuumine ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/by-name/op/opengym/package.nix b/pkgs/by-name/op/opengym/package.nix
new file mode 100644
index 000000000000..6367b123824c
--- /dev/null
+++ b/pkgs/by-name/op/opengym/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildNpmPackage,
+  makeWrapper,
+  nodejs-slim,
+  callPackage,
+}:
+buildNpmPackage (finalAttrs: {
+  pname = "opengym";
+  version = "1.4.7";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "DuarteSantos8";
+    repo = "openGym";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-sIBX5EvNvOF2hLbLYQrIOESWTvAAyPcBbj8LQ9xMQP0=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/api";
+  npmDepsHash = "sha256-cm+QqoRCPn5zbRZ03ROj1vMASSW4+paC6bEsnbfYWIE=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  dontNpmBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    npm prune --omit=dev
+
+    mkdir -p $out/lib/opengym $out/bin
+    cp -r . $out/lib/opengym/
+
+    makeWrapper ${lib.getExe nodejs-slim} $out/bin/opengym \
+      --add-flags "$out/lib/opengym/server.js" \
+      --set NODE_ENV production
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    frontend = callPackage ./frontend.nix {
+      inherit (finalAttrs) src version;
+    };
+    media = callPackage ./media.nix {
+      inherit (finalAttrs) src version;
+    };
+    updateScript = ./update.sh;
+  };
+
+  meta = {
+    description = "Self-hosted workout tracker";
+    homepage = "https://github.com/DuarteSantos8/openGym";
+    changelog = "https://github.com/DuarteSantos8/openGym/releases/tag/v${finalAttrs.version}";
+    mainProgram = "opengym";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ luuumine ];
+    platforms = nodejs-slim.meta.platforms;
+  };
+})
diff --git a/pkgs/by-name/op/opengym/update.sh b/pkgs/by-name/op/opengym/update.sh
new file mode 100755
index 000000000000..d0cce6ad5ce3
--- /dev/null
+++ b/pkgs/by-name/op/opengym/update.sh
@@ -0,0 +1,10 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash
+#!nix-shell -p nix-update
+
+# update the main package
+nix-update opengym
+
+# update the frontend hash
+nix-update --version=skip opengym.frontend
+
