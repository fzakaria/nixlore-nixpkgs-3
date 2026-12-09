From: "Issai H" <git@issai.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] betaflight-app: rename from betaflight-configurator
Date: Wed, 09 Dec 2026 04:56:00 +0000
Message-ID: <599691.patch.eb59029421eb@nixpkgs.nixlore.dev>
In-Reply-To: <599691@nixpkgs.nixlore.dev>
References: <599691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599691/commits/eb59029421eb2ccc01f919f4447e69febaa8db1d
X-GitHub-Login: TheLimifiedLime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2705.section.md          |  2 +
 pkgs/by-name/be/betaflight-app/package.nix    | 85 +++++++++++++++++++
 .../be/betaflight-configurator/package.nix    | 84 ------------------
 pkgs/top-level/aliases.nix                    |  1 +
 4 files changed, 88 insertions(+), 84 deletions(-)
 create mode 100644 pkgs/by-name/be/betaflight-app/package.nix
 delete mode 100644 pkgs/by-name/be/betaflight-configurator/package.nix

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 23231ac59833..da23d54d4085 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -25,6 +25,8 @@
 - `thaw` has been updated to [3.0.1](https://github.com/thaw-app/Thaw/releases/tag/3.0.1) and now requires Apple silicon and macOS 27 or later.
   On macOS 26, use `thaw_2` to stay on Thaw 2.1.0.
 
+- `betaflight-configurator` has been renamed to `betaflight-app` and updated to 2026.12.1 following the upstream repository.
+
 - `comodoro` 3.0.0 brings breaking changes.
   It drops the configuration wizard, renames the per-second hook `on-<cycle>-running` to `on-<cycle>-tick`, and changes the JSON-RPC wire, so a running server must be restarted after upgrading.
   See the [release notes](https://github.com/pimalaya/comodoro/releases/tag/v3.0.0) and the [migration guide](https://github.com/pimalaya/comodoro/blob/v3.0.0/MIGRATION.md).
diff --git a/pkgs/by-name/be/betaflight-app/package.nix b/pkgs/by-name/be/betaflight-app/package.nix
new file mode 100644
index 000000000000..252d13ef21c0
--- /dev/null
+++ b/pkgs/by-name/be/betaflight-app/package.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  cargo-tauri,
+  nodejs,
+  npmHooks,
+  pkg-config,
+  wrapGAppsHook3,
+  webkitgtk_4_1,
+  glib-networking,
+  udev,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "betaflight-app";
+  version = "2026.6.2";
+  __structuredAttrs = true;
+  src = fetchFromGitHub {
+    owner = "betaflight";
+    repo = "betaflight-app";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-vh95IiGBaMLtmn87f/fsvP5qM+DgU7CP1+19t3oi5rs=";
+  };
+
+  cargoHash = "sha256-UNrUFmGfnryO4RWnst64C0AQN2cR+ioTtybtl6azMcA=";
+  cargoRoot = "src-tauri";
+
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+
+  npmDeps = fetchNpmDeps {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-M6k/wXnLgmt2HyfnDW0XcOY/zfngjaDRHoASGkngfX0=";
+    fetcherVersion = 2;
+  };
+
+  nativeBuildInputs = [
+    cargo-tauri.hook
+    nodejs
+    npmHooks.npmConfigHook
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    webkitgtk_4_1
+    glib-networking
+    udev
+  ];
+
+  postPatch = ''
+    # Replace commitHash used by the app
+    substituteInPlace vite.config.js \
+      --replace-fail 'child.execSync("git rev-parse --short HEAD").toString().trim()' '"${finalAttrs.src.rev}"'
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+    # Some tests can take a while to run on resource-constrained machines
+    npx vitest run --testTimeout=30000
+    runHook postCheck
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Cross platform configuration and management application for the Betaflight firmware";
+    mainProgram = "betaflight-app";
+    longDescription = ''
+      A crossplatform configuration and management application for the Betaflight flight control system.
+
+      Various types of aircraft are supported by the tool and by Betaflight, e.g. quadcopters, hexacopters, octocopters and fixed-wing aircraft.
+    '';
+    homepage = "https://github.com/betaflight/betaflight-app";
+    changelog = "https://betaflight.com/docs/category/release-notes";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [
+      wucke13
+      issai
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/be/betaflight-configurator/package.nix b/pkgs/by-name/be/betaflight-configurator/package.nix
deleted file mode 100644
index f9dfbe2ed882..000000000000
--- a/pkgs/by-name/be/betaflight-configurator/package.nix
+++ /dev/null
@@ -1,84 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  fetchNpmDeps,
-  cargo-tauri,
-  nodejs,
-  npmHooks,
-  pkg-config,
-  wrapGAppsHook3,
-  webkitgtk_4_1,
-  glib-networking,
-  udev,
-  nix-update-script,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "betaflight-configurator";
-  version = "2026.6.2";
-  src = fetchFromGitHub {
-    owner = "betaflight";
-    repo = "betaflight-configurator";
-    tag = "${finalAttrs.version}";
-    hash = "sha256-vh95IiGBaMLtmn87f/fsvP5qM+DgU7CP1+19t3oi5rs=";
-  };
-
-  cargoHash = "sha256-UNrUFmGfnryO4RWnst64C0AQN2cR+ioTtybtl6azMcA=";
-  cargoRoot = "src-tauri";
-
-  buildAndTestSubdir = finalAttrs.cargoRoot;
-
-  npmDeps = fetchNpmDeps {
-    inherit (finalAttrs) pname version src;
-    hash = "sha256-M6k/wXnLgmt2HyfnDW0XcOY/zfngjaDRHoASGkngfX0=";
-    fetcherVersion = 2;
-  };
-
-  nativeBuildInputs = [
-    cargo-tauri.hook
-    nodejs
-    npmHooks.npmConfigHook
-    pkg-config
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    webkitgtk_4_1
-    glib-networking
-    udev
-  ];
-
-  postPatch = ''
-    # Replace commitHash used by the app
-    substituteInPlace vite.config.js \
-      --replace-fail 'child.execSync("git rev-parse --short HEAD").toString().trim()' '"${finalAttrs.src.rev}"'
-  '';
-
-  checkPhase = ''
-    runHook preCheck
-    # Some tests can take a while to run on resource-constrained machines
-    npx vitest run --testTimeout=30000
-    runHook postCheck
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Cross platform configuration and management application for the Betaflight firmware";
-    mainProgram = "betaflight-app";
-    longDescription = ''
-      A crossplatform configuration and management application for the Betaflight flight control system.
-
-      Various types of aircraft are supported by the tool and by Betaflight, e.g. quadcopters, hexacopters, octocopters and fixed-wing aircraft.
-    '';
-    homepage = "https://github.com/betaflight/betaflight-configurator";
-    changelog = "https://betaflight.com/docs/category/release-notes";
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [
-      wucke13
-      issai
-    ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6b58b8ddd12c..edff8f21febf 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -432,6 +432,7 @@ mapAliases {
   belle-sip = throw "'belle-sip' has been moved to 'linphonePackages.belle-sip'"; # Added 2025-09-20
   belr = throw "'belr' has been moved to 'linphonePackages.belr'"; # Added 2025-09-20
   bencode = throw "'bencode' has been removed because it is unmaintained upstream"; # Added 2026-04-09
+  betaflight-configurator = warnAlias "'betaflight-configurator' has been renamed to 'betaflight-app'" betaflight-app; # Added 2026-12-08
   bfc = throw "bfc has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-10
   bfr = throw "bfr has been removed, did not update since 2004, fails to build on gcc-15, no homepage"; # Added 2026-01-28
   biff = throw "biff has been renamed to/replaced by 'bttf'"; # Added 2026-06-04
