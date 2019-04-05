From: "Pedro Pombeiro" <pombeirp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gomobile: init at 20190719-d2bd2a2
Date: Fri, 05 Apr 2019 15:05:38 +0000
Message-ID: <59018.patch.b689d723dad4@nixpkgs.nixlore.dev>
In-Reply-To: <59018@nixpkgs.nixlore.dev>
References: <59018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59018/commits/b689d723dad4cabeafe3fc5c769548ed0c22ecdc
X-GitHub-Login: pedropombeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 out-paths                                     |  0
 outpaths.nix                                  | 60 ++++++++++++++
 pkgs/development/tools/gomobile/default.nix   | 81 +++++++++++++++++++
 .../ignore-nullability-error-on-ios.patch     | 12 +++
 .../tools/gomobile/ndk-search-path.patch      | 20 +++++
 .../gomobile/resolve-nix-android-sdk.patch    | 15 ++++
 pkgs/top-level/all-packages.nix               |  2 +
 7 files changed, 190 insertions(+)
 create mode 100644 out-paths
 create mode 100644 outpaths.nix
 create mode 100644 pkgs/development/tools/gomobile/default.nix
 create mode 100644 pkgs/development/tools/gomobile/ignore-nullability-error-on-ios.patch
 create mode 100644 pkgs/development/tools/gomobile/ndk-search-path.patch
 create mode 100644 pkgs/development/tools/gomobile/resolve-nix-android-sdk.patch

diff --git a/out-paths b/out-paths
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/outpaths.nix b/outpaths.nix
new file mode 100644
index 000000000000..483fcf2f6b90
--- /dev/null
+++ b/outpaths.nix
@@ -0,0 +1,60 @@
+#!/usr/bin/env nix-shell
+# When using as a callable script, passing `--argstr path some/path` overrides $PWD.
+#!nix-shell -p nix -i "nix-env -qaP --no-name --out-path --arg checkMeta true --argstr path $PWD -f"
+{ checkMeta
+, path ? ./.
+}:
+let
+  lib = import (path + "/lib");
+  hydraJobs = import (path + "/pkgs/top-level/release.nix")
+    # Compromise: accuracy vs. resources needed for evaluation.
+    {
+      supportedSystems = [
+        "aarch64-linux"
+        "i686-linux"
+        "x86_64-linux"
+        "x86_64-darwin"
+      ];
+
+      nixpkgsArgs = {
+        config = {
+          allowBroken = true;
+          allowUnfree = true;
+          allowInsecurePredicate = x: true;
+          checkMeta = checkMeta;
+
+          handleEvalIssue = reason: errormsg:
+            let
+              fatalErrors = [
+                "unknown-meta" "broken-outputs"
+              ];
+            in if builtins.elem reason fatalErrors
+              then abort errormsg
+              else true;
+
+          inHydra = true;
+        };
+      };
+    };
+  recurseIntoAttrs = attrs: attrs // { recurseForDerivations = true; };
+
+  # hydraJobs leaves recurseForDerivations as empty attrmaps;
+  # that would break nix-env and we also need to recurse everywhere.
+  tweak = lib.mapAttrs
+    (name: val:
+      if name == "recurseForDerivations" then true
+      else if lib.isAttrs val && val.type or null != "derivation"
+              then recurseIntoAttrs (tweak val)
+      else val
+    );
+
+  # Some of these contain explicit references to platform(s) we want to avoid;
+  # some even (transitively) depend on ~/.nixpkgs/config.nix (!)
+  blacklist = [
+    "tarball" "metrics" "manual"
+    "darwin-tested" "unstable" "stdenvBootstrapTools"
+    "moduleSystem" "lib-tests" # these just confuse the output
+  ];
+
+in
+  tweak (builtins.removeAttrs hydraJobs blacklist)
diff --git a/pkgs/development/tools/gomobile/default.nix b/pkgs/development/tools/gomobile/default.nix
new file mode 100644
index 000000000000..c1992ea80531
--- /dev/null
+++ b/pkgs/development/tools/gomobile/default.nix
@@ -0,0 +1,81 @@
+{ stdenv, callPackage, fetchgit,
+  buildGoPackage, glibc, ncurses5, zlib, makeWrapper, patchelf,
+  platform-tools, xcodeWrapper
+}:
+
+let
+  inherit (stdenv) isDarwin;
+  inherit (stdenv.lib) optional optionalString strings;
+
+in buildGoPackage rec {
+  pname = "gomobile";
+  version = "20190719-${strings.substring 0 7 rev}";
+  rev = "d2bd2a29d028cb94031e5e81788b19b371d00eb8";
+  sha256 = "1nv6vvhnjr01nx9y06q46ww87dppdwpbqrlsfg1xf2587wxl8xiv";
+
+  goPackagePath = "golang.org/x/mobile";
+  subPackages = [ "bind" "cmd/gobind" "cmd/gomobile" ];
+
+  buildInputs = [ makeWrapper ]
+    ++ optional isDarwin xcodeWrapper;
+
+  patches = [ ./resolve-nix-android-sdk.patch ];
+
+  postPatch = ''
+    substituteInPlace cmd/gomobile/install.go --replace "\`adb\`" "\`${platform-tools}/bin/adb\`"
+    
+    # Prevent a non-deterministic temporary directory from polluting the resulting object files
+    substituteInPlace cmd/gomobile/env.go \
+      --replace \
+        'tmpdir, err = ioutil.TempDir("", "gomobile-work-")' \
+        "tmpdir = filepath.Join(os.Getenv(\"NIX_BUILD_TOP\"), \"gomobile-work\")" \
+      --replace '"io/ioutil"' ""
+    substituteInPlace cmd/gomobile/init.go \
+      --replace \
+        'tmpdir, err = ioutil.TempDir(gomobilepath, "work-")' \
+        "tmpdir = filepath.Join(os.Getenv(\"NIX_BUILD_TOP\"), \"work\")"
+
+    echo "Creating $dev"
+    mkdir -p $dev/src/$goPackagePath
+    echo "Copying from $src"
+    cp -a $src/. $dev/src/$goPackagePath
+  '';
+
+  preBuild = ''
+    mkdir $NIX_BUILD_TOP/gomobile-work $NIX_BUILD_TOP/work
+  '';
+
+  postInstall =
+    let
+      inherit (stdenv.lib) makeBinPath makeLibraryPath;
+    in ''
+    mkdir -p $out $bin/lib
+
+    ln -s ${ncurses5}/lib/libncursesw.so.5 $bin/lib/libtinfo.so.5
+    ${if isDarwin then ''
+    wrapProgram $bin/bin/gomobile \
+      --prefix "PATH" : "${makeBinPath [ xcodeWrapper ]}" \
+      --prefix "LD_LIBRARY_PATH" : "${makeLibraryPath [ ncurses5 zlib ]}:$bin/lib"
+  '' else ''
+    wrapProgram $bin/bin/gomobile \
+      --prefix "LD_LIBRARY_PATH" : "${makeLibraryPath [ ncurses5 zlib ]}:$bin/lib"
+  ''}
+    $bin/bin/gomobile init
+  '';
+
+  src = fetchgit {
+    inherit rev sha256;
+    url = "https://go.googlesource.com/mobile";
+  };
+
+  outputs = [ "bin" "dev" "out" ];
+
+  meta = with stdenv.lib; {
+    description = "A tool for building and running mobile apps written in Go.";
+    longDescription = "Gomobile is a tool for building and running mobile apps written in Go.";
+    homepage = https://go.googlesource.com/mobile;
+    license = licenses.bsdOriginal;
+    maintainers = with maintainers; [ sheenobu pombeirp ];
+    platforms = with platforms; linux ++ darwin;
+  };
+}
diff --git a/pkgs/development/tools/gomobile/ignore-nullability-error-on-ios.patch b/pkgs/development/tools/gomobile/ignore-nullability-error-on-ios.patch
new file mode 100644
index 000000000000..e9c94c8917a0
--- /dev/null
+++ b/pkgs/development/tools/gomobile/ignore-nullability-error-on-ios.patch
@@ -0,0 +1,12 @@
+diff --git a/cmd/gomobile/env.go b/cmd/gomobile/env.go
+index dbf9c8c..538cf35 100644
+--- a/cmd/gomobile/env.go
++++ b/cmd/gomobile/env.go
+@@ -138,6 +138,7 @@ func envInit() (err error) {
+ 			panic(fmt.Errorf("unknown GOARCH: %q", arch))
+ 		}
+ 		cflags += " -fembed-bitcode"
++		cflags += " -Wno-nullability-completeness"
+ 		if err != nil {
+ 			return err
+ 		}
diff --git a/pkgs/development/tools/gomobile/ndk-search-path.patch b/pkgs/development/tools/gomobile/ndk-search-path.patch
new file mode 100644
index 000000000000..eb61334eec10
--- /dev/null
+++ b/pkgs/development/tools/gomobile/ndk-search-path.patch
@@ -0,0 +1,20 @@
+diff --git a/cmd/gomobile/env.go b/cmd/gomobile/env.go
+index dbf9c8c..a1c835a 100644
+--- a/cmd/gomobile/env.go
++++ b/cmd/gomobile/env.go
+@@ -165,10 +165,13 @@ func ndkRoot() (string, error) {
+ 	if androidHome == "" {
+ 		return "", errors.New("The Android SDK was not found. Please set ANDROID_HOME to the root of the Android SDK.")
+ 	}
+-	ndkRoot := filepath.Join(androidHome, "ndk-bundle")
++	ndkRoot := os.Getenv("ANDROID_NDK_HOME")
++	if ndkRoot == "" {
++		ndkRoot = filepath.Join(androidHome, "ndk-bundle")
++	}
+ 	_, err := os.Stat(ndkRoot)
+ 	if err != nil {
+-		return "", fmt.Errorf("The NDK was not found in $ANDROID_HOME/ndk-bundle (%q). Install the NDK with `sdkmanager 'ndk-bundle'`", ndkRoot)
++		return "", fmt.Errorf("The NDK was not found in $ANDROID_HOME/ndk-bundle (%q) nor in ANDROID_NDK_HOME. Install the NDK with `sdkmanager 'ndk-bundle'`", ndkRoot)
+ 	}
+ 	return ndkRoot, nil
+ }
diff --git a/pkgs/development/tools/gomobile/resolve-nix-android-sdk.patch b/pkgs/development/tools/gomobile/resolve-nix-android-sdk.patch
new file mode 100644
index 000000000000..cc143e3a447c
--- /dev/null
+++ b/pkgs/development/tools/gomobile/resolve-nix-android-sdk.patch
@@ -0,0 +1,15 @@
+diff --git a/cmd/gomobile/bind_androidapp.go b/cmd/gomobile/bind_androidapp.go
+index 3b01adc..76216fa 100644
+--- a/cmd/gomobile/bind_androidapp.go
++++ b/cmd/gomobile/bind_androidapp.go
+@@ -372,6 +372,10 @@ func androidAPIPath() (string, error) {
+ 	var apiVer int
+ 	for _, fi := range fis {
+ 		name := fi.Name()
++		// Resolve symlinked directories (this is how the Nix Android SDK package is built)
++		if fi2, err := os.Stat(filepath.Join(sdkDir.Name(), name)); err == nil {
++			fi = fi2
++		}
+ 		if !fi.IsDir() || !strings.HasPrefix(name, "android-") {
+ 			continue
+ 		}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 79b78ab3ad8b..a0dcec909a27 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16707,6 +16707,8 @@ in
     buildGoModule = buildGo112Module;
   };
 
+  gomobile = callPackage ../development/tools/gomobile { xcodeWrapper = xcodeenv.composeXcodeWrapper; inherit (androidenv.androidPkgs_9_0) platform-tools; };
+
   impl = callPackage ../development/tools/impl { };
 
   quicktemplate = callPackage ../development/tools/quicktemplate { };
