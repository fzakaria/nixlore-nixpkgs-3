From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] oneuptime-runner: init at 18.7.6
Date: Tue, 08 Sep 2026 14:27:40 +0000
Message-ID: <561283.patch.7b79facb84a2@nixpkgs.nixlore.dev>
In-Reply-To: <561283@nixpkgs.nixlore.dev>
References: <561283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561283/commits/7b79facb84a2ffcf699dc2cc15d21e8705805398
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/oneuptime-runner/package.nix | 142 +++++++++++++++++++
 1 file changed, 142 insertions(+)
 create mode 100644 pkgs/by-name/on/oneuptime-runner/package.nix

diff --git a/pkgs/by-name/on/oneuptime-runner/package.nix b/pkgs/by-name/on/oneuptime-runner/package.nix
new file mode 100644
index 000000000000..ecbad8bb5e87
--- /dev/null
+++ b/pkgs/by-name/on/oneuptime-runner/package.nix
@@ -0,0 +1,142 @@
+{
+  lib,
+  bash,
+  buildNpmPackage,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  git,
+  kubectl,
+  makeWrapper,
+  nodejs_26,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "oneuptime-runner";
+  version = "18.7.6";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "OneUptime";
+    repo = "oneuptime";
+    tag = finalAttrs.version;
+    hash = "sha256-gqjUg10qR8oEMPdtTlbCnl1nY56aNYto5l0kALdFWL8=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/packages/Runner";
+
+  nodejs = nodejs_26;
+
+  npmDepsHash = "sha256-K/aOwqISZlroQaSwzFNXGuUYUUyfQqmZ/3Cb8gFfdJo=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  # unpackPhase only makes sourceRoot writable, and Common sits outside it.
+  postPatch = ''
+    chmod -R u+w ..
+
+    substituteInPlace Utils/JavaScriptSandbox/SandboxNetwork.ts Utils/JavaScriptSandbox/SandboxProcess.ts \
+      --replace-fail /usr/lib/oneuptime-runner $out/lib/oneuptime-runner
+    # The launcher only works setuid root, which is a NixOS module's job (security.wrappers).
+    # Without the wrapper a global Runner runs JavaScript steps as its own user and says so.
+    substituteInPlace Utils/JavaScriptSandbox/SandboxIdentity.ts \
+      --replace-fail /usr/lib/oneuptime-runner/javascript-sandbox /run/wrappers/bin/oneuptime-runner-javascript-sandbox \
+      --replace-fail 'SANDBOX_IDENTITY_MIN: number = 61000' 'SANDBOX_IDENTITY_MIN: number = 70000' \
+      --replace-fail 'SANDBOX_IDENTITY_MAX: number = 64999' 'SANDBOX_IDENTITY_MAX: number = 73999'
+
+    # Upstream's sandbox users, 61000-64999, overlap systemd's DynamicUser range (61184-65519):
+    # the launcher refuses such a Runner, and its reaper would kill another service's processes.
+    # 70000-73999 sits above the 16-bit ranges and below the subordinate ids NixOS hands out.
+    substituteInPlace Utils/JavaScriptSandbox/Native/javascript-sandbox.c \
+      --replace-fail 'SANDBOX_IDENTITY_MIN 61000UL' 'SANDBOX_IDENTITY_MIN 70000UL' \
+      --replace-fail 'SANDBOX_IDENTITY_MAX 64999UL' 'SANDBOX_IDENTITY_MAX 73999UL'
+  '';
+
+  # Runner depends on Common as `file:../Common`, so npm symlinks it rather than installing it.
+  preBuild = ''
+    (
+      cd ../Common
+      export npmDeps=${
+        fetchNpmDeps {
+          name = "oneuptime-common-npm-deps-${finalAttrs.version}";
+          src = "${finalAttrs.src}/packages/Common";
+          hash = "sha256-/2s0V0M3FrIkxNQJMieJOYcbwjT3BGde8AZNKmQJXlk=";
+        }
+      }
+      npmConfigHook
+    )
+  '';
+
+  # A global Runner's JavaScript sandbox, built as upstream's Dockerfile.tpl builds it.
+  buildPhase = ''
+    runHook preBuild
+
+    mkdir build
+    for helper in javascript-sandbox javascript-sandbox-no-network; do
+      $CC -O2 -Wall -Wextra -Werror -Wformat-security -fstack-protector-strong -D_FORTIFY_SOURCE=2 -fPIE -pie -Wl,-z,relro,-z,now \
+        -o build/$helper Utils/JavaScriptSandbox/Native/$helper.c
+    done
+    ../Common/node_modules/.bin/esbuild Utils/JavaScriptSandbox/SandboxWorker.ts \
+      --bundle --platform=node --target=node26 --external:isolated-vm --tsconfig=tsconfig.json \
+      --legal-comments=none --log-level=warning --outfile=build/javascript-sandbox-worker.js
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -d $out/lib/oneuptime
+    mv build $out/lib/oneuptime-runner
+    cp -a ../Common $out/lib/oneuptime/Common
+    cp -a . $out/lib/oneuptime/Runner
+
+    makeWrapper ${lib.getExe nodejs_26} $out/bin/oneuptime-runner \
+      --chdir $out/lib/oneuptime/Runner \
+      --add-flags "--no-node-snapshot --require ts-node/register $out/lib/oneuptime/Runner/Index.ts" \
+      --set TS_NODE_TRANSPILE_ONLY 1 \
+      --set APP_VERSION ${finalAttrs.version} \
+      --prefix PATH : ${
+        # Runbook steps run under bash, it also supports code fixes which run under git and AI cluster access which runs under kubectl
+        lib.makeBinPath [
+          bash
+          git
+          kubectl
+        ]
+      }
+
+    runHook postInstall
+  '';
+
+  # The checks upstream's image runs: the launcher's usage code, the seccomp filter's self-test,
+  # and the worker loading isolated-vm and refusing an empty request.
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    status=0
+    $out/lib/oneuptime-runner/javascript-sandbox || status=$?
+    [ $status -eq 64 ]
+    $out/lib/oneuptime-runner/javascript-sandbox-no-network check
+    status=0
+    echo | NODE_PATH=$out/lib/oneuptime/Common/node_modules node --no-node-snapshot \
+      $out/lib/oneuptime-runner/javascript-sandbox-worker.js 3>/dev/null 4>/dev/null || status=$?
+    [ $status -eq 2 ]
+
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "Self-hosted agent that runs OneUptime runbook steps and AI code fixes inside your own infrastructure";
+    homepage = "https://github.com/OneUptime/oneuptime";
+    changelog = "https://github.com/OneUptime/oneuptime/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kashw2 ];
+    mainProgram = "oneuptime-runner";
+    # The seccomp filter knows only these two system call tables, and isolated-vm ships prebuilds only for them.
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+  };
+})
