From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Revert "blood: init at 0.0.19"
Date: Wed, 23 Dec 2026 12:00:02 +0000
Message-ID: <606380.patch.422b0c33c9c7@nixpkgs.nixlore.dev>
In-Reply-To: <606380@nixpkgs.nixlore.dev>
References: <606380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606380/commits/422b0c33c9c760dd3b112874deea3ad1de3e13a4
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 361fe53fa6b2a96ad5638bac1a5dd9662512e8f4.
---
 pkgs/by-name/bl/blood/package.nix | 159 ------------------------------
 pkgs/by-name/bl/blood/update.sh   |  40 --------
 2 files changed, 199 deletions(-)
 delete mode 100644 pkgs/by-name/bl/blood/package.nix
 delete mode 100755 pkgs/by-name/bl/blood/update.sh

diff --git a/pkgs/by-name/bl/blood/package.nix b/pkgs/by-name/bl/blood/package.nix
deleted file mode 100644
index 3c84165eaa19..000000000000
--- a/pkgs/by-name/bl/blood/package.nix
+++ /dev/null
@@ -1,159 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchFromGitHub,
-  makeBinaryWrapper,
-  patchelf,
-  llvmPackages,
-  versionCheckHook,
-}:
-
-let
-  version = "0.0.19";
-
-  # Blood's compiler is written in Blood, so an upstream release build
-  # compiles it. The seed is only used during the build.
-  seeds = {
-    x86_64-linux = {
-      host = "linux-x86_64";
-      cpu = "x86-64-v3";
-      hash = "sha256-HtnBoi8mpd4EkBoM0qxOXchvx03BFRIx0wzAH4ihucg=";
-    };
-    aarch64-linux = {
-      host = "linux-arm64";
-      cpu = "generic";
-      hash = "sha256-JI0XnE1CwjigWrhQi13iye4yeCKQUyJ06AVjk+RtHpA=";
-    };
-  };
-
-  seedInfo =
-    seeds.${stdenv.hostPlatform.system}
-      or (throw "blood: unsupported system ${stdenv.hostPlatform.system}");
-
-  seed = fetchurl {
-    url = "https://github.com/anomalyco/blood/releases/download/v${version}/blood-${version}-${seedInfo.host}.tar.gz";
-    inherit (seedInfo) hash;
-  };
-
-  # Blood compiles through Clang and links with lld. The nixpkgs Clang
-  # wrapper lets the linker find libc and the CRT objects.
-  toolchainPath = lib.makeBinPath [
-    llvmPackages.clang
-    llvmPackages.lld
-  ];
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "blood";
-  inherit version;
-
-  src = fetchFromGitHub {
-    owner = "anomalyco";
-    repo = "blood";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-fkkoHXXP4HP/PY4C1gzUXuVzPj5fdqMgUkXZyRf23iE=";
-  };
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  nativeBuildInputs = [
-    makeBinaryWrapper
-    patchelf
-    llvmPackages.clang
-    llvmPackages.lld
-  ];
-
-  dontConfigure = true;
-
-  # `blood` hashes its own executable, and std-store is sealed against
-  # that exact image, so the binary is stripped before sealing and must
-  # not change afterwards.
-  dontStrip = true;
-  dontPatchELF = true;
-
-  # Mirrors tools/build-linux-compiler-release.sh with ThinLTO, without PGO.
-  buildPhase = ''
-    runHook preBuild
-
-    export HOME=$TMPDIR/home
-    export XDG_CACHE_HOME=$TMPDIR/cache
-    export XDG_STATE_HOME=$TMPDIR/state
-    export BLOOD_CC=${lib.getExe llvmPackages.clang}
-    export BLOOD_JOBS=$NIX_BUILD_CORES
-    export BLOOD_CPU=${seedInfo.cpu}
-    export BLOOD_CALLS=off BLOOD_STD_STORE=0 BLOOD_OBJ_CACHE=0 BLOOD_DIRECT_LD=0
-    mkdir -p $HOME
-
-    mkdir -p $TMPDIR/seed
-    tar -xzf ${seed} -C $TMPDIR/seed
-    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $TMPDIR/seed/blood
-
-    mkdir -p stage
-    sh tools/stage-bootstrap-ws.sh $TMPDIR/bootstrap-ws "$PWD"
-    (cd $TMPDIR/bootstrap-ws && BLOOD_LTO=thin $TMPDIR/seed/blood --db $TMPDIR/stage1-db build blood.drive.main -o "$OLDPWD/stage/blood")
-    strip --strip-all stage/blood
-
-    stage/blood build --std-store stage/std-store
-
-    mkdir -p $TMPDIR/bdev-src/pkg $TMPDIR/bdev-src/apps
-    cp -R std $TMPDIR/bdev-src/std
-    cp -R pkg/binfmt pkg/tar $TMPDIR/bdev-src/pkg/
-    cp -R apps/bdev $TMPDIR/bdev-src/apps/bdev
-    echo 'Workspace { members: ["std", "pkg/binfmt", "pkg/tar", "apps/bdev"] }' > $TMPDIR/bdev-src/workspace.blood
-    (cd $TMPDIR/bdev-src && "$OLDPWD/stage/blood" --db $TMPDIR/bdev-db build bdev.main -o "$OLDPWD/stage/blood-dev")
-    strip --strip-all stage/blood-dev
-
-    sh tools/stage-compiler-share.sh --stage --root "$PWD" --version ${finalAttrs.version} \
-      --bdev stage/blood-dev --share-out stage/share --readme-out stage/README.md \
-      --epoch "$SOURCE_DATE_EPOCH"
-
-    runHook postBuild
-  '';
-
-  # `blood` finds std-store next to its resolved path, so keep the
-  # layout together under lib/blood.
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/lib/blood $out/bin $out/share/doc/blood
-    cp -r stage/blood stage/blood-dev stage/std-store stage/share $out/lib/blood/
-    cp stage/README.md LICENSE THIRD-PARTY-NOTICES.md UNICODE-LICENSE.txt $out/share/doc/blood/
-
-    for prog in blood blood-dev; do
-      makeWrapper $out/lib/blood/$prog $out/bin/$prog \
-        --set-default BLOOD_CC ${lib.getExe llvmPackages.clang} \
-        --suffix PATH : ${toolchainPath}
-    done
-
-    runHook postInstall
-  '';
-
-  doInstallCheck = true;
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  versionCheckProgramArg = "--version";
-
-  passthru = {
-    inherit seed;
-    updateScript = ./update.sh;
-  };
-
-  meta = {
-    description = "Systems programming language with incremental checks, effects and ownership";
-    longDescription = ''
-      Blood is a pre-alpha systems programming language that compiles to
-      native code and WebAssembly. On x86-64 Linux it needs an Intel Haswell
-      or AMD Zen CPU or newer (x86-64-v3).
-    '';
-    homepage = "https://github.com/anomalyco/blood";
-    changelog = "https://github.com/anomalyco/blood/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.mit;
-    sourceProvenance = with lib.sourceTypes; [ fromSource ];
-    mainProgram = "blood";
-    maintainers = with lib.maintainers; [
-      jamesward
-      kubukoz
-    ];
-    platforms = lib.attrNames seeds;
-  };
-})
diff --git a/pkgs/by-name/bl/blood/update.sh b/pkgs/by-name/bl/blood/update.sh
deleted file mode 100755
index 63340c0179ac..000000000000
--- a/pkgs/by-name/bl/blood/update.sh
+++ /dev/null
@@ -1,40 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl jq nix common-updater-scripts
-
-set -euo pipefail
-
-latestTag=$(curl -fsSL ${GITHUB_TOKEN:+-H "Authorization: Bearer $GITHUB_TOKEN"} \
-  https://api.github.com/repos/anomalyco/blood/releases/latest | jq -r .tag_name)
-latestVersion=${latestTag#v}
-currentVersion=$(nix-instantiate --eval --raw -A blood.version)
-
-echo "latest  version: $latestVersion"
-echo "current version: $currentVersion"
-
-if [[ "$latestVersion" == "$currentVersion" ]]; then
-  echo "package is up-to-date"
-  exit 0
-fi
-
-# The source tarball.
-update-source-version blood "$latestVersion"
-
-# The seed compilers. Upstream publishes SHA256SUMS.txt, so the large
-# archives need no download.
-sums=$(curl -fsSL "https://github.com/anomalyco/blood/releases/download/$latestTag/SHA256SUMS.txt")
-
-declare -A hosts=(
-  [x86_64-linux]=linux-x86_64
-  [aarch64-linux]=linux-arm64
-)
-
-for system in "${!hosts[@]}"; do
-  archive="blood-$latestVersion-${hosts[$system]}.tar.gz"
-  hex=$(awk -v name="$archive" '$2 == name || $2 == "*" name { print $1 }' <<<"$sums")
-  if [[ ! "$hex" =~ ^[0-9a-fA-F]{64}$ ]]; then
-    echo "no checksum for $archive in SHA256SUMS.txt" >&2
-    exit 1
-  fi
-  hash=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri "$hex")
-  update-source-version blood "$latestVersion" "$hash" --system="$system" --source-key=seed --ignore-same-version
-done
