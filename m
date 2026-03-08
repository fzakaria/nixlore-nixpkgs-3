From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] dotnet-sdk: expose and test withWorkloads
Date: Sun, 08 Mar 2026 21:25:33 +0000
Message-ID: <498033.patch.0c7f44e62d74@nixpkgs.nixlore.dev>
In-Reply-To: <498033@nixpkgs.nixlore.dev>
References: <498033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498033/commits/0c7f44e62d7416ffea627c27a58515179eca776d
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/dotnet.section.md    |  56 ++++++++
 doc/redirects.json                            |   3 +
 pkgs/development/compilers/dotnet/default.nix |   2 +
 .../compilers/dotnet/tests/default.nix        | 120 ++++++++++++++++++
 .../compilers/dotnet/tests/wasm/Program.cs    |   1 +
 .../compilers/dotnet/tests/wasm/main.mjs      |   2 +
 .../compilers/dotnet/tests/wasm/test.csproj   |   8 ++
 pkgs/development/compilers/dotnet/update.sh   |  10 ++
 pkgs/development/compilers/dotnet/wrapper.nix |  40 +++++-
 9 files changed, 241 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/compilers/dotnet/tests/default.nix
 create mode 100644 pkgs/development/compilers/dotnet/tests/wasm/Program.cs
 create mode 100644 pkgs/development/compilers/dotnet/tests/wasm/main.mjs
 create mode 100644 pkgs/development/compilers/dotnet/tests/wasm/test.csproj

diff --git a/doc/languages-frameworks/dotnet.section.md b/doc/languages-frameworks/dotnet.section.md
index abd08b98b95c..0f8722d048e6 100644
--- a/doc/languages-frameworks/dotnet.section.md
+++ b/doc/languages-frameworks/dotnet.section.md
@@ -87,6 +87,62 @@ Download .NET:
   https://aka.ms/dotnet/download
 ```
 
+### SDK workloads {#dotnet-sdk-workloads}
+
+Workloads are optional SDK components for specific development targets.
+`withWorkloads` supports the .NET 10 and 11 SDKs.
+Use `withWorkloads` to install workload packages through Nix:
+
+```nix
+with import <nixpkgs> { };
+
+mkShell {
+  packages = [
+    (dotnetCorePackages.sdk_10_0.withWorkloads [ "wasm-tools" ])
+  ];
+}
+```
+
+The available workloads depend on the SDK's bundled manifests, which describe workload packages and their versions.
+Availability can differ between SDK releases and platforms.
+For example, the .NET 10 SDK does not bundle an Aspire workload.
+
+If you need several SDKs, apply `withWorkloads` before combining them:
+
+```nix
+with import <nixpkgs> { };
+
+dotnetCorePackages.combinePackages [
+  (dotnetCorePackages.sdk_10_0.withWorkloads [ "wasm-tools" ])
+  (dotnetCorePackages.sdk_11_0.withWorkloads [ "wasm-tools" ])
+]
+```
+
+A `global.json` file selects the SDK for each project.
+The Nix store is read-only.
+Change the Nix expression instead of running `dotnet workload install`, `update`, or `restore` to modify this SDK.
+Workload template discovery is not supported by `withWorkloads`.
+
+The workload generator uses the SDK's resolver to select manifest versions.
+SDK variants of the same major/minor release must have compatible manifests before they can share generated data.
+If their manifests differ or a required NuGet package is unavailable, generation fails and preserves the existing workload data.
+
+From the root of a Nixpkgs checkout, regenerate workload data with:
+
+```sh
+./pkgs/development/compilers/dotnet/update-workloads.sh
+```
+
+To regenerate specific releases, pass their major/minor versions:
+
+```sh
+./pkgs/development/compilers/dotnet/update-workloads.sh 10.0 11.0
+```
+
+The SDK update script also runs workload generation after updating the binary and source release metadata.
+Workload generation stages all requested files before replacing existing data.
+A failure in this stage does not undo changes that the SDK release updater already made.
+
 ## dotnet-sdk vs dotnetCorePackages.sdk {#dotnet-sdk-vs-dotnetcorepackages.sdk}
 
 The `dotnetCorePackages.sdk_X_Y` is preferred over the old dotnet-sdk as both major and minor version are very important for a dotnet environment. If a given minor version isn't present (or was changed), then this will likely break your ability to build a project.
diff --git a/doc/redirects.json b/doc/redirects.json
index 84a24e4d9aae..6a7e921bd7f8 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -114,6 +114,9 @@
   "dev-environments": [
     "index.html#dev-environments"
   ],
+  "dotnet-sdk-workloads": [
+    "index.html#dotnet-sdk-workloads"
+  ],
   "ex-build-helpers-extendMkDerivation": [
     "index.html#ex-build-helpers-extendMkDerivation"
   ],
diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
index fda1f9b4f654..25009a5aabcf 100644
--- a/pkgs/development/compilers/dotnet/default.nix
+++ b/pkgs/development/compilers/dotnet/default.nix
@@ -66,6 +66,8 @@ makeScopeWithSplicing' {
 
         combinePackages = attrs: callPackage (import ./combine-packages.nix attrs) { };
 
+        withWorkloads = sdk: workloadIds: callPackage (import ./with-workloads.nix sdk workloadIds) { };
+
         patchNupkgs = buildPackages.callPackage ./patch-nupkgs.nix { };
         nugetPackageHook = callPackage ./nuget-package-hook.nix { };
         autoPatchcilHook = callPackage ../../../build-support/dotnet/auto-patchcil-hook { };
diff --git a/pkgs/development/compilers/dotnet/tests/default.nix b/pkgs/development/compilers/dotnet/tests/default.nix
new file mode 100644
index 000000000000..4b4f2f404ce8
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/tests/default.nix
@@ -0,0 +1,120 @@
+{
+  lib,
+  stdenv,
+  hello,
+  patchelf,
+  runCommand,
+  python3,
+  callPackage,
+  dotnetCorePackages,
+  sdk,
+}:
+
+let
+  resolver = callPackage ../workload-manifest-resolver { inherit sdk; };
+  withWasm = sdk.withWorkloads [ "wasm-tools" ];
+  otherSdk =
+    if lib.versions.major sdk.version == "10" then
+      dotnetCorePackages.sdk_11_0
+    else
+      dotnetCorePackages.sdk_10_0;
+  nugetSource = dotnetCorePackages.mkNugetSource {
+    name = "dotnet-workload-test-nuget-source-${sdk.version}";
+    deps = sdk.packages;
+  };
+  mkDirectTest =
+    name: dotnet:
+    runCommand "dotnet-workload-${name}-test-${sdk.version}"
+      {
+        propagatedSandboxProfile = toString sdk.__propagatedSandboxProfile;
+      }
+      ''
+        export HOME="$TMPDIR/home"
+        export DOTNET_CLI_TELEMETRY_OPTOUT=1
+        export DOTNET_NOLOGO=1
+        export NUGET_PACKAGES="$TMPDIR/nuget"
+        unset DOTNETSDK_WORKLOAD_PACK_ROOTS
+        mkdir -p "$HOME"
+        cp ${./wasm}/* .
+        chmod u+w test.csproj
+        substituteInPlace test.csproj \
+          --replace-fail "@targetFramework@" "${lib.versions.majorMinor sdk.version}"
+        cat > global.json <<EOF
+        {
+          "sdk": {
+            "version": "${sdk.version}",
+            "rollForward": "disable",
+            "allowPrerelease": true
+          }
+        }
+        EOF
+        cat > NuGet.Config <<EOF
+        <configuration>
+          <packageSources>
+            <clear />
+            <add key="offline" value="${nugetSource}/lib" />
+          </packageSources>
+        </configuration>
+        EOF
+        test "$(${dotnet}/bin/dotnet --version)" = "${sdk.version}"
+        ${dotnet}/bin/dotnet build --output "$out"
+        test -f "$out/test.dll"
+      '';
+in
+{
+  generator = runCommand "dotnet-workload-generator-tests" { nativeBuildInputs = [ python3 ]; } ''
+    mkdir tests
+    cp ${../generate-workload-data.py} generate-workload-data.py
+    cp ${./test-workloads.py} tests/test-workloads.py
+    python3 tests/test-workloads.py
+    touch "$out"
+  '';
+
+  resolver =
+    runCommand "dotnet-workload-resolver-tests-${sdk.version}"
+      {
+        nativeBuildInputs = [ python3 ];
+        propagatedSandboxProfile = toString sdk.__propagatedSandboxProfile;
+      }
+      ''
+        python3 ${./test-resolver.py} ${resolver}/bin/dotnet-workload-manifest-resolver
+        touch "$out"
+      '';
+
+  wasm = withWasm.tests.wasm;
+  direct = mkDirectTest "direct-wrapper" withWasm;
+  combined = mkDirectTest "combined" (
+    dotnetCorePackages.combinePackages [
+      withWasm
+      otherSdk
+    ]
+  );
+}
+// lib.optionalAttrs stdenv.hostPlatform.isLinux {
+  androidInterpreters =
+    runCommand "dotnet-workload-android-interpreters"
+      {
+        nativeBuildInputs = [
+          (dotnetCorePackages.patchNupkgs.override { preserveAndroidExecutables = true; })
+          patchelf
+        ];
+      }
+      ''
+        pack=packages/example/1.0.0
+        mkdir -p "$pack"
+        touch "$pack/.nupkg.metadata"
+        for loader in linker linker64; do
+          install -m755 ${hello}/bin/hello "$loader"
+          patchelf --set-interpreter "/system/bin/$loader" "$loader"
+          cp "$loader" "$pack/"
+        done
+        install -m755 ${hello}/bin/hello "$pack/host"
+        patchelf --set-interpreter "/lib/${baseNameOf stdenv.cc.bintools.dynamicLinker}" "$pack/host"
+
+        patch-nupkgs packages
+        cmp linker "$pack/linker"
+        cmp linker64 "$pack/linker64"
+        test "$(patchelf --print-interpreter "$pack/host")" = "${stdenv.cc.bintools.dynamicLinker}"
+        touch "$out"
+      '';
+}
diff --git a/pkgs/development/compilers/dotnet/tests/wasm/Program.cs b/pkgs/development/compilers/dotnet/tests/wasm/Program.cs
new file mode 100644
index 000000000000..c2309e883449
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/tests/wasm/Program.cs
@@ -0,0 +1 @@
+System.Console.WriteLine("Hello from wasm-tools!");
diff --git a/pkgs/development/compilers/dotnet/tests/wasm/main.mjs b/pkgs/development/compilers/dotnet/tests/wasm/main.mjs
new file mode 100644
index 000000000000..14e40aa99066
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/tests/wasm/main.mjs
@@ -0,0 +1,2 @@
+import { dotnet } from "./_framework/dotnet.js";
+await dotnet.create();
diff --git a/pkgs/development/compilers/dotnet/tests/wasm/test.csproj b/pkgs/development/compilers/dotnet/tests/wasm/test.csproj
new file mode 100644
index 000000000000..fcd37065d6cc
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/tests/wasm/test.csproj
@@ -0,0 +1,8 @@
+<Project Sdk="Microsoft.NET.Sdk.WebAssembly">
+  <PropertyGroup>
+    <TargetFramework>net@targetFramework@</TargetFramework>
+    <RuntimeIdentifier>browser-wasm</RuntimeIdentifier>
+    <WasmMainJSPath>main.mjs</WasmMainJSPath>
+    <OutputType>Exe</OutputType>
+  </PropertyGroup>
+</Project>
diff --git a/pkgs/development/compilers/dotnet/update.sh b/pkgs/development/compilers/dotnet/update.sh
index 408899d2da7f..1c958ae858e3 100755
--- a/pkgs/development/compilers/dotnet/update.sh
+++ b/pkgs/development/compilers/dotnet/update.sh
@@ -5,3 +5,13 @@ set -Eeuo pipefail
 
 pkgs/development/compilers/dotnet/binary/update.sh "$@"
 pkgs/development/compilers/dotnet/source/update.sh "$@"
+
+workload_channels=()
+for channel in "$@"; do
+  if [[ -f "pkgs/development/compilers/dotnet/workloads/$channel.nix" ]]; then
+    workload_channels+=("$channel")
+  fi
+done
+if (( ${#workload_channels[@]} > 0 )); then
+  pkgs/development/compilers/dotnet/update-workloads.sh "${workload_channels[@]}"
+fi
diff --git a/pkgs/development/compilers/dotnet/wrapper.nix b/pkgs/development/compilers/dotnet/wrapper.nix
index 4d2aab687a61..c1d423cd375f 100644
--- a/pkgs/development/compilers/dotnet/wrapper.nix
+++ b/pkgs/development/compilers/dotnet/wrapper.nix
@@ -135,6 +135,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     }
     // {
       inherit unwrapped;
+      withWorkloads =
+        workloadIds: callPackage (import ./with-workloads.nix finalAttrs.finalPackage workloadIds) { };
       tests =
         let
           mkDotnetTest =
@@ -353,6 +355,42 @@ stdenvNoCC.mkDerivation (finalAttrs: {
             cs = mkWebTest "C#" "cs";
             fs = mkWebTest "F#" "fs";
           };
-        };
+        }
+        //
+          lib.optionalAttrs
+            (
+              type == "sdk"
+              && !(unwrapped.passthru ? workloadIds)
+              && lib.elem (lib.versions.major unwrapped.version) [
+                "10"
+                "11"
+              ]
+              && lib.elem stdenv.hostPlatform.system [
+                "x86_64-linux"
+                "aarch64-linux"
+                "aarch64-darwin"
+              ]
+            )
+            {
+              workloads = lib.recurseIntoAttrs (callPackage ./tests { sdk = finalAttrs.finalPackage; });
+            }
+        //
+          lib.optionalAttrs
+            (type == "sdk" && builtins.elem "wasm-tools" (unwrapped.passthru.workloadIds or [ ]))
+            {
+              wasm = mkDotnetTest {
+                name = "wasm-build";
+                template = "web";
+                usePackageSource = true;
+                build = ''
+                  cp ${./tests/wasm}/* .
+                  chmod u+w test.csproj
+                  substituteInPlace test.csproj \
+                    --replace-fail "@targetFramework@" "${lib.versions.majorMinor unwrapped.version}"
+                  dotnet build -o $out
+                  test -f "$out/test.dll"
+                '';
+              };
+            };
     };
 })
