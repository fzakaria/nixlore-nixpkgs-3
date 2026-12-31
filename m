From: "Julien Moutinho" <julm@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] wax-client: init at 0-unstable-2025-10-07
Date: Thu, 31 Dec 2026 06:02:01 +0000
Message-ID: <609713.patch.dc2c34a65132@nixpkgs.nixlore.dev>
In-Reply-To: <609713@nixpkgs.nixlore.dev>
References: <609713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609713/commits/dc2c34a651324cec683dc9f99de2539ce28e305f
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The static editor bundle of Wax. It ships no program: _build is served by a
web server, and the bundled env.sh generates _build/env.js from SERVER_URL,
WEBSOCKET_SERVER_URL and YJS_WEBSOCKET_SERVER_URL at start, which is how the
bundle learns where the API and the collaboration socket are.

Assisted-by: Hermes Agent (deepseek-v4.1-flash)
---
 pkgs/by-name/wa/wax-client/package.nix | 77 ++++++++++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/wa/wax-client/package.nix

diff --git a/pkgs/by-name/wa/wax-client/package.nix b/pkgs/by-name/wa/wax-client/package.nix
new file mode 100644
index 000000000000..29196ccaa0fe
--- /dev/null
+++ b/pkgs/by-name/wa/wax-client/package.nix
@@ -0,0 +1,77 @@
+{
+  fetchFromGitHub,
+  fetchYarnDeps,
+  lib,
+  makeWrapper,
+  nix-update-script,
+  nodejs,
+  stdenv,
+  yarnBuildHook,
+  yarnConfigHook,
+  yarnInstallHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wax-client";
+  version = "0-unstable-2025-10-07";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Wax-Platform";
+    repo = "Wax";
+    rev = "e87966c0b3c629e3ae03ba3423f8cb8c4ce8a6d7";
+    hash = "sha256-2gOv6S9TfzAZH5OloNtRo1jJFvfrrP8/i2zNX6hEq2U=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/packages/client";
+
+  yarnOfflineCache = fetchYarnDeps {
+    yarnLock = "${finalAttrs.src}/packages/client/yarn.lock";
+    hash = "sha256-yvl8VrAHqPuiDEWO4KB6NKRhRzxkZhD/SvQVGzrX2fU=";
+  };
+
+  nativeBuildInputs = [
+    yarnConfigHook
+    yarnBuildHook
+    yarnInstallHook
+    nodejs
+    makeWrapper
+  ];
+
+  env = {
+    NODE_ENV = "production";
+    # Matching https://github.com/Wax-Platform/Wax/blob/main/packages/client/Dockerfile-production
+    CLIENT_PAGE_TITLE = "Wax";
+    CLIENT_FAVICON_PATH = "../static/wax.ico";
+    CLIENT_LANGUAGE = "en-US";
+    CLIENT_FEATURE_UPLOAD_DOCX_FILES = "true";
+    CLIENT_FEATURE_BOOK_STRUCTURE = "false";
+  };
+
+  yarnBuildScript = "coko-client-build";
+
+  # Usage: `$out/lib/wax-client/_build` must be copied in a writable directory
+  # then `$out/lib/wax-client/env.sh` called to generate `_build/env.js`
+  # and then `_build/` must be served by a Web server.
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/wax-client
+    cp -r _build $out/lib/wax-client/
+    cp node_modules/@coko/client/scripts/env.sh $out/lib/wax-client/
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    homepage = "https://github.com/Wax-Platform/Wax";
+    description = "Wax Platform web client for collaborative document editing";
+    license = lib.licenses.mit;
+    teams = with lib.teams; [ ngi ];
+    platforms = lib.platforms.all;
+  };
+})
