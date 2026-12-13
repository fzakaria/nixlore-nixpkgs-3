From: "proitheus" <me@mail.proitheus.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tformula: init at 0.3.1
Date: Sun, 13 Dec 2026 10:07:01 +0000
Message-ID: <601770.patch.17d0a45783d3@nixpkgs.nixlore.dev>
In-Reply-To: <601770@nixpkgs.nixlore.dev>
References: <601770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601770/commits/17d0a45783d3b1b9c7eab952cadfb25f37216bae
X-GitHub-Login: proItheus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Use native sharp & libvips.
- Skip two tests using watchers because `fs.watch` not work in build
  sandbox

Assisted-by: gpt-6-luna
---
 pkgs/by-name/tf/tformula/package.nix | 68 ++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/tf/tformula/package.nix

diff --git a/pkgs/by-name/tf/tformula/package.nix b/pkgs/by-name/tf/tformula/package.nix
new file mode 100644
index 000000000000..e2549a41a283
--- /dev/null
+++ b/pkgs/by-name/tf/tformula/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  makeWrapper,
+  nodejs,
+  stdenv,
+  pkg-config,
+  node-gyp,
+  python3,
+  vips,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "tformula";
+  version = "0.3.1";
+  src = fetchFromGitHub {
+    owner = "mikewang817";
+    repo = "TFormula";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-LBIfARXLsL9HiulKVZmvsqOXE/0xAnbFuz8HxvCltMM=";
+  };
+
+  __structuredAttrs = true;
+
+  npmDepsHash = "sha256-MmMWgOyWDmxKFNk49Ygy29Mh36QR/za9v9kdDWngA+E=";
+  doCheck = true;
+  checkPhase = ''
+    runHook preCheck
+    ./node_modules/.bin/vitest run --testNamePattern='^(?!.*(?:survives an editor-style atomic replacement|reloads Markdown after an atomic save without restarting)).*$'
+    runHook postCheck
+  '';
+
+  nativeBuildInputs = [
+    makeWrapper
+    node-gyp
+    pkg-config
+    python3
+  ];
+
+  buildInputs = [ vips ];
+
+  env.SHARP_FORCE_GLOBAL_LIBVIPS = "1";
+  env.npm_config_node_gyp = "${node-gyp}/lib/node_modules/node-gyp/bin/node-gyp.js";
+  env.NODE_PATH = "${node-gyp}/lib/node_modules";
+  preBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    chmod +x "node_modules/node-pty/prebuilds/darwin-arm64/spawn-helper"
+  '';
+
+  postInstall = ''
+    wrapProgram $out/bin/tformula \
+      --prefix PATH : ${lib.makeBinPath [ nodejs ]}
+    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
+      chmod +x "$out/lib/node_modules/tformula/node_modules/node-pty/prebuilds/darwin-arm64/spawn-helper"
+    ''}
+    install -Dm644 ./LICENSE $out/share/licenses/tformula/LICENSE
+  '';
+
+  meta = {
+    description = "Render scientific LaTeX directly inside cli code agents and read Markdown in the terminal";
+    homepage = "https://github.com/mikewang817/TFormula";
+    changelog = "https://github.com/mikewang817/TFormula/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ proitheus ];
+    mainProgram = "tformula";
+    platforms = lib.platforms.unix;
+  };
+})
