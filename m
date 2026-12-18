From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] edumeet-room-server: init at 4.2-20261216-stable
Date: Fri, 18 Dec 2026 12:17:00 +0000
Message-ID: <604189.patch.b635ecad591d@nixpkgs.nixlore.dev>
In-Reply-To: <604189@nixpkgs.nixlore.dev>
References: <604189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604189/commits/b635ecad591da7317bf2e95493bfb03ce416d94b
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 4 Hydrogen (high)
---
 .../edumeet-room-server/missing-hashes.json   | 21 ++++
 .../ed/edumeet-room-server/package.nix        | 98 +++++++++++++++++++
 .../ed/edumeet-room-server/yarn-fix.patch     |  9 ++
 3 files changed, 128 insertions(+)
 create mode 100644 pkgs/by-name/ed/edumeet-room-server/missing-hashes.json
 create mode 100644 pkgs/by-name/ed/edumeet-room-server/package.nix
 create mode 100644 pkgs/by-name/ed/edumeet-room-server/yarn-fix.patch

diff --git a/pkgs/by-name/ed/edumeet-room-server/missing-hashes.json b/pkgs/by-name/ed/edumeet-room-server/missing-hashes.json
new file mode 100644
index 000000000000..149bd00bdd05
--- /dev/null
+++ b/pkgs/by-name/ed/edumeet-room-server/missing-hashes.json
@@ -0,0 +1,21 @@
+{
+  "@unrs/resolver-binding-android-arm-eabi@npm:1.11.1": "04dd38b694c1680bfec192b499e188700398a414886a08a8a7c72815db56ac147df03d88c73ff6fff7ac3e0a01dc41978054b3622b49463e0d684c5168557fcc",
+  "@unrs/resolver-binding-android-arm64@npm:1.11.1": "763626adc34dd2b4af677b5ced6493e7b2b1935351a5c9137f1c9561d11faf97b94015e6876e57e85c33ff563564314c92c0882a4780a57f2225cbbd779a695d",
+  "@unrs/resolver-binding-darwin-arm64@npm:1.11.1": "03b477fdfec55dbabe488fe0962417bddaa38b028d2670053469f1d24163907b097aac15b565f6974449bee398a38d5e3e1525f2b515ce57e243149021b7aa2f",
+  "@unrs/resolver-binding-darwin-x64@npm:1.11.1": "3aeff9aaf4ef6d786c517d9017b5c41b0af180cdbaf705d08e6e5b5ba9d5410d28ef6754c5f8a865f0bb5efd460dc1c4156b5e2201032c0a604a6c734ddbc848",
+  "@unrs/resolver-binding-freebsd-x64@npm:1.11.1": "b9f7a3e03db9edfc3480db056dd25229f901f21840ee768b69f349b66676a995a404e60617b3bcbd984f57f2199eb352dd6fad0f4420c3084ceef5e3293cdad5",
+  "@unrs/resolver-binding-linux-arm-gnueabihf@npm:1.11.1": "4d03b8bcef5a90586a846d6d332f39cee211f3d330b6e10036969894b6ecfb70b047265e985d572def93b84f38621dec30e4b4bb42699dd784adbae3ca5e7bea",
+  "@unrs/resolver-binding-linux-arm-musleabihf@npm:1.11.1": "9f3a3c2e5e6418a5a78294fa042824f5c270e993c1a99e82dd6b0ee0d2869929bb62dd154a0acc1e4ef16273e8073e0e257901208c062e6bdd49d586d07bb419",
+  "@unrs/resolver-binding-linux-arm64-gnu@npm:1.11.1": "05228d6fd669f404f0e3164ccf2430a52cc7b3bbd211367527b5d726b1220a1816bab70159bed55694d9b7543553f6002379e7e186c605d7055c5156977da022",
+  "@unrs/resolver-binding-linux-arm64-musl@npm:1.11.1": "8115802143396d4992bb2f6f0acb6e8bc141a57864c5fd84cbc70577c25784cb08dd163b753b1fc0decc02582cf4cb1e30d04faaf763048babbbe706bdfa26ea",
+  "@unrs/resolver-binding-linux-ppc64-gnu@npm:1.11.1": "50f9f54b2eafb1ea023671cc3070692b2b15f6e49105b08b3f588033e65e8de4183f76e080b798de710f9c41df1bf5515c01868866a21cbd35db179b4ac9f23b",
+  "@unrs/resolver-binding-linux-riscv64-gnu@npm:1.11.1": "8f8222f938cc2025ed3971e0e303f4ff5aa5df74474b835442830ebe942d050ba3f8bbb67095da64099e6fc69bb5bb73ca63db54e059c95e51aa8909880fb207",
+  "@unrs/resolver-binding-linux-riscv64-musl@npm:1.11.1": "5c8987f7dcaf38ef27ec67dcf118141502d5ac75d28429da6d1b7037f3e5a5351f32f55094472fde11784e65d01f1da4dafd7c0fdca28423fbc8de2c2c51d16c",
+  "@unrs/resolver-binding-linux-s390x-gnu@npm:1.11.1": "17aed6472880a82e5a05147a55efb6f0d968f5dcb584845addf89acec3824534ee741d4b162686124d17daf9131373c469c57843996a5ee2db4f1b1b55e1d11e",
+  "@unrs/resolver-binding-linux-x64-gnu@npm:1.11.1": "9495c08fc42f2d4a33e33c64adbcbf51588cd7ea07478eacb2e9143d955a760122440f4a3ac48b086cc2563ca2b2464d72ed0336fcc20c0a89ddc356f956eda8",
+  "@unrs/resolver-binding-linux-x64-musl@npm:1.11.1": "c84fadfee66eeebd16eb7cce7c4b5a1ec90260c724d0064111e9f43a1341ebfede61627cb68fd3a9735e4c10b25606fb472a4d13143cc569867b80d85c4a9824",
+  "@unrs/resolver-binding-wasm32-wasi@npm:1.11.1": "655a3990ed9b238e8f0c4858f87ca84bd3d81db300f7730c885162333055170e11207af7789ff38f619e261178718f6977729e42ce7978cc9e6ac7b6d93822d5",
+  "@unrs/resolver-binding-win32-arm64-msvc@npm:1.11.1": "983f800ff8b5181247a7d460ab5c9704cd425d0182e93290f69fb969d93efe17be6a27c22b97546d36e9a9d9aeda96d5f753bc938b3d9a00f32c10fc228ce5a9",
+  "@unrs/resolver-binding-win32-ia32-msvc@npm:1.11.1": "383d639e3b08fc9e4ba18127ef55610172d2d1d6adb83e1466fff2b223552384cdc6217051f749829e0c90a757ea5631e8c4ad2cfeb59bdee2bb033fbd526854",
+  "@unrs/resolver-binding-win32-x64-msvc@npm:1.11.1": "c862561f6495c0dbffb94d421e5727b25c1b61d98e22383bff23e6719a6c0125bb0b7df3be7220f5480bf54f5a605ea572f10fff1cce14fda24d42e396559940"
+}
diff --git a/pkgs/by-name/ed/edumeet-room-server/package.nix b/pkgs/by-name/ed/edumeet-room-server/package.nix
new file mode 100644
index 000000000000..c4fb7053297a
--- /dev/null
+++ b/pkgs/by-name/ed/edumeet-room-server/package.nix
@@ -0,0 +1,98 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  replaceVars,
+  nodejs,
+  yarn-berry_4,
+  makeBinaryWrapper,
+}:
+
+let
+  yarn-berry = yarn-berry_4;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "edumeet-room-server";
+  version = "4.2-20261216-stable"; # nixpkgs-update: no auto update
+
+  src = fetchFromGitHub {
+    owner = "edumeet";
+    repo = "edumeet-room-server";
+    rev = "131824f9621a3c56ec9fa2deb5b8cca7f670f095";
+    hash = "sha256-nOWwdzjfYUrasaAfsuffalSQw992kOzkxGexK+my8yk=";
+  };
+
+  patches = [
+    (replaceVars ./yarn-fix.patch {
+      YARN_LOCKFILE_VERSION_PLACEHOLDER = yarn-berry.lockfileVersion;
+    })
+  ];
+
+  missingHashes = ./missing-hashes.json;
+
+  offlineCache = yarn-berry.fetchYarnBerryDeps {
+    inherit (finalAttrs) src missingHashes patches;
+    hash = "sha256-WQgeWk5CBjFDkB4MjmGwX/KDSa8tFtXh7Sr3UymScWY=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    yarn-berry
+    yarn-berry.yarnBerryConfigHook
+    makeBinaryWrapper
+  ];
+
+  # edumeet-room-server only imports TypeScript types from mediasoup and does not
+  # spawn mediasoup-worker at runtime; skip downloading/building the worker binary.
+  preConfigure = ''
+    export MEDIASOUP_WORKER_BIN=disabled
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    yarn run build
+
+    runHook postBuild
+  '';
+
+  doCheck = true;
+
+  checkPhase = ''
+    runHook preCheck
+
+    # Ignore .yarn/checkouts populated by yarnBerryConfigHook so Jest does not
+    # pick up tests from checked-out git dependencies (e.g. edumeet-common).
+    yarn run test:unit --testPathIgnorePatterns '/\.yarn/'
+
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/lib/edumeet-room-server
+    cp -r dist config package.json $out/lib/edumeet-room-server/
+
+    yarn workspaces focus --production
+    rm -rf node_modules/.bin
+    cp -r node_modules $out/lib/edumeet-room-server/
+
+    makeBinaryWrapper ${lib.getExe nodejs} $out/bin/edumeet-room-server \
+      --add-flags "$out/lib/edumeet-room-server/dist/server.js"
+
+    runHook postInstall
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Room signaling server for eduMEET WebRTC meeting service";
+    homepage = "https://github.com/edumeet/edumeet-room-server";
+    license = lib.licenses.mit;
+    mainProgram = "edumeet-room-server";
+    platforms = lib.platforms.linux;
+    teams = with lib.teams; [ ngi ];
+  };
+})
diff --git a/pkgs/by-name/ed/edumeet-room-server/yarn-fix.patch b/pkgs/by-name/ed/edumeet-room-server/yarn-fix.patch
new file mode 100644
index 000000000000..00f25e6b1c49
--- /dev/null
+++ b/pkgs/by-name/ed/edumeet-room-server/yarn-fix.patch
@@ -0,0 +1,9 @@
+--- a/yarn.lock
++++ b/yarn.lock
+@@ -2,5 +2,5 @@
+ # Manual changes might be lost - proceed with caution!
+ 
+ __metadata:
+-  version: 8
++  version: @YARN_LOCKFILE_VERSION_PLACEHOLDER@
+   cacheKey: 10c0
