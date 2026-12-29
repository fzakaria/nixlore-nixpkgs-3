From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fx-cast-bridge: unpin nodejs, modernize
Date: Tue, 29 Dec 2026 17:14:38 +0000
Message-ID: <609022.patch.b4f1fabc7a09@nixpkgs.nixlore.dev>
In-Reply-To: <609022@nixpkgs.nixlore.dev>
References: <609022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609022/commits/b4f1fabc7a09d8564b1d2455a4a231654a18f216
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Big cleanup of this package. Fixes in no real order:

* unpin nodejs from 22, Tracking: #581880
* `rec` -> `finalAttrs`
* Allow using `npmInstallHook` instead of an overcomplicated
`installPhase`, by way of a custom patch that adds a few things to the
package's `package.json` and one fix to
`package-lock.json`(tiny-typed-emitter was in `devDependencies`, needed
to be moved to standard `dependencies` as it's used at runtime
* Ensure we rebuild the `dns_sd` node-gyp module, and use `node-gyp`
from nixpkgs instead of pulling in python explicitly, as that's a bit
cleaner
* Adds support for aarch64-darwin and aarch64-linux, builds fine on
darwin but I don't have access to an arm64 linux machine to build/test
on. I have not tested the darwin binary but it builds against system
`dns_sd.h` so I assume it works, testers welcome though. Upstream's
latest commit as of writing is adding aarch64-linux support which is why
I added it.
* tested on x86_64-linux and works fine, including device discovery
which was the main worry since that's a native module and thus more
prone to breakage.
---
 .../fx/fx-cast-bridge/fix-install.patch       | 119 ++++++++++++++++++
 pkgs/by-name/fx/fx-cast-bridge/package.nix    |  64 ++++------
 2 files changed, 144 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/by-name/fx/fx-cast-bridge/fix-install.patch

diff --git a/pkgs/by-name/fx/fx-cast-bridge/fix-install.patch b/pkgs/by-name/fx/fx-cast-bridge/fix-install.patch
new file mode 100644
index 000000000000..2a286da30621
--- /dev/null
+++ b/pkgs/by-name/fx/fx-cast-bridge/fix-install.patch
@@ -0,0 +1,119 @@
+diff --git i/bin/build.js w/bin/build.js
+index a30030a..f2681d2 100644
+--- i/bin/build.js
++++ w/bin/build.js
+@@ -188,7 +188,7 @@ NODE_PATH="${modulesDir}" node $(dirname $0)/src/main.js --__name $(basename $0)
+             }
+         }
+ 
+-        manifest.path = path.join(paths.DIST_PATH, path.basename(launcherPath));
++        manifest.path = process.env.NIX_BIN_PATH;
+ 
+         // Copy native binding into build/Release so bindings() finds it
+         fs.copySync(
+diff --git i/package-lock.json w/package-lock.json
+index 036f023..bd02d48 100644
+--- i/package-lock.json
++++ w/package-lock.json
+@@ -1,9 +1,12 @@
+ {
+-    "name": "bridge",
++    "name": "fx_cast_bridge",
++    "version": "1.0.0",
+     "lockfileVersion": 2,
+     "requires": true,
+     "packages": {
+         "": {
++            "name": "fx_cast_bridge",
++            "version": "1.0.0",
+             "hasInstallScript": true,
+             "dependencies": {
+                 "bindings": "^1.5.0",
+@@ -15,10 +18,14 @@
+                 "mime-types": "^2.1.35",
+                 "node-addon-api": "^8.0.0",
+                 "node-fetch": "^3.2.10",
++                "tiny-typed-emitter": "^2.1.0",
+                 "tweetnacl": "^1.0.3",
+                 "ws": "^8.5.0",
+                 "yargs": "^17.5.1"
+             },
++            "bin": {
++                "fx_cast_bridge": "dist/bridge/src/main.js"
++            },
+             "devDependencies": {
+                 "@types/mime-types": "^2.1.1",
+                 "@types/minimist": "^1.2.2",
+@@ -29,18 +36,9 @@
+                 "@yao-pkg/pkg": "^6.14.1",
+                 "fs-extra": "^10.1.0",
+                 "mustache": "^4.2.0",
+-                "tiny-typed-emitter": "^2.1.0",
+                 "typescript": "^5.7.0"
+             }
+         },
+-        "dns_sd": {
+-            "version": "1.0.0",
+-            "extraneous": true,
+-            "hasInstallScript": true,
+-            "dependencies": {
+-                "node-addon-api": "^8.0.0"
+-            }
+-        },
+         "node_modules/@babel/code-frame": {
+             "version": "7.29.0",
+             "resolved": "https://registry.npmjs.org/@babel/code-frame/-/code-frame-7.29.0.tgz",
+@@ -2449,8 +2447,7 @@
+         "node_modules/tiny-typed-emitter": {
+             "version": "2.1.0",
+             "resolved": "https://registry.npmjs.org/tiny-typed-emitter/-/tiny-typed-emitter-2.1.0.tgz",
+-            "integrity": "sha512-qVtvMxeXbVej0cQWKqVSSAHmKZEHAvxdF8HEUBFWts8h+xEo5m/lEiPakuyZ3BnCBjOD8i24kzNOiOLLgsSxhA==",
+-            "dev": true
++            "integrity": "sha512-qVtvMxeXbVej0cQWKqVSSAHmKZEHAvxdF8HEUBFWts8h+xEo5m/lEiPakuyZ3BnCBjOD8i24kzNOiOLLgsSxhA=="
+         },
+         "node_modules/tinyglobby": {
+             "version": "0.2.15",
+@@ -4373,8 +4370,7 @@
+         "tiny-typed-emitter": {
+             "version": "2.1.0",
+             "resolved": "https://registry.npmjs.org/tiny-typed-emitter/-/tiny-typed-emitter-2.1.0.tgz",
+-            "integrity": "sha512-qVtvMxeXbVej0cQWKqVSSAHmKZEHAvxdF8HEUBFWts8h+xEo5m/lEiPakuyZ3BnCBjOD8i24kzNOiOLLgsSxhA==",
+-            "dev": true
++            "integrity": "sha512-qVtvMxeXbVej0cQWKqVSSAHmKZEHAvxdF8HEUBFWts8h+xEo5m/lEiPakuyZ3BnCBjOD8i24kzNOiOLLgsSxhA=="
+         },
+         "tinyglobby": {
+             "version": "0.2.15",
+diff --git i/package.json w/package.json
+index 9a4b387..2e81624 100644
+--- i/package.json
++++ w/package.json
+@@ -1,4 +1,13 @@
+ {
++    "name": "fx_cast_bridge",
++    "version": "1.0.0",
++    "bin": {
++        "fx_cast_bridge": "dist/bridge/src/main.js"
++    },
++    "files": [
++        "dist/bridge",
++        "dist/build"
++    ],
+     "type": "module",
+     "scripts": {
+         "build": "node bin/build.js",
+@@ -17,6 +26,7 @@
+         "mime-types": "^2.1.35",
+         "node-addon-api": "^8.0.0",
+         "node-fetch": "^3.2.10",
++        "tiny-typed-emitter": "^2.1.0",
+         "tweetnacl": "^1.0.3",
+         "ws": "^8.5.0",
+         "yargs": "^17.5.1"
+@@ -31,7 +41,6 @@
+         "fs-extra": "^10.1.0",
+         "mustache": "^4.2.0",
+         "@yao-pkg/pkg": "^6.14.1",
+-        "tiny-typed-emitter": "^2.1.0",
+         "typescript": "^5.7.0"
+     }
+ }
diff --git a/pkgs/by-name/fx/fx-cast-bridge/package.nix b/pkgs/by-name/fx/fx-cast-bridge/package.nix
index 1acb35b25238..6f7180066d89 100644
--- a/pkgs/by-name/fx/fx-cast-bridge/package.nix
+++ b/pkgs/by-name/fx/fx-cast-bridge/package.nix
@@ -3,67 +3,53 @@
   buildNpmPackage,
   fetchFromGitHub,
   avahi-compat,
-  nodejs_22,
-  python3,
+  node-gyp,
   stdenv,
+  nix-update-script,
+  nodejs,
 }:
 
-buildNpmPackage rec {
+buildNpmPackage (finalAttrs: {
   pname = "fx-cast-bridge";
-  version = "0.3.1";
-
-  nodejs = nodejs_22;
+  version = "0.3.1-unstable-2026-10-29";
 
   src = fetchFromGitHub {
     owner = "hensm";
     repo = "fx_cast";
-    rev = "v${version}";
-    hash = "sha256-hB4NVJW2exHoKsMp0CKzHerYgj8aR77rV+ZsCoWA1Dg=";
+    rev = "d5cee65cc5776fd79a2fefb743fe94e1977b0932";
+    hash = "sha256-lIEllkxt9FaiTxfVzHV0k6Oszhd4D4ZyD6KaiwCElK8=";
   };
 
-  sourceRoot = "${src.name}/app";
+  sourceRoot = "${finalAttrs.src.name}/bridge";
 
   patches = [
-    # to support later versions of nodejs
-    # generated by running `npm update nan --ignore-scripts` in the ./app dir
-    ./bump-nan.patch
+    ./fix-install.patch
   ];
 
-  npmDepsHash = "sha256-23EZC9v4ODu3k+O9NDVhOdGJ/FfaiTVWtTrK8liAevk=";
-
-  nativeBuildInputs = [ python3 ];
-  buildInputs = [ avahi-compat ];
-
   postPatch = ''
     substituteInPlace bin/lib/paths.js \
       --replace-fail "../../../" "../../"
   '';
 
-  dontNpmInstall = true;
-  installPhase = ''
-    runHook preInstall
+  npmDepsHash = "sha256-ZrXrZJghmnjAI2+W7WA0CEtTj50/6rHPXhYXf533efo=";
 
-    mkdir -p $out/{bin,lib/mozilla/native-messaging-hosts}
+  env.NIX_BIN_PATH = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";
 
-    substituteInPlace dist/app/fx_cast_bridge.json \
-      --replace-fail "$(realpath dist/app/fx_cast_bridge.sh)" "$out/bin/fx_cast_bridge"
-    mv dist/app/fx_cast_bridge.json $out/lib/mozilla/native-messaging-hosts
+  nativeBuildInputs = [ node-gyp ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ avahi-compat ];
 
-    rm dist/app/fx_cast_bridge.sh
-    mv dist/app $out/lib/fx_cast_bridge
-    mv node_modules $out/lib/fx_cast_bridge/node_modules
-
-    echo "#! /bin/sh
-    NODE_PATH=\"$out/lib/node_modules\" \\
-      exec ${nodejs}/bin/node \\
-      $out/lib/fx_cast_bridge/src/main.js \\
-      --_name fx_cast_bridge \"\$@\"
-    " >$out/bin/fx_cast_bridge
-    chmod +x $out/bin/fx_cast_bridge
+  # Force rebuilding the dns_sd module against nixpkgs' avahi-compat
+  preBuild = ''
+    npm run install -- --node-version=${lib.versions.major nodejs.version}
+  '';
 
-    runHook postInstall
+  postInstall = ''
+    mkdir -p $out/lib/mozilla/native-messaging-hosts
+    mv dist/bridge/fx_cast_bridge.json $out/lib/mozilla/native-messaging-hosts
   '';
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
   meta = {
     description = "Implementation of the Chrome Sender API (Chromecast) within Firefox";
     homepage = "https://hensm.github.io/fx_cast/";
@@ -71,9 +57,9 @@ buildNpmPackage rec {
     maintainers = with lib.maintainers; [ bot-wxt1221 ];
     platforms = [
       "x86_64-linux"
+      "aarch64-linux"
       "aarch64-darwin"
-    ]; # aarch64-linux wasn't support in upstream according to README
-    broken = stdenv.hostPlatform.isDarwin;
+    ];
     mainProgram = "fx_cast_bridge";
   };
-}
+})
