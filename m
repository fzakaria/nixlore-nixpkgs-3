From: "Nick Sweeting" <git@sweeting.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] abxbus-js: init at 2.5.109
Date: Thu, 17 Dec 2026 11:13:25 +0000
Message-ID: <603641.patch.bd46338cfc66@nixpkgs.nixlore.dev>
In-Reply-To: <603641@nixpkgs.nixlore.dev>
References: <603641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603641/commits/bd46338cfc66877f76c1b2399aadbb3bfd5b458a
X-GitHub-Login: pirate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217111325.EZltV5veNfK-a-1iJfq-wH2ZdlpnNEGnLrJnQvh_QRQ@z>

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/ab/abxbus-js/package.nix | 68 +++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/ab/abxbus-js/package.nix

diff --git a/pkgs/by-name/ab/abxbus-js/package.nix b/pkgs/by-name/ab/abxbus-js/package.nix
new file mode 100644
index 000000000000..d3be763ef6b6
--- /dev/null
+++ b/pkgs/by-name/ab/abxbus-js/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  pnpm_10,
+  nodejs,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "abxbus-js";
+  version = "2.5.109";
+  src = fetchFromGitHub {
+    owner = "ArchiveBox";
+    repo = "abxbus";
+    rev = "ccfcaf55063e6ffbf1ae6a42cc199e85ebe30eca";
+    hash = "sha256-FWrXfKqJ6rp9u6HUcWD16vJNSb/6/MYEFuDv9GeLzqA=";
+  };
+  sourceRoot = "${finalAttrs.src.name}/abxbus-ts";
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      sourceRoot
+      ;
+    pnpm = pnpm_10;
+    fetcherVersion = 5;
+    hash = "sha256-9coeQGFsyqwX+I/klFCD3pfhcWVqHl7GFnNp+Or4FvU=";
+  };
+  nativeBuildInputs = [
+    nodejs
+    pnpm_10
+    pnpmConfigHook
+  ];
+  buildPhase = ''
+    runHook preBuild
+    pnpm run build
+    runHook postBuild
+  '';
+  installPhase = ''
+    runHook preInstall
+    # Only the JS runtime belongs on NODE_PATH. Leave build tools and optional transports out.
+    rm -rf node_modules
+    pnpm install --prod --offline --frozen-lockfile --ignore-scripts
+    mkdir -p "$out/lib/node_modules/abxbus"
+    cp -r package.json dist node_modules "$out/lib/node_modules/abxbus/"
+    runHook postInstall
+  '';
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    cd "$TMPDIR"
+    NODE_PATH="$out/lib/node_modules" node <<'JS'
+    const assert = require("node:assert/strict");
+    assert.equal(typeof require("abxbus").EventBus, "function");
+    assert.equal(typeof require("abxbus/retry").retry, "function");
+    JS
+    runHook postInstallCheck
+  '';
+  meta = {
+    description = "JavaScript event bus for ArchiveBox plugins";
+    homepage = "https://github.com/ArchiveBox/abxbus";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.pirate ];
+    platforms = nodejs.meta.platforms;
+  };
+})
