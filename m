From: "9bingyin" <realbingyin@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] bun: fix EFTYPE mapping and passthru tests on Linux
Date: Sat, 22 Aug 2026 12:53:59 +0000
Message-ID: <555390.patch.42ea5a48b6e2@nixpkgs.nixlore.dev>
In-Reply-To: <555390@nixpkgs.nixlore.dev>
References: <555390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555390/commits/42ea5a48b6e25c35fba3c59e4cfb3674558a9ff9
X-GitHub-Login: 9bingyin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the target headers' EFTYPE value when available so Bun's Rust
error table agrees with its libuv bindings.

Enable arc_is_unique only for bun_icu in the Rust tests. Use Nix
coreutils in test fixtures and filter cases that depend on upstream
CI services, release toolchains or capabilities outside the sandbox.
Run the spawn tests in both modes with the same UID filter.

Assisted-by: pi (GPT-6.3 Astra)
---
 pkgs/by-name/bu/bun-unwrapped/package.nix | 10 ++++
 pkgs/by-name/bu/bun-unwrapped/tests.nix   | 67 ++++++++++++++++++++---
 2 files changed, 70 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/bu/bun-unwrapped/package.nix b/pkgs/by-name/bu/bun-unwrapped/package.nix
index c3915f765781..e73a78b93f58 100644
--- a/pkgs/by-name/bu/bun-unwrapped/package.nix
+++ b/pkgs/by-name/bu/bun-unwrapped/package.nix
@@ -283,6 +283,16 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   preBuild = ''
+    ${lib.optionalString isLinux ''
+      # Match libuv's C bindings when the target headers define EFTYPE.
+      # Bun's Rust table unconditionally uses libuv's fallback value.
+      eftype=$("$CC" -E -dM -include errno.h -x c /dev/null | awk '$2 == "EFTYPE" { print $3 }')
+      if [ -n "$eftype" ]; then
+        substituteInPlace src/errno/uv.rs \
+          --replace-fail 'UV_EFTYPE: c_int = -4028;' "UV_EFTYPE: c_int = -$eftype;"
+      fi
+    ''}
+
     cp -R "${nodeModules}/." .
     chmod -R u+w node_modules packages/{bun-error,bun-types}/node_modules src/node-fallbacks/node_modules
 
diff --git a/pkgs/by-name/bu/bun-unwrapped/tests.nix b/pkgs/by-name/bu/bun-unwrapped/tests.nix
index 9021c0d7533d..512d8a354d72 100644
--- a/pkgs/by-name/bu/bun-unwrapped/tests.nix
+++ b/pkgs/by-name/bu/bun-unwrapped/tests.nix
@@ -86,6 +86,12 @@ in
       # Rust 1.100's MergeFunctions makes identical weak AOT stubs local on Mach-O.
       export NIX_RUSTFLAGS="$NIX_RUSTFLAGS -Cforce-frame-pointers=yes ${lib.optionalString isDarwin "-Zmerge-functions=disabled"}"
 
+      # Only the tests compile Bun's own ICU on Linux. Rust 1.100 still gates Arc::is_unique.
+      cargoArgs=()
+      ${lib.optionalString isLinux ''
+        cargoArgs+=(-Zprofile-rustflags --config 'profile.dev.package.bun_icu.rustflags=["-Zcrate-attr=feature(arc_is_unique)"]')
+      ''}
+
       # Pool tests share drop counters with thread-local cleanup.
       testArgs=(--test-threads=1)
       ${lib.optionalString isDarwin ''
@@ -95,7 +101,7 @@ in
         testArgs+=(--skip system::a_forked_child_can_use_what_other_threads_were_using)
       ''}
       cargo test --offline --locked --no-fail-fast -Zbuild-std --target ${stdenv.hostPlatform.rust.rustcTarget} \
-        "''${crates[@]/#/-p}" --lib --tests -j"$NIX_BUILD_CORES" -- "''${testArgs[@]}"
+        "''${cargoArgs[@]}" "''${crates[@]/#/-p}" --lib --tests -j"$NIX_BUILD_CORES" -- "''${testArgs[@]}"
 
       runHook postCheck
     '';
@@ -141,6 +147,8 @@ in
         ${lib.optionalString isLinux ''
           export C_INCLUDE_PATH="${lib.getDev stdenv.cc.libc}/include"
           export LIBRARY_PATH="${lib.getLib stdenv.cc.libc}/lib"
+          substituteInPlace test/js/bun/util/open-in-editor-gc.test.ts \
+            --replace-fail /usr/bin/sleep ${lib.getExe' coreutils "sleep"}
         ''}
         ${lib.optionalString isDarwin ''
           # Nix's 64 MiB stack limit exceeds Bun's Mach-O stack. Match a macOS shell.
@@ -169,14 +177,14 @@ in
           --replace-fail '#!/usr/bin/env ' '#!${lib.getExe' coreutils "env"} '
         substituteInPlace test/js/bun/spawn/spawn-renamed-cwd.test.ts \
           --replace-fail /bin/echo ${lib.getExe' coreutils "echo"}
-        substituteInPlace test/js/bun/spawn/spawn-stdout-filereader-gc-uaf.test.ts \
+        substituteInPlace test/js/bun/spawn/spawn-{stdout-filereader-gc-uaf,pidfd-emfile}.test.ts \
           --replace-fail /bin/cat ${lib.getExe' coreutils "cat"}
 
         # --quiet disables the runner's online installs. Its filters are relative to test/.
         flaky=$(awk '/^test\// { sub(/^test\//, ""); print $1 }' test/flaky-tests.txt | paste -sd, -)
         runSuite() {
           node scripts/runner.node.ts --exec-path "$(command -v bun)" --quiet \
-            --exclude="$flaky" --exclude=aot/parallel/ --results-json results.json "$@" || {
+            --exclude="$flaky" --exclude=aot/parallel/ "''${filtered[@]}" --results-json results.json "$@" || {
               node -e 'for (const t of require("./results.json")) if (!t.ok) console.error(t.testPath, t.stdoutPreview)'
               return 1
             }
@@ -210,6 +218,52 @@ in
         # Outside CI the harness uses CC/CXX instead of fixed paths in the Linux CI image.
         (unset CI; runSuite --include=napi/node-napi-tests/)
 
+        ${lib.optionalString isLinux ''
+          # The runner resets HOME to the build user's /build, so the lint
+          # harness rewrites paths like web/build.js to web<home>.js.
+          bun test --expose-internals --only-failures --timeout=180000 test/cli/lint/lint.test.ts
+          filtered+=(--exclude=cli/lint/lint.test.ts)
+
+          # Upstream requires Docker in Linux CI. Keep the local proxy tests.
+          env -u CI bun test test/cli/install/bun-install-proxy.test.ts
+          filtered+=(
+            --exclude=test-docker-build-debian,websocket/autobahn.,install/bun-install-proxy.
+            --exclude=issue/21311.,issue/24850.,issue/26030.,issue/26063.,issue/28632.
+            --exclude=aot/backend/backend-with-a-database.
+          )
+
+          # The sandbox has one mapped user and group, no FUSE mounts or sysfs,
+          # and cannot change process priority or join multicast groups.
+          filtered+=(
+            --exclude=test-child-process-uid-gid.js,test-process-euid-egid.js,test-process-uid-gid.js,test-process-getgroups.js
+            --exclude=cli/run/run-file-on-fuse.,cli/run/glob-on-fuse.
+          )
+          # The waiter-thread case reruns the whole file without forwarding the filter.
+          spawnFilter='throws EPERM for a uid the process cannot set|with BUN_FEATURE_FLAG_FORCE_WAITER_THREAD'
+          runFiltered "$spawnFilter" test/js/bun/spawn/{spawn,spawnSync}.test.ts
+          BUN_FEATURE_FLAG_FORCE_WAITER_THREAD=1 BUN_GARBAGE_COLLECTOR_LEVEL=1 \
+            runFiltered "$spawnFilter" test/js/bun/spawn/spawn.test.ts
+          runFiltered 'setPriority$|shows the setuid, setgid and sticky bits|sends a file whose stat size overstates it' \
+            test/js/node/os/os.test.js test/js/bun/{shell/commands/ls,http/bun-serve-file}.test.ts
+          runFiltered 'addMembership succeeds|adds membership successfully \(IPv6\)' \
+            test/regression/issue/24157.test.ts test/js/node/dgram/node-dgram.test.js
+          runFiltered 'example\.com|adsfa\.asdfasdf\.asdf\.com' test/js/bun/dns/resolve-dns.test.ts
+
+          # Nix uses its own glibc and system ICU, not the release binaries' versions.
+          runFiltered 'objdump -T does not include symbols' test/js/bun/symbols.test.ts
+          ${lib.optionalString (!isMusl) ''
+            runFiltered 'the cases were recorded with this version' test/js/web/intl/intl-golden/intl-golden.test.ts
+          ''}
+
+          # Hardware instruction counts depend on the CPU, kernel and toolchain.
+          filtered+=(--exclude=aot/compiler/sites-and-callees.,aot/compiler/long-async-function.)
+          runFiltered 'instructions of |compile/aot/linear cost' test/aot/compiler/{budgets,linear-cost}.test.ts
+
+          # Rewriting an executable immediately after exit can fail with ETXTBSY.
+          runFiltered 'embedded source map points outside itself|unless part of the payload' \
+            test/bundler/compile-corrupted-embed.test.ts
+        ''}
+
         # The sandbox has loopback only. Darwin also restricts FSEvents and setpriority.
         runSuite --node-tests \
           --include=js/node/test/,js/bun/test/parallel/ \
@@ -335,11 +389,10 @@ in
           test/cli/check/short-cuts-count-what-they-pass.test.ts
 
         # Remaining js/bun/ and js/node/ suites outside Node's ported tree.
-        filtered=()
         runFiltered 'ws-send|loads reflect-metadata before tsyringe|matchers of jest-extended|the fixtures and snapshot files that another runner wrote' \
           test/js/node/async_hooks/AsyncLocalStorage-tracking.test.ts \
           test/js/bun/{resolve/resolve,test/vitest-apis,test/snapshot-tests/snapshots/snapshot}.test.ts
-        runFiltered 'should use cwd from options to search for executables|it accepts stdio passthrough' \
+        runFiltered 'should use cwd from options to search for executables|it accepts stdio passthrough${lib.optionalString isLinux "|spawn with a uid the process cannot set"}' \
           test/js/node/child_process/child_process.test.ts
         runFiltered 'tests should run on node.js|under node a session that is set' \
           test/js/node/{http/node-http-proxy-url,http2/node-http2-client-close,tls/node-tls-connect}.test.ts
@@ -355,13 +408,13 @@ in
         ''}
 
         # No system DNS configuration or services database in the sandbox.
-        runFiltered 'dns.getServers|dns.lookupService' test/js/node/dns/node-dns.test.js
+        runFiltered 'dns.getServers|dns.lookupService${lib.optionalString isLinux "|dns.lookup bad|dns.lookup \\(example.com"}' \
+          test/js/node/dns/node-dns.test.js
 
         # The first group needs npm dependencies from test/bun.lock, the second
         # needs a GUI or credentials in the host keychain.
         runSuite \
           --include=js/bun/,js/node/ --exclude=js/node/test/,js/bun/test/parallel/ \
-          "''${filtered[@]}" \
           --exclude=glob/scan.,http/proxy.,plugin/plugins.,test/expect-label.,test/mock/6874/,test/printing/dom-nodes-jest.,test/spyMatchers. \
           --exclude=util/randomUUIDv5.,util/stringWidth.,util/stripANSI.,util/v8-heap-snapshot.,util/bun-inspect.,vm/happy-dom-vm- \
           --exclude=http/node-http.test.,http/node-http-agent-tls-options.,http/node-http-connect.,http/node-http-with-ws. \
