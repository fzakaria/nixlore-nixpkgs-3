From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] buildRustPackage: add overrideArgs to output
Date: Tue, 18 Sep 2018 16:52:30 +0000
Message-ID: <46842.patch.ae0b649b6ccd@nixpkgs.nixlore.dev>
In-Reply-To: <46842@nixpkgs.nixlore.dev>
References: <46842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46842/commits/ae0b649b6ccd300a75504d14256445d4984dac3c
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows, eg, specifying a custom src to use a different version
of a package, like overrideAttrs does for normal packages, or
overrideArgs for Python packages.
---
 pkgs/build-support/rust/default.nix | 197 ++++++++++++++--------------
 1 file changed, 101 insertions(+), 96 deletions(-)

diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
index 5fdcf520440e..a4957681cb93 100644
--- a/pkgs/build-support/rust/default.nix
+++ b/pkgs/build-support/rust/default.nix
@@ -3,100 +3,105 @@ let
   fetchcargo = import ./fetchcargo.nix {
     inherit stdenv cacert git rust cargo-vendor python3;
   };
-in
-{ name, cargoSha256 ? "unset"
-, src ? null
-, srcs ? null
-, cargoPatches ? []
-, patches ? []
-, sourceRoot ? null
-, logLevel ? ""
-, buildInputs ? []
-, cargoUpdateHook ? ""
-, cargoDepsHook ? ""
-, cargoBuildFlags ? []
-
-, cargoVendorDir ? null
-, ... } @ args:
-
-assert cargoVendorDir == null -> cargoSha256 != "unset";
 
-let
-  cargoDeps = if cargoVendorDir == null
-    then fetchcargo {
-        inherit name src srcs sourceRoot cargoUpdateHook;
-        patches = cargoPatches;
-        sha256 = cargoSha256;
-      }
-    else null;
-
-  setupVendorDir = if cargoVendorDir == null
-    then ''
-      unpackFile "$cargoDeps"
-      cargoDepsCopy=$(stripHash $(basename $cargoDeps))
-      chmod -R +w "$cargoDepsCopy"
-    ''
-    else ''
-      cargoDepsCopy="$sourceRoot/${cargoVendorDir}"
-    '';
-
-in stdenv.mkDerivation (args // {
-  inherit cargoDeps;
-
-  patchRegistryDeps = ./patch-registry-deps;
-
-  buildInputs = [ cacert git rust.cargo rust.rustc ] ++ buildInputs;
-
-  patches = cargoPatches ++ patches;
-
-  configurePhase = args.configurePhase or ''
-    runHook preConfigure
-    # noop
-    runHook postConfigure
-  '';
-
-  postUnpack = ''
-    eval "$cargoDepsHook"
-
-    ${setupVendorDir}
-
-    mkdir .cargo
-    config="$(pwd)/$cargoDepsCopy/.cargo/config";
-    if [[ ! -e $config ]]; then
-      config=${./fetchcargo-default-config.toml};
-    fi;
-    substitute $config .cargo/config \
-    --subst-var-by vendor "$(pwd)/$cargoDepsCopy"
-
-    unset cargoDepsCopy
-
-    export RUST_LOG=${logLevel}
-  '' + (args.postUnpack or "");
-
-  buildPhase = with builtins; args.buildPhase or ''
-    runHook preBuild
-    echo "Running cargo build --release ${concatStringsSep " " cargoBuildFlags}"
-    cargo build --release --frozen ${concatStringsSep " " cargoBuildFlags}
-    runHook postBuild
-  '';
-
-  checkPhase = args.checkPhase or ''
-    runHook preCheck
-    echo "Running cargo test"
-    cargo test
-    runHook postCheck
-  '';
-
-  doCheck = args.doCheck or true;
-
-  installPhase = args.installPhase or ''
-    runHook preInstall
-    mkdir -p $out/bin $out/lib
-    find target/release -maxdepth 1 -type f -executable ! \( -regex ".*\.\(so.[0-9.]+\|so\|a\|dylib\)" \) -print0 | xargs -r -0 cp -t $out/bin
-    find target/release -maxdepth 1 -regex ".*\.\(so.[0-9.]+\|so\|a\|dylib\)" -print0 | xargs -r -0 cp -t $out/lib
-    rmdir --ignore-fail-on-non-empty $out/lib $out/bin
-    runHook postInstall
-  '';
-
-  passthru = { inherit cargoDeps; } // (args.passthru or {});
-})
+  buildRustPackage =
+    { name, cargoSha256 ? "unset"
+    , src ? null
+    , srcs ? null
+    , cargoPatches ? []
+    , patches ? []
+    , sourceRoot ? null
+    , logLevel ? ""
+    , buildInputs ? []
+    , cargoUpdateHook ? ""
+    , cargoDepsHook ? ""
+    , cargoBuildFlags ? []
+
+    , cargoVendorDir ? null
+    , ... } @ args:
+
+    assert cargoVendorDir == null -> cargoSha256 != "unset";
+
+    let
+      cargoDeps = if cargoVendorDir == null
+        then fetchcargo {
+            inherit name src srcs sourceRoot cargoUpdateHook;
+            patches = cargoPatches;
+            sha256 = cargoSha256;
+          }
+        else null;
+
+      setupVendorDir = if cargoVendorDir == null
+        then ''
+          unpackFile "$cargoDeps"
+          cargoDepsCopy=$(stripHash $(basename $cargoDeps))
+          chmod -R +w "$cargoDepsCopy"
+        ''
+        else ''
+          cargoDepsCopy="$sourceRoot/${cargoVendorDir}"
+        '';
+
+    in stdenv.mkDerivation (args // {
+      inherit cargoDeps;
+
+      patchRegistryDeps = ./patch-registry-deps;
+
+      buildInputs = [ cacert git rust.cargo rust.rustc ] ++ buildInputs;
+
+      patches = cargoPatches ++ patches;
+
+      configurePhase = args.configurePhase or ''
+        runHook preConfigure
+        # noop
+        runHook postConfigure
+      '';
+
+      postUnpack = ''
+        eval "$cargoDepsHook"
+
+        ${setupVendorDir}
+
+        mkdir .cargo
+        config="$(pwd)/$cargoDepsCopy/.cargo/config";
+        if [[ ! -e $config ]]; then
+          config=${./fetchcargo-default-config.toml};
+        fi;
+        substitute $config .cargo/config \
+        --subst-var-by vendor "$(pwd)/$cargoDepsCopy"
+
+        unset cargoDepsCopy
+
+        export RUST_LOG=${logLevel}
+      '' + (args.postUnpack or "");
+
+      buildPhase = with builtins; args.buildPhase or ''
+        runHook preBuild
+        echo "Running cargo build --release ${concatStringsSep " " cargoBuildFlags}"
+        cargo build --release --frozen ${concatStringsSep " " cargoBuildFlags}
+        runHook postBuild
+      '';
+
+      checkPhase = args.checkPhase or ''
+        runHook preCheck
+        echo "Running cargo test"
+        cargo test
+        runHook postCheck
+      '';
+
+      doCheck = args.doCheck or true;
+
+      installPhase = args.installPhase or ''
+        runHook preInstall
+        mkdir -p $out/bin $out/lib
+        find target/release -maxdepth 1 -type f -executable ! \( -regex ".*\.\(so.[0-9.]+\|so\|a\|dylib\)" \) -print0 | xargs -r -0 cp -t $out/bin
+        find target/release -maxdepth 1 -regex ".*\.\(so.[0-9.]+\|so\|a\|dylib\)" -print0 | xargs -r -0 cp -t $out/lib
+        rmdir --ignore-fail-on-non-empty $out/lib $out/bin
+        runHook postInstall
+      '';
+
+      passthru = { inherit cargoDeps; } // (args.passthru or {});
+    }) // {
+      overrideArgs = f: buildRustPackage (args // (f args));
+    };
+
+in buildRustPackage
