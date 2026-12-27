From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.11] redisinsight: 3.6.0 -> 3.12.0
Date: Sun, 27 Dec 2026 05:50:02 +0000
Message-ID: <607922.c8113215311@nixpkgs.nixlore.dev>
In-Reply-To: <607922@nixpkgs.nixlore.dev>
References: <607922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607922#issuecomment-8113215311
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#607922](https://github.com/NixOS/nixpkgs/pull/607922)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52063765787/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 2345f3baa694d0ce6d1c24129875d107449b1a9f → 2345f3baa694d0ce6d1c24129875d107449b1a9f\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base 2345f3baa694d0ce6d1c24129875d107449b1a9f --head 2345f3baa694d0ce6d1c24129875d107449b1a9f --patch /dev/stdin <<'PATCH'
diff --git a/pkgs/by-name/re/redisinsight/package.nix b/pkgs/by-name/re/redisinsight/package.nix
index 106dd7f82a5a6a3100d8d00f05d1b3335269f2fb..45378bf3c44674dfebc587fe66214f27df167e97 100644
--- a/pkgs/by-name/re/redisinsight/package.nix
+++ b/pkgs/by-name/re/redisinsight/package.nix
@@ -1,63 +1,54 @@
 {
   lib,
   stdenv,
-
-  fetchFromGitHub,
-  fetchYarnDeps,
-  makeDesktopItem,
-
   copyDesktopItems,
   dart-sass,
+  electron_43,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  libsecret,
+  makeDesktopItem,
   makeWrapper,
+  nix-update-script,
   nodejs-slim_24,
+  node-gyp,
+  npmHooks,
   pkg-config,
-  yarnConfigHook,
-
-  electron_41,
-  libsecret,
-  sqlite,
 }:
 
 let
-  electron = electron_41;
+  electron = electron_43;
   nodejs = nodejs-slim_24;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "redisinsight";
-  version = "3.6.0";
+  version = "3.12.0";
 
   src = fetchFromGitHub {
     owner = "redis";
     repo = "RedisInsight";
-    rev = finalAttrs.version;
-    hash = "sha256-YnBy++KshDVNw3p1gf7gHydQyyh03fkSULhnZsqZMxs=";
+    tag = finalAttrs.version;
+    hash = "sha256-Nf5tlVjyuPmAPms7HVKcklCgeDDtXSuEGF3lx82IJd0=";
   };
 
-  patches = [
-    # the `file:` specifier doesn't seem to be supported with fetchYarnDeps
-    # upstream uses it to point the cpu-features dependency to a stub package
-    # so it's safe to remove
-    ./remove-cpu-features.patch
-  ];
-
-  baseOfflineCache = fetchYarnDeps {
+  npmDeps = fetchNpmDeps {
     name = "redisinsight-${finalAttrs.version}-base-offline-cache";
-    inherit (finalAttrs) src patches;
-    hash = "sha256-lfCasq3C0jD4wNpguxSOxwrR0Sx3ZfwK95Ib31TShSQ=";
+    inherit (finalAttrs) src;
+    hash = "sha256-vsMjiwI3cxf5y+VPotGrv5/osUdTLa+VKmwLaemJFsE=";
   };
 
-  innerOfflineCache = fetchYarnDeps {
+  innerOfflineCache = fetchNpmDeps {
     name = "redisinsight-${finalAttrs.version}-inner-offline-cache";
-    inherit (finalAttrs) src patches;
+    inherit (finalAttrs) src;
     postPatch = "cd redisinsight";
-    hash = "sha256-vdBSquVsIeMh5eZMRxYdVz3iuhM27RgEtI6FZqjCP74=";
+    hash = "sha256-7odaUAKwfZ6c23qEYhP7uyJLci/eBNJZPONGFKP7lXU=";
   };
 
-  apiOfflineCache = fetchYarnDeps {
+  apiOfflineCache = fetchNpmDeps {
     name = "redisinsight-${finalAttrs.version}-api-offline-cache";
-    inherit (finalAttrs) src patches;
+    inherit (finalAttrs) src;
     postPatch = "cd redisinsight/api";
-    hash = "sha256-8u4igcegknwydNsVLcPv6E5/uwQJpwNWhIpCujfoXqk=";
+    hash = "sha256-/SHJg2+O02hm7IjyvxwjyHgBpT0bvV9kLU8wQGxkRQs=";
   };
 
   nativeBuildInputs = [
@@ -66,15 +57,17 @@ stdenv.mkDerivation (finalAttrs: {
     nodejs
     nodejs.npm
     (nodejs.python.withPackages (ps: [ ps.setuptools ]))
+    node-gyp
+    npmHooks.npmConfigHook
     pkg-config
-    yarnConfigHook
   ];
 
   buildInputs = [
-    sqlite # for `sqlite3` node module
     libsecret # for `keytar` node module
   ];
 
+  makeCacheWritable = true;
+
   postPatch = ''
     substituteInPlace redisinsight/api/config/default.ts \
       --replace-fail "process['resourcesPath']" "\"$out/share/redisinsight\""
@@ -83,28 +76,21 @@ stdenv.mkDerivation (finalAttrs: {
     rm -r resources/app
   '';
 
-  # will run yarnConfigHook manually later
-  dontYarnInstallDeps = true;
-
   configurePhase = ''
     runHook preConfigure
 
-    yarnOfflineCache="$baseOfflineCache" yarnConfigHook
+    rm -r "$npm_config_cache"
     cd redisinsight
-    yarnOfflineCache="$innerOfflineCache" yarnConfigHook
-    cd api
-    yarnOfflineCache="$apiOfflineCache" yarnConfigHook
-    cd ../..
+    npmDeps="$innerOfflineCache" npmConfigHook
+    npm run postinstall
 
-    export npm_config_nodedir=${electron.headers}
-    export npm_config_sqlite=${lib.getDev sqlite}
-    export ELECTRON_SKIP_BINARY_DOWNLOAD=1
-    npm rebuild --verbose --no-progress
-    cd redisinsight
-    npm rebuild --verbose --no-progress
-    export npm_config_nodedir=${nodejs}
+    rm -r node_modules/better-sqlite3/prebuilds
+    (cd node_modules/better-sqlite3 && node-gyp rebuild)
+
+    rm -r "$npm_config_cache"
     cd api
-    npm rebuild --verbose --no-progress
+    npmDeps="$apiOfflineCache" npmConfigHook
+    npm run postinstall
     cd ../..
 
     runHook postConfigure
@@ -117,8 +103,7 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace node_modules/sass/dist/lib/src/compiler-path.js \
       --replace-fail 'compilerCommand = (() => {' 'compilerCommand = (() => { return ["${lib.getExe dart-sass}"];'
 
-    yarn --cwd redisinsight/api generate:api-client
-    yarn --offline build:prod
+    npm run --offline build:prod
 
     # TODO: Generate defaults. Currently broken because it requires network access.
     # yarn --offline --cwd=redisinsight/api build:defaults
@@ -127,7 +112,7 @@ stdenv.mkDerivation (finalAttrs: {
     cp -r ${electron.dist} electron-dist
     chmod -R u+w electron-dist
 
-    yarn --offline electron-builder \
+    npm exec electron-builder -- \
       --dir \
       -c.electronDist=electron-dist \
       -c.electronVersion=${electron.version} \
@@ -172,9 +157,19 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--custom-dep"
+      "innerOfflineCache"
+      "--custom-dep"
+      "apiOfflineCache"
+    ];
+  };
+
   meta = {
     description = "Developer GUI for Redis";
-    homepage = "https://github.com/redis/RedisInsight";
+    downloadPage = "https://github.com/redis/RedisInsight";
+    homepage = "https://redis.io/insight";
     license = lib.licenses.sspl;
     maintainers = with lib.maintainers; [
       tomasajt
diff --git a/pkgs/by-name/re/redisinsight/remove-cpu-features.patch b/pkgs/by-name/re/redisinsight/remove-cpu-features.patch
deleted file mode 100644
index 59fddffd099e340898978128d59e6157e966255c..0000000000000000000000000000000000000000
--- a/pkgs/by-name/re/redisinsight/remove-cpu-features.patch
+++ /dev/null
@@ -1,70 +0,0 @@
-diff --git a/redisinsight/api/package.json b/redisinsight/api/package.json
-index 825b18a59..034bb9491 100644
---- a/redisinsight/api/package.json
-+++ b/redisinsight/api/package.json
-@@ -44,7 +44,6 @@
-     "jest/**/micromatch": "^4.0.8",
-     "mocha/minimatch": "^3.0.5",
-     "**/semver": "^7.5.2",
--    "**/cpu-features": "file:./stubs/cpu-features",
-     "**/cross-spawn": "^7.0.5",
-     "**/redis-parser": "3.0.0",
-     "winston-daily-rotate-file/**/file-stream-rotator": "^1.0.0",
-diff --git a/redisinsight/api/yarn.lock b/redisinsight/api/yarn.lock
-index dfdb57365..7aef4106b 100644
---- a/redisinsight/api/yarn.lock
-+++ b/redisinsight/api/yarn.lock
-@@ -3080,9 +3080,6 @@ cosmiconfig@^8.2.0:
-     parse-json "^5.2.0"
-     path-type "^4.0.0"
- 
--"cpu-features@file:./stubs/cpu-features", cpu-features@~0.0.9:
--  version "1.0.0"
--
- create-jest@^29.7.0:
-   version "29.7.0"
-   resolved "https://registry.yarnpkg.com/create-jest/-/create-jest-29.7.0.tgz#a355c5b3cb1e1af02ba177fe7afd7feee49a5320"
-@@ -6945,7 +6942,6 @@ ssh2@^1.15.0:
-     asn1 "^0.2.6"
-     bcrypt-pbkdf "^1.0.2"
-   optionalDependencies:
--    cpu-features "~0.0.9"
-     nan "^2.18.0"
- 
- stack-trace@0.0.x:
-diff --git a/redisinsight/package.json b/redisinsight/package.json
-index c7d8a7f89..d0c06916c 100644
---- a/redisinsight/package.json
-+++ b/redisinsight/package.json
-@@ -15,8 +15,7 @@
-     "postinstall": "npx patch-package"
-   },
-   "resolutions": {
--    "**/semver": "^7.5.2",
--    "**/cpu-features": "file:./api/stubs/cpu-features"
-+    "**/semver": "^7.5.2"
-   },
-   "dependencies": {
-     "better-sqlite3": "^12.8.0",
-diff --git a/redisinsight/yarn.lock b/redisinsight/yarn.lock
-index 1d164a2e6..b239a21eb 100644
---- a/redisinsight/yarn.lock
-+++ b/redisinsight/yarn.lock
-@@ -58,9 +58,6 @@ chownr@^1.1.1:
-   resolved "https://registry.yarnpkg.com/chownr/-/chownr-1.1.4.tgz#6fc9d7b42d32a583596337666e7d08084da2cc6b"
-   integrity sha512-jJ0bqzaylmJtVnNgzTeSOs8DPavpbYgEr/b0YL8/2GO3xJEhInFmhKMUnEJQjZumK7KXGFhUy89PrsJWlakBVg==
- 
--"cpu-features@file:./api/stubs/cpu-features", cpu-features@~0.0.10:
--  version "1.0.0"
--
- decompress-response@^6.0.0:
-   version "6.0.0"
-   resolved "https://registry.yarnpkg.com/decompress-response/-/decompress-response-6.0.0.tgz#ca387612ddb7e104bd16d85aab00d5ecf09c66fc"
-@@ -281,7 +278,6 @@ ssh2@^1.15.0:
-     asn1 "^0.2.6"
-     bcrypt-pbkdf "^1.0.2"
-   optionalDependencies:
--    cpu-features "~0.0.10"
-     nan "^2.20.0"
- 
- string_decoder@^1.1.1:
PATCH
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

---
### `aarch64-linux`

⏩ → ✅ · 1 package
- `redisinsight`

---

---
### `x86_64-linux`

⏩ → ✅ · 1 package
- `redisinsight`
