From: "4evy" <git@evy.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rex-server: init at 1.0.1
Date: Thu, 03 Dec 2026 19:40:41 +0000
Message-ID: <597185.patch.c2e8a5c1ecd7@nixpkgs.nixlore.dev>
In-Reply-To: <597185@nixpkgs.nixlore.dev>
References: <597185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597185/commits/c2e8a5c1ecd7e29f548a401f5dcb36e21ffe671c
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: omp (openai-codex/gpt-6.2-astra)
---
 pkgs/by-name/re/rex-server/package.nix  | 204 ++++++++++++++++++++++++
 pkgs/by-name/re/rex-server/release.json |  16 ++
 pkgs/by-name/re/rex-server/tests.nix    |  71 +++++++++
 3 files changed, 291 insertions(+)
 create mode 100644 pkgs/by-name/re/rex-server/package.nix
 create mode 100644 pkgs/by-name/re/rex-server/release.json
 create mode 100644 pkgs/by-name/re/rex-server/tests.nix

diff --git a/pkgs/by-name/re/rex-server/package.nix b/pkgs/by-name/re/rex-server/package.nix
new file mode 100644
index 000000000000..4af7100ed753
--- /dev/null
+++ b/pkgs/by-name/re/rex-server/package.nix
@@ -0,0 +1,204 @@
+{
+  lib,
+  stdenvNoCC,
+  buildPackages,
+  fetchurl,
+  unzip,
+  installShellFiles,
+  patchelf,
+  libc,
+  linux-pam,
+  callPackage,
+  writeShellApplication,
+  curl,
+  gitMinimal,
+  gnutar,
+  gzip,
+  jq,
+  nix,
+}:
+
+let
+  inherit (stdenvNoCC) buildPlatform hostPlatform;
+  inherit (hostPlatform) isLinux isWindows;
+  canExecute = buildPlatform.canExecute hostPlatform;
+  isZip = hostPlatform.isDarwin || isWindows;
+  inherit (hostPlatform.go) GOOS GOARCH;
+  archiveSuffix =
+    if isZip then ".zip" else "${lib.optionalString hostPlatform.isMusl "-musl"}.tar.gz";
+
+  filename = "rex-${GOOS}-${GOARCH}${archiveSuffix}";
+  downloadBase = "https://blob.superlogical.com/download/rex/stable";
+  terminfoBase = "https://pkgs.superlogical.com/rex/nix/stable";
+  release = lib.importJSON ./release.json;
+  executable = "rex${hostPlatform.extensions.executable}";
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "rex-server";
+  inherit (release) version;
+
+  outputs = [
+    "out"
+  ]
+  ++ lib.optionals (!isWindows) [
+    "terminfo"
+    "sshConfig"
+  ];
+
+  src = fetchurl {
+    url = "${downloadBase}/${release.commit}/${filename}";
+    hash = "sha256:${release.hashes.${filename}}";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+  nativeBuildInputs =
+    lib.optional isZip unzip
+    ++ lib.optional isLinux patchelf
+    ++ lib.optional canExecute installShellFiles;
+  # Keep stdenv's generated attributes out of the flat archive's source root
+  sourceRoot = ".";
+  preUnpack = ''
+    mkdir source
+    cd source
+  '';
+
+  dontConfigure = true;
+  dontBuild = true;
+  # Windows binaries use only system DLLs, so do not scan or change them
+  dontFixup = isWindows;
+  # Stripping would invalidate the vendor signature on macOS
+  dontStrip = true;
+  # Shrinking the Linux RUNPATH would drop PAM, which Rex opens via dlopen
+  dontPatchELF = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 ${executable} "$out/bin/${executable}"
+    ${
+      if isWindows then
+        ''
+          install -Dm755 OpenConsole.exe "$out/bin/OpenConsole.exe"
+          install -Dm644 LICENSE-OpenConsole.txt "$out/share/licenses/rex-server/LICENSE-OpenConsole.txt"
+        ''
+      else
+        ''
+          ln -s rex "$out/bin/rex-open"
+          mkdir -p "$out/share"
+          ln -s "$terminfo/share/terminfo" "$out/share/terminfo"
+        ''
+    }
+
+    runHook postInstall
+  '';
+
+  postInstall =
+    lib.optionalString isLinux ''
+      bin="$out/bin/rex"
+      libcLib="${lib.getLib libc}/lib"
+      interpreter=$(patchelf --print-interpreter "$bin")
+      # Set RUNPATH first to avoid corrupting the executable (NixOS/patchelf#674)
+      patchelf --set-rpath "${
+        lib.makeLibraryPath [
+          libc
+          linux-pam
+        ]
+      }" "$bin"
+      patchelf --set-interpreter "$libcLib/''${interpreter##*/}" "$bin"
+    ''
+    + lib.optionalString canExecute ''
+      for shell in bash fish nu zsh; do
+        "$out/bin/${executable}" completion "$shell" > "rex.$shell"
+      done
+      "$out/bin/${executable}" completion powershell > rex.ps1
+      installShellCompletion rex.{bash,fish,nu,ps1,zsh}
+    '';
+
+  postFixup = lib.optionalString (!isWindows) (
+    import ./terminfo.nix {
+      inherit lib canExecute;
+      inherit (hostPlatform) isDarwin;
+      tic = lib.getExe' buildPackages.ncurses "tic";
+      bundle = fetchurl {
+        url = "${terminfoBase}/${release.version}.tar.gz";
+        hash = release.terminfo;
+      };
+    }
+  );
+
+  passthru = {
+    tests = callPackage ./tests.nix { rex-server = finalAttrs.finalPackage; };
+    updateScript = lib.getExe (writeShellApplication {
+      name = "rex-server-update";
+      runtimeInputs = [
+        curl
+        gitMinimal
+        gnutar
+        gzip
+        jq
+        nix
+      ];
+      text = ''
+        file="$(git rev-parse --show-toplevel)/pkgs/by-name/re/rex-server/release.json"
+        names=$(jq -e '.hashes | keys' "$file")
+        release=$(curl -fsSL --proto '=https' https://blob.superlogical.com/api/releases/rex/stable |
+          jq -e --arg base '${downloadBase}' --argjson names "$names" '
+            . as $release
+            | if .schemaVersion == 1 and .product == "rex" and .channel == "stable" and
+                 (.version | test("^[0-9]+\\.[0-9]+\\.[0-9]+$")) and
+                 (.commit | test("^[0-9a-f]{40}$")) then
+                {version, commit, hashes: (
+                  $names | map(. as $filename | {
+                    key: $filename,
+                    value: (
+                      [$release.artifacts[] | select(.filename == $filename and
+                        .downloadUrl == "\($base)/\($release.commit)/\($filename)") |
+                        .sha256 | select(test("^[0-9a-f]{64}$"))]
+                      | if length == 1 then .[0] else error("Invalid release artifact: \($filename)") end
+                    )
+                  }) | from_entries
+                )}
+              else error("Invalid stable Rex release") end
+          ')
+        version=$(jq -r '.version' <<< "$release")
+        bundle=$(nix --extra-experimental-features nix-command store prefetch-file --json "${terminfoBase}/$version.tar.gz")
+        manifest=$(tar -xOzf "$(jq -er .storePath <<< "$bundle")" rex/sources.json |
+          jq -e --argjson release "$release" --argjson bundle "$bundle" '
+            if .version == $release.version and .commit == $release.commit then
+              $release | {version, commit, terminfo: $bundle.hash, hashes}
+            else error("Rex Nix bundle does not match the server release") end
+          ')
+        printf '%s\n' "$manifest" > "$file"
+      '';
+    });
+  };
+
+  meta = {
+    description = "Standalone terminal multiplexer server and command-line client";
+    homepage = "https://www.superlogical.com/rex";
+    changelog = "${finalAttrs.meta.homepage}/changelog#server-${finalAttrs.version}";
+    license = with lib.licenses; [ unfree ] ++ lib.optional isWindows mit;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ _4evy ];
+    platforms = [
+      "aarch64-darwin"
+      "aarch64-freebsd"
+      "aarch64-linux"
+      "aarch64-windows"
+      "x86_64-freebsd"
+      "x86_64-linux"
+      "x86_64-windows"
+    ];
+    badPlatforms = [
+      lib.systems.inspect.platformPatterns.isStatic
+      {
+        parsed = { };
+        isLinux = true;
+        isGnu = false;
+        isMusl = false;
+      }
+    ];
+    mainProgram = executable;
+  };
+})
diff --git a/pkgs/by-name/re/rex-server/release.json b/pkgs/by-name/re/rex-server/release.json
new file mode 100644
index 000000000000..12ea1d9ab6b6
--- /dev/null
+++ b/pkgs/by-name/re/rex-server/release.json
@@ -0,0 +1,16 @@
+{
+  "version": "1.0.1",
+  "commit": "fd6318a2a8b1aeb29f554dc25d55aaaa8febbdb0",
+  "terminfo": "sha256-VCmeFfEOY8LJh9G3AzRxGkobgU3ASRmhY3bSrDvjX3w=",
+  "hashes": {
+    "rex-darwin-arm64.zip": "66ffcdd147bd639cdf863b9cce2a3241091cba13080577c12000475673bb5d9f",
+    "rex-freebsd-amd64.tar.gz": "98a9d9982f3f9e25862bfe8572db25f315d4acaa4d167c3d7909953d19acdcd5",
+    "rex-freebsd-arm64.tar.gz": "29d0b7b383cf271a5c5f59206db1dbadbcc6db0b4c8a8b28aee243f47c4cba5e",
+    "rex-linux-amd64-musl.tar.gz": "44ea2a029634a49a3142dea7227083b9f811277df3987a1a367d9e1a85d84fb7",
+    "rex-linux-amd64.tar.gz": "5edbd023e837b88cc376b547ac0c8408091930ba61cb941e5b429da1e22a19ac",
+    "rex-linux-arm64-musl.tar.gz": "771ed5ca4d622cea9b92ad0d7e68a16f56248ad558dc9ec18f15a560b9537d49",
+    "rex-linux-arm64.tar.gz": "8668f9a895c444e18c6df83094e290cdb920c5ae7cbc92eb4d3e12fc10d05cea",
+    "rex-windows-amd64.zip": "2111c3e53295ca0877a0a840fbff7c165aa19194f2b17adf3e14bc9aa0869c22",
+    "rex-windows-arm64.zip": "c197f6d8fce08a86e5475a6162ee328bd646e763cfc0ead58d534464d98f087f"
+  }
+}
diff --git a/pkgs/by-name/re/rex-server/tests.nix b/pkgs/by-name/re/rex-server/tests.nix
new file mode 100644
index 000000000000..1a2a5e6530c8
--- /dev/null
+++ b/pkgs/by-name/re/rex-server/tests.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenvNoCC,
+  runCommand,
+  rex-server,
+  ncurses,
+  patchelf,
+  linux-pam,
+  binutils,
+}:
+let
+  inherit (stdenvNoCC) buildPlatform hostPlatform;
+  bin = lib.getExe rex-server;
+in
+lib.optionalAttrs (buildPlatform.canExecute hostPlatform) {
+  runs = runCommand "rex-runs-check" { } ''
+    ${bin} --help >/dev/null
+    ${lib.optionalString (!hostPlatform.isWindows) ''
+      ${lib.getExe' rex-server "rex-open"} --help | grep '^  rex open ' >/dev/null
+    ''}
+    touch "$out"
+  '';
+}
+// lib.optionalAttrs (!hostPlatform.isWindows) {
+  terminfo = runCommand "rex-terminfo-check" { nativeBuildInputs = [ ncurses ]; } ''
+    db=${rex-server}/share/terminfo
+    test ! -e "${rex-server.terminfo}/share/rex/ssh_config.d/50-rex.conf"
+    for name in xterm-rex rex; do
+      infocmp -A "$db" "$name" >/dev/null
+    done
+    touch "$out"
+  '';
+  ssh-guard = runCommand "rex-ssh-guard-check" { } ''
+    test ! -e "${rex-server}/share/rex/ssh_config.d/50-rex.conf"
+    grep -q '^Match exec' ${rex-server.sshConfig}/share/rex/ssh_config.d/50-rex.conf
+    touch "$out"
+  '';
+}
+// lib.optionalAttrs hostPlatform.isLinux {
+  pam-runpath = runCommand "rex-pam-runpath-check" { nativeBuildInputs = [ patchelf ]; } ''
+    patchelf --print-rpath ${bin} | tr : '\n' | grep -Fx ${lib.getLib linux-pam}/lib
+    touch "$out"
+  '';
+  load-segments = runCommand "rex-load-segments-check" { nativeBuildInputs = [ binutils ]; } ''
+    set -o pipefail
+    readelf -lW ${bin} | while read -r type _ vaddr _ _ memsz _; do
+      if [[ $type == LOAD ]]; then echo "$((vaddr)) $((vaddr + memsz))"; fi
+    done | sort -n | awk 'NR > 1 && $1 < end { exit 1 } $2 > end { end = $2 } END { if (!NR) exit 1 }'
+    touch "$out"
+  '';
+}
+// lib.optionalAttrs (hostPlatform.isLinux && buildPlatform.canExecute hostPlatform) {
+  pam-load = runCommand "rex-pam-load-check" { } ''
+    echo '{"version":1}' > accounts.json
+    # Rex loads PAM before checking privileges or opening its private socket
+    ${bin} login-server --pam --accounts "$PWD/accounts.json" --runtime-root "$PWD" >log 2>&1 &
+    pid=$!
+    trap 'kill "$pid" 2>/dev/null || true' EXIT
+    if [ "$(id -u)" = 0 ]; then
+      for i in {1..100}; do
+        [ ! -S login-server.sock ] && kill -0 "$pid" || break
+        sleep 0.05
+      done
+      test -S login-server.sock || { cat log >&2; exit 1; }
+    else
+      wait "$pid" && exit 1
+      grep -F 'rex login-server must run as root' log
+    fi
+    touch "$out"
+  '';
+}
