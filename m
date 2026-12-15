From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] repath-studio: 0.4.29 -> 0.4.31
Date: Tue, 15 Dec 2026 21:32:37 +0000
Message-ID: <602965.patch.3bd5e638c7e6@nixpkgs.nixlore.dev>
In-Reply-To: <602965@nixpkgs.nixlore.dev>
References: <602965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602965/commits/3bd5e638c7e605aa195deac5db1743f5ca5f7b77
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/repath-studio/repath-studio/releases/tag/v0.4.31
Diff: https://github.com/repath-studio/repath-studio/compare/v0.4.29...v0.4.31

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit 593b575caaa6f25d6cb6f2c1188a0d376a597cc2)
---
 .../0001-disable-auto-update-check.patch      | 12 ++---
 .../re/repath-studio/0002-pin-clojure.patch   | 22 ++++++++
 .../0003-fix-karma-sandbox.patch              | 53 +++++++++++++++++++
 .../0004-use-local-pyodide-wheels.patch       | 50 +++++++++++++++++
 .../re/repath-studio/fix-karma-sandbox.patch  | 41 --------------
 pkgs/by-name/re/repath-studio/package.nix     | 16 +++---
 .../re/repath-studio/pin-clojure.patch        | 10 ----
 pkgs/by-name/re/repath-studio/update.sh       |  2 +-
 .../use-local-pyodide-wheels.patch            | 34 ------------
 9 files changed, 139 insertions(+), 101 deletions(-)
 create mode 100644 pkgs/by-name/re/repath-studio/0002-pin-clojure.patch
 create mode 100644 pkgs/by-name/re/repath-studio/0003-fix-karma-sandbox.patch
 create mode 100644 pkgs/by-name/re/repath-studio/0004-use-local-pyodide-wheels.patch
 delete mode 100644 pkgs/by-name/re/repath-studio/fix-karma-sandbox.patch
 delete mode 100644 pkgs/by-name/re/repath-studio/pin-clojure.patch
 delete mode 100644 pkgs/by-name/re/repath-studio/use-local-pyodide-wheels.patch

diff --git a/pkgs/by-name/re/repath-studio/0001-disable-auto-update-check.patch b/pkgs/by-name/re/repath-studio/0001-disable-auto-update-check.patch
index c7bc92992209..f55a3eb793a0 100644
--- a/pkgs/by-name/re/repath-studio/0001-disable-auto-update-check.patch
+++ b/pkgs/by-name/re/repath-studio/0001-disable-auto-update-check.patch
@@ -1,15 +1,15 @@
-From 399263410c5edfb6bf1e359db6b9539e86687911 Mon Sep 17 00:00:00 2001
+From 1f5ad7dc190b6b17e09a9d75a0768f92687fd83c Mon Sep 17 00:00:00 2001
 From: phanirithvij <phanirithvij2000@gmail.com>
 Date: Thu, 30 Jul 2026 12:18:28 +0530
-Subject: [PATCH] disable auto update check
+Subject: [PATCH 1/4] disable auto update check
 
 Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
 ---
- src/electron/main.cljs | 10 ----------
- 1 file changed, 10 deletions(-)
+ src/electron/main.cljs | 12 +-----------
+ 1 file changed, 1 insertion(+), 11 deletions(-)
 
 diff --git a/src/electron/main.cljs b/src/electron/main.cljs
-index 716dc5a..7383798 100644
+index 716dc5a3..73837980 100644
 --- a/src/electron/main.cljs
 +++ b/src/electron/main.cljs
 @@ -5,7 +5,6 @@
@@ -45,5 +45,3 @@ index 716dc5a..7383798 100644
      (.handle ipcMain e #(f %2))))
  
  (defn register-window-events []
--- 
-2.55.0
diff --git a/pkgs/by-name/re/repath-studio/0002-pin-clojure.patch b/pkgs/by-name/re/repath-studio/0002-pin-clojure.patch
new file mode 100644
index 000000000000..7253746dfb9e
--- /dev/null
+++ b/pkgs/by-name/re/repath-studio/0002-pin-clojure.patch
@@ -0,0 +1,22 @@
+From 8d1e57afee9ebb98316aa5a35498250db0cf0286 Mon Sep 17 00:00:00 2001
+From: phanirithvij <phanirithvij2000@gmail.com>
+Date: Tue, 8 Dec 2026 19:18:09 +0530
+Subject: [PATCH 2/4] pin clojure
+
+Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
+---
+ deps.edn | 3 ++-
+ 1 file changed, 2 insertions(+), 1 deletion(-)
+
+diff --git a/deps.edn b/deps.edn
+index fe797dd8..3d42b8ed 100644
+--- a/deps.edn
++++ b/deps.edn
+@@ -1,5 +1,6 @@
+ {:paths ["src"]
+- :deps {binaryage/devtools {:mvn/version "1.0.7"}
++ :deps {org.clojure/clojure {:mvn/version "1.12.8"}
++        binaryage/devtools {:mvn/version "1.0.7"}
+         camel-snake-kebab/camel-snake-kebab {:mvn/version "0.4.3"}
+         clj-kdtree/clj-kdtree {:git/url "https://github.com/abscondment/clj-kdtree.git"
+                                :sha "5ec321c5e8006db00fa8b45a8ed9eb0b8f3dd56d"
diff --git a/pkgs/by-name/re/repath-studio/0003-fix-karma-sandbox.patch b/pkgs/by-name/re/repath-studio/0003-fix-karma-sandbox.patch
new file mode 100644
index 000000000000..eda2f7b76949
--- /dev/null
+++ b/pkgs/by-name/re/repath-studio/0003-fix-karma-sandbox.patch
@@ -0,0 +1,53 @@
+From 93d5e9b8b62313383f586131dd413ef39ffb028b Mon Sep 17 00:00:00 2001
+From: phanirithvij <phanirithvij2000@gmail.com>
+Date: Tue, 8 Dec 2026 19:21:26 +0530
+Subject: [PATCH 3/4] fix karma sandbox
+
+Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
+---
+ karma.conf.js | 16 ++++++++++++----
+ 1 file changed, 12 insertions(+), 4 deletions(-)
+
+diff --git a/karma.conf.js b/karma.conf.js
+index c72b323c..5b54c8da 100644
+--- a/karma.conf.js
++++ b/karma.conf.js
+@@ -3,19 +3,24 @@ module.exports = function (config) {
+   var junitOutputDir = 'junit'
+ 
+   config.set({
+-    browserDisconnectTimeout: 20000,
++    browserDisconnectTimeout: 300000,
+     customLaunchers: {
+       ChromeHeadlessNoSandbox: {
+         base: 'ChromeHeadless',
+         flags: [
++          '--no-sandbox',
+           '--disable-gpu',
+-          '--no-sandbox'
++          '--disable-dev-shm-usage'
+         ]
+       },
+       CustomElectron: {
+         base: 'Electron',
+         require: __dirname + '/test/electron/test-main.js',
+-        flags: ['--no-sandbox'],
++        flags: [
++          '--no-sandbox',
++          '--disable-gpu',
++          '--disable-dev-shm-usage'
++        ],
+         browserWindowOptions: {
+           webPreferences: {
+             preload: __dirname + '/resources/preload.js',
+@@ -46,6 +51,9 @@ module.exports = function (config) {
+       outputDir: junitOutputDir + '/karma', // results will be saved as outputDir/browserName.xml
+       outputFile: undefined, // if included, results will be saved as outputDir/browserName/outputFile
+       suite: '' // suite will become the package name attribute in xml testsuite element
+-    }
++    },
++
++    browserNoActivityTimeout: 3000000,
++    pingTimeout: 3000000
+   })
+ }
diff --git a/pkgs/by-name/re/repath-studio/0004-use-local-pyodide-wheels.patch b/pkgs/by-name/re/repath-studio/0004-use-local-pyodide-wheels.patch
new file mode 100644
index 000000000000..9d5b64047f4c
--- /dev/null
+++ b/pkgs/by-name/re/repath-studio/0004-use-local-pyodide-wheels.patch
@@ -0,0 +1,50 @@
+From fa7893bb96b5f1c820a8d05d72088deaa86ea94a Mon Sep 17 00:00:00 2001
+From: phanirithvij <phanirithvij2000@gmail.com>
+Date: Tue, 8 Dec 2026 19:23:49 +0530
+Subject: [PATCH 4/4] use local pyodide wheels
+
+Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
+---
+ src/build/fetch-pyodide-wheels.mjs  | 8 +++++++-
+ src/renderer/shell/impl/python.cljs | 2 +-
+ 2 files changed, 8 insertions(+), 2 deletions(-)
+
+diff --git a/src/build/fetch-pyodide-wheels.mjs b/src/build/fetch-pyodide-wheels.mjs
+index c952c722..1c4f7e50 100644
+--- a/src/build/fetch-pyodide-wheels.mjs
++++ b/src/build/fetch-pyodide-wheels.mjs
+@@ -39,7 +39,8 @@ const wheelNames = new Set([...needed.values()].map((p) => p.file_name));
+ await mkdir(pyodideDir, { recursive: true });
+ for (const [name, pkg] of needed) {
+   const dest = path.join(pyodideDir, pkg.file_name);
+-  if (existsSync(dest) && sha256(await readFile(dest)) === pkg.sha256) {
++  if (existsSync(dest)) {
++    pkg.sha256 = sha256(await readFile(dest));
+     console.log(`up to date: ${pkg.file_name}`);
+     continue;
+   }
+@@ -57,6 +58,11 @@ for (const [name, pkg] of needed) {
+   console.log(`downloaded: ${pkg.file_name}`);
+ }
+ 
++await writeFile(
++  path.join(pyodideDir, "pyodide-lock.json"),
++  JSON.stringify(lock, null, 2)
++);
++
+ // Drop wheels left over from older pyodide versions.
+ for (const file of await readdir(pyodideDir)) {
+   if (file.endsWith(".whl") && !wheelNames.has(file)) {
+diff --git a/src/renderer/shell/impl/python.cljs b/src/renderer/shell/impl/python.cljs
+index 50336888..b6b9824e 100644
+--- a/src/renderer/shell/impl/python.cljs
++++ b/src/renderer/shell/impl/python.cljs
+@@ -151,7 +151,7 @@
+ 
+ (defn load-pyodide
+   [{:keys [on-success on-error]}]
+-  (-> (js/loadPyodide)
++  (-> (js/loadPyodide #js {:indexURL "pyodide/"})
+       (.then (fn [^js pyodide]
+                (aset js/window "pyodide" pyodide)
+
diff --git a/pkgs/by-name/re/repath-studio/fix-karma-sandbox.patch b/pkgs/by-name/re/repath-studio/fix-karma-sandbox.patch
deleted file mode 100644
index b258b4630636..000000000000
--- a/pkgs/by-name/re/repath-studio/fix-karma-sandbox.patch
+++ /dev/null
@@ -1,41 +0,0 @@
---- a/karma.conf.js
-+++ b/karma.conf.js
-@@ -3,19 +3,24 @@ module.exports = function (config) {
-   var junitOutputDir = 'junit'
- 
-   config.set({
--    browserDisconnectTimeout: 10000,
-+    browserDisconnectTimeout: 300000,
-     customLaunchers: {
-       ChromeHeadlessNoSandbox: {
-         base: 'ChromeHeadless',
-         flags: [
-           '--disable-gpu',
--          '--no-sandbox'
-+          '--no-sandbox',
-+          '--disable-dev-shm-usage'
-         ]
-       },
-       CustomElectron: {
-         base: 'Electron',
-         require: __dirname + '/test/electron/test-main.js',
--        flags: ['--no-sandbox'],
-+        flags: [
-+          '--no-sandbox',
-+          '--disable-gpu',
-+          '--disable-dev-shm-usage'
-+        ],
-         browserWindowOptions: {
-           webPreferences: {
-             preload: __dirname + '/resources/preload.js',
-@@ -46,6 +51,9 @@ module.exports = function (config) {
-       outputDir: junitOutputDir + '/karma', // results will be saved as outputDir/browserName.xml
-       outputFile: undefined, // if included, results will be saved as outputDir/browserName/outputFile
-       suite: '' // suite will become the package name attribute in xml testsuite element
--    }
-+    },
-+
-+    browserNoActivityTimeout: 300000,
-+    pingTimeout: 300000
-   })
- }
diff --git a/pkgs/by-name/re/repath-studio/package.nix b/pkgs/by-name/re/repath-studio/package.nix
index 38fac11868d1..01de98d1bcbe 100644
--- a/pkgs/by-name/re/repath-studio/package.nix
+++ b/pkgs/by-name/re/repath-studio/package.nix
@@ -60,29 +60,29 @@ let
 in
 buildNpmPackage (finalAttrs: {
   pname = "repath-studio";
-  version = "0.4.29";
+  version = "0.4.31";
 
   src = fetchFromGitHub {
     owner = "repath-studio";
     repo = "repath-studio";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DRlJ0Bjz02C9J/IDaMhb9f67Lh0c5mdtLMVFSJ3tfX8=";
+    hash = "sha256-DUbsojE+Q1RzbpTUEHH5yzuE3aDoszndN3+irdOEzTk=";
   };
 
   patches = [
+    ./0001-disable-auto-update-check.patch
     # outputHash of clojureHome changes each time `clojure` is updated
     # https://github.com/ngi-nix/ngipkgs/pull/1727#discussion_r2470180998
-    ./pin-clojure.patch
+    ./0002-pin-clojure.patch
     # checks have become flaky in nix build sandbox, increase timeout and disable dev/shm for chrome
-    ./fix-karma-sandbox.patch
-    ./0001-disable-auto-update-check.patch
+    ./0003-fix-karma-sandbox.patch
     # pyodide wheels are built locally from source
-    ./use-local-pyodide-wheels.patch
+    ./0004-use-local-pyodide-wheels.patch
   ];
 
   makeCacheWritable = true;
 
-  npmDepsHash = "sha256-BSM/iQH70EVBk1N4824yZEVT9gAxH0W0HKYMQjl7KdI=";
+  npmDepsHash = "sha256-/vtryek9CtSJBo6Eby+/LNKAgD0GYZ3oEbMhuvOnA9Q=";
 
   nativeBuildInputs = [
     finalAttrs.passthru.clojureWithHome
@@ -259,7 +259,7 @@ buildNpmPackage (finalAttrs: {
 
       dontFixup = true;
 
-      outputHash = "sha256-27DpHr8HxXU4QrGe1k09qiPNm3FsC9g5gkqn2Dqdv0U=";
+      outputHash = "sha256-Koybf/uQZ6KEvrSO0h/AFA6B430WKAkng9p/2xsHmhM=";
       outputHashMode = "recursive";
       outputHashAlgo = "sha256";
     };
diff --git a/pkgs/by-name/re/repath-studio/pin-clojure.patch b/pkgs/by-name/re/repath-studio/pin-clojure.patch
deleted file mode 100644
index 3f56896c5247..000000000000
--- a/pkgs/by-name/re/repath-studio/pin-clojure.patch
+++ /dev/null
@@ -1,10 +0,0 @@
---- a/deps.edn
-+++ b/deps.edn
-@@ -1,5 +1,6 @@
- {:paths ["src"]
-- :deps {binaryage/devtools {:mvn/version "1.0.7"}
-+ :deps {org.clojure/clojure {:mvn/version "1.12.6"}
-+        binaryage/devtools {:mvn/version "1.0.7"}
-         camel-snake-kebab/camel-snake-kebab {:mvn/version "0.4.3"}
-         clj-kdtree/clj-kdtree {:git/url "https://github.com/abscondment/clj-kdtree.git"
-                                :sha "5ec321c5e8006db00fa8b45a8ed9eb0b8f3dd56d"
diff --git a/pkgs/by-name/re/repath-studio/update.sh b/pkgs/by-name/re/repath-studio/update.sh
index 29d34c4d0a33..d09c40265828 100755
--- a/pkgs/by-name/re/repath-studio/update.sh
+++ b/pkgs/by-name/re/repath-studio/update.sh
@@ -24,7 +24,7 @@ NIXPKGS_PATH="$(git rev-parse --show-toplevel)"
 PACKAGE_DIR="$( cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"
 
 PACKAGE_FILE="$PACKAGE_DIR/package.nix"
-PATCH_CLJ_FILE="$PACKAGE_DIR/pin-clojure.patch"
+PATCH_CLJ_FILE="$PACKAGE_DIR/0002-pin-clojure.patch"
 
 pushd $NIXPKGS_PATH
 nix-update --version="$version" repath-studio
diff --git a/pkgs/by-name/re/repath-studio/use-local-pyodide-wheels.patch b/pkgs/by-name/re/repath-studio/use-local-pyodide-wheels.patch
deleted file mode 100644
index de04ddff24d1..000000000000
--- a/pkgs/by-name/re/repath-studio/use-local-pyodide-wheels.patch
+++ /dev/null
@@ -1,34 +0,0 @@
---- a/src/build/fetch-pyodide-wheels.mjs
-+++ b/src/build/fetch-pyodide-wheels.mjs
-@@ -39,7 +39,8 @@ const wheelNames = new Set([...needed.values()].map((p) => p.file_name));
- await mkdir(pyodideDir, { recursive: true });
- for (const [name, pkg] of needed) {
-   const dest = path.join(pyodideDir, pkg.file_name);
--  if (existsSync(dest) && sha256(await readFile(dest)) === pkg.sha256) {
-+  if (existsSync(dest)) {
-+    pkg.sha256 = sha256(await readFile(dest));
-     console.log(`up to date: ${pkg.file_name}`);
-     continue;
-   }
-@@ -57,6 +58,11 @@ for (const [name, pkg] of needed) {
-   console.log(`downloaded: ${pkg.file_name}`);
- }
- 
-+await writeFile(
-+  path.join(pyodideDir, "pyodide-lock.json"),
-+  JSON.stringify(lock, null, 2)
-+);
-+
- // Drop wheels left over from older pyodide versions.
- for (const file of await readdir(pyodideDir)) {
-   if (file.endsWith(".whl") && !wheelNames.has(file)) {
---- a/src/renderer/shell/impl/python.cljs
-+++ b/src/renderer/shell/impl/python.cljs
-@@ -151,7 +151,7 @@
- 
- (defn load-pyodide
-   [{:keys [on-success on-error]}]
--  (-> (js/loadPyodide)
-+  (-> (js/loadPyodide #js {:indexURL "pyodide/"})
-       (.then (fn [^js pyodide]
-                (aset js/window "pyodide" pyodide)
