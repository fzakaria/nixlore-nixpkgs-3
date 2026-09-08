From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] oneuptime-probe: init at 18.7.6
Date: Tue, 08 Sep 2026 14:27:36 +0000
Message-ID: <561283.patch.a459a71ed43e@nixpkgs.nixlore.dev>
In-Reply-To: <561283@nixpkgs.nixlore.dev>
References: <561283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561283/commits/a459a71ed43e77198ac04d3cb0f7a1cc59adb87d
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/oneuptime-probe/package.nix | 129 ++++++++++++++++++++
 1 file changed, 129 insertions(+)
 create mode 100644 pkgs/by-name/on/oneuptime-probe/package.nix

diff --git a/pkgs/by-name/on/oneuptime-probe/package.nix b/pkgs/by-name/on/oneuptime-probe/package.nix
new file mode 100644
index 000000000000..3ae2d3480cfa
--- /dev/null
+++ b/pkgs/by-name/on/oneuptime-probe/package.nix
@@ -0,0 +1,129 @@
+{
+  lib,
+  buildNpmPackage,
+  dnsutils,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  fping,
+  iputils,
+  makeWrapper,
+  nodejs_26,
+  playwright-driver,
+  playwright-test,
+  runCommand,
+  traceroute,
+}:
+
+let
+  # The probe takes the first real directory in PLAYWRIGHT_BROWSERS_PATH whose name contains
+  # "chromium" or "firefox" and looks for chrome-linux/chrome or firefox/firefox inside it.
+  # playwright-driver.browsers only holds symlinks, which it skips, and arm64's chromium
+  # directory is chrome-linux-arm64, which it never tries.
+  browsers = runCommand "oneuptime-probe-browsers" { } ''
+    mkdir -p $out/chromium $out/firefox
+    ln -s ${playwright-driver.components.chromium}/chrome-linux* $out/chromium/chrome-linux
+    ln -s ${playwright-driver.components.firefox}/firefox $out/firefox/firefox
+  '';
+in
+buildNpmPackage (finalAttrs: {
+  pname = "oneuptime-probe";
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
+  sourceRoot = "${finalAttrs.src.name}/packages/Probe";
+
+  nodejs = nodejs_26;
+
+  npmDepsHash = "sha256-NZrFZ/K5FCIICa0ciWcMauyAMKPwLGJ0FlWaJl620KU=";
+
+  # The optional dependencies are native extras: msnodesqlv8 (needs unixODBC)
+  # and ssh2's cpu-features, without which ssh2 uses its pure JS crypto.
+  npmFlags = [ "--omit=optional" ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  # unpackPhase only makes sourceRoot writable, and Common sits outside it.
+  postPatch = ''
+    chmod -R u+w ..
+
+    # The ICMP capability check only looks for ping at FHS paths. Point it at
+    # the ping the monitors run, which the wrapper puts first on PATH.
+    substituteInPlace Utils/ProbeCapabilityCheck.ts \
+      --replace-fail '"/bin/ping",' '"${lib.getExe' iputils "ping"}",'
+  '';
+
+  # Probe depends on Common as `file:../Common`, so npm symlinks it rather than
+  # installing it. Common still needs the optional dependencies Probe omits.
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
+      npmFlags=()
+      npmConfigHook
+    )
+  '';
+
+  dontNpmBuild = true;
+
+  # Drive nixpkgs's browser builds with the Playwright release they are built
+  # for; the lockfile pins an older one.
+  postBuild = ''
+    for pkg in playwright playwright-core; do
+      rm -rf node_modules/$pkg
+      cp -r --no-preserve=mode ${playwright-test}/lib/node_modules/$pkg node_modules/$pkg
+    done
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -d $out/lib/oneuptime
+    cp -a ../Common $out/lib/oneuptime/Common
+    cp -a . $out/lib/oneuptime/Probe
+
+    # Data Security's names-and-addresses model, which the images download at
+    # build time, is optional: scans run without it unless
+    # DATA_SECURITY_MODEL_DIRECTORY points at a copy.
+    makeWrapper ${lib.getExe nodejs_26} $out/bin/oneuptime-probe \
+      --chdir $out/lib/oneuptime/Probe \
+      --add-flags "--no-node-snapshot --require ts-node/register $out/lib/oneuptime/Probe/Index.ts" \
+      --set TS_NODE_TRANSPILE_ONLY 1 \
+      --set APP_VERSION ${finalAttrs.version} \
+      --set PLAYWRIGHT_BROWSERS_PATH ${browsers} \
+      --prefix PATH : ${
+        # Monitors shell out to these for networking checks
+        lib.makeBinPath [
+          dnsutils
+          fping
+          iputils
+          traceroute
+        ]
+      }
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "OneUptime monitoring probe";
+    homepage = "https://github.com/OneUptime/oneuptime";
+    changelog = "https://github.com/OneUptime/oneuptime/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kashw2 ];
+    mainProgram = "oneuptime-probe";
+    platforms = lib.platforms.linux;
+  };
+})
