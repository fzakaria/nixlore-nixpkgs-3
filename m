From: "deliciouslytyped" <47436522+deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghidra: refactor
Date: Wed, 01 May 2019 19:22:20 +0000
Message-ID: <60664.patch.a1f6aacba022@nixpkgs.nixlore.dev>
In-Reply-To: <60664@nixpkgs.nixlore.dev>
References: <60664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60664/commits/a1f6aacba0221c6eb386cdb94158ad98b223ed8d
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a plugins system, launcher generator, eclipse plugin package.
---
 pkgs/tools/security/ghidra/default.nix        | 57 +++-------------
 .../security/ghidra/doc/documentation.txt     |  8 +++
 .../security/ghidra/doc/tests/eclipse-00.nix  | 23 +++++++
 .../security/ghidra/doc/tests/eclipse-01.nix  |  8 +++
 .../security/ghidra/doc/tests/ghidra.nix      |  2 +
 .../security/ghidra/doc/tests/gui-00.nix      | 17 +++++
 .../security/ghidra/doc/tests/gui-01.nix      | 18 +++++
 .../security/ghidra/doc/tests/gui-02.nix      | 36 ++++++++++
 .../security/ghidra/doc/tests/headless-00.nix | 28 ++++++++
 .../security/ghidra/doc/tests/headless-01.nix | 28 ++++++++
 .../security/ghidra/doc/tests/nixpkgs.nix     |  1 +
 pkgs/tools/security/ghidra/layers/0_base.nix  | 17 +++++
 pkgs/tools/security/ghidra/layers/1_util.nix  | 63 +++++++++++++++++
 .../ghidra/layers/2_base_packages.nix         | 15 ++++
 .../security/ghidra/layers/3_packages.nix     |  6 ++
 .../layers/4_plugins/ghidra-scala-loader.nix  | 24 +++++++
 .../4_plugins/json/ghidra-scala-loader.json   |  6 ++
 .../tools/security/ghidra/lib/defaultOpts.nix | 25 +++++++
 pkgs/tools/security/ghidra/lib/ghidra.nix     | 68 +++++++++++++++++++
 pkgs/tools/security/ghidra/lib/mkRunline.nix  | 39 +++++++++++
 .../security/ghidra/lib/poorMkGradle.nix      | 53 +++++++++++++++
 pkgs/tools/security/ghidra/packages.nix       | 13 ++++
 22 files changed, 507 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/tools/security/ghidra/doc/documentation.txt
 create mode 100644 pkgs/tools/security/ghidra/doc/tests/eclipse-00.nix
 create mode 100644 pkgs/tools/security/ghidra/doc/tests/eclipse-01.nix
 create mode 100644 pkgs/tools/security/ghidra/doc/tests/ghidra.nix
 create mode 100644 pkgs/tools/security/ghidra/doc/tests/gui-00.nix
 create mode 100644 pkgs/tools/security/ghidra/doc/tests/gui-01.nix
 create mode 100644 pkgs/tools/security/ghidra/doc/tests/gui-02.nix
 create mode 100644 pkgs/tools/security/ghidra/doc/tests/headless-00.nix
 create mode 100644 pkgs/tools/security/ghidra/doc/tests/headless-01.nix
 create mode 100644 pkgs/tools/security/ghidra/doc/tests/nixpkgs.nix
 create mode 100644 pkgs/tools/security/ghidra/layers/0_base.nix
 create mode 100644 pkgs/tools/security/ghidra/layers/1_util.nix
 create mode 100644 pkgs/tools/security/ghidra/layers/2_base_packages.nix
 create mode 100644 pkgs/tools/security/ghidra/layers/3_packages.nix
 create mode 100644 pkgs/tools/security/ghidra/layers/4_plugins/ghidra-scala-loader.nix
 create mode 100644 pkgs/tools/security/ghidra/layers/4_plugins/json/ghidra-scala-loader.json
 create mode 100644 pkgs/tools/security/ghidra/lib/defaultOpts.nix
 create mode 100644 pkgs/tools/security/ghidra/lib/ghidra.nix
 create mode 100644 pkgs/tools/security/ghidra/lib/mkRunline.nix
 create mode 100644 pkgs/tools/security/ghidra/lib/poorMkGradle.nix
 create mode 100644 pkgs/tools/security/ghidra/packages.nix

diff --git a/pkgs/tools/security/ghidra/default.nix b/pkgs/tools/security/ghidra/default.nix
index 71cda94d5f8a..0d79ea673d11 100644
--- a/pkgs/tools/security/ghidra/default.nix
+++ b/pkgs/tools/security/ghidra/default.nix
@@ -1,48 +1,9 @@
-{ stdenv, fetchurl, unzip, lib, makeWrapper, autoPatchelfHook
-, openjdk11, pam
-}: let
-
-  pkg_path = "$out/lib/ghidra";
-
-in stdenv.mkDerivation {
-
-  name = "ghidra-9.0";
-
-  src = fetchurl {
-    url = https://ghidra-sre.org/ghidra_9.0_PUBLIC_20190228.zip;
-    sha256 = "3b65d29024b9decdbb1148b12fe87bcb7f3a6a56ff38475f5dc9dd1cfc7fd6b2";
-  };
-
-  nativeBuildInputs = [
-    makeWrapper
-    autoPatchelfHook
-    unzip
-  ];
-
-  buildInputs = [
-    stdenv.cc.cc.lib
-    pam
-  ];
-
-  dontStrip = true;
-
-  installPhase = ''
-    mkdir -p "${pkg_path}"
-    cp -a * "${pkg_path}"
-  '';
-
-  postFixup = ''
-    mkdir -p "$out/bin"
-    makeWrapper "${pkg_path}/ghidraRun" "$out/bin/ghidra" \
-      --prefix PATH : ${lib.makeBinPath [ openjdk11 ]}
-  '';
-
-  meta = with lib; {
-    description = "A software reverse engineering (SRE) suite of tools developed by NSA's Research Directorate in support of the Cybersecurity mission";
-    homepage = "https://ghidra-sre.org/";
-    platforms = [ "x86_64-linux" ];
-    license = licenses.asl20;
-    maintainers = [ maintainers.ck3d ];
-  };
-
-}
+{callPackage}:
+let
+  packages = callPackage ./packages.nix {};
+in
+  # For ergonomics
+  packages.ghidra // {
+   inherit (packages) withPlugins extend; # For ergonomics and overrides
+   pkgs = packages; # For access
+   }
diff --git a/pkgs/tools/security/ghidra/doc/documentation.txt b/pkgs/tools/security/ghidra/doc/documentation.txt
new file mode 100644
index 000000000000..9f1e99fae0d1
--- /dev/null
+++ b/pkgs/tools/security/ghidra/doc/documentation.txt
@@ -0,0 +1,8 @@
+Overriding
+----------
+For the moment, the API documentation is the tests.
+Documentation will be added in at most a few weeks.
+
+Tests
+-----
+Tests can be run with `nix-shell testname.nix`.
diff --git a/pkgs/tools/security/ghidra/doc/tests/eclipse-00.nix b/pkgs/tools/security/ghidra/doc/tests/eclipse-00.nix
new file mode 100644
index 000000000000..31a4099f8af2
--- /dev/null
+++ b/pkgs/tools/security/ghidra/doc/tests/eclipse-00.nix
@@ -0,0 +1,23 @@
+# Expected result:
+# An Eclipse instance should start, with the GhidraDev
+# plugin asking for consent to open ports
+
+let pkgs = import ./nixpkgs.nix; in
+
+let
+  inherit (pkgs) mkShell callPackage eclipses;
+
+  ghidra = callPackage ./ghidra.nix {};
+
+  eclipse = eclipses.eclipseWithPlugins {
+    eclipse = eclipses.eclipse-java;
+    plugins = [ ghidra.pkgs.ghidraDev ];
+    };
+in
+  mkShell {
+    name = "ghidra";
+    buildInputs = [ eclipse ];
+    shellHook = ''
+      exec eclipse -data "$(mktemp -d)"
+      '';
+    }
diff --git a/pkgs/tools/security/ghidra/doc/tests/eclipse-01.nix b/pkgs/tools/security/ghidra/doc/tests/eclipse-01.nix
new file mode 100644
index 000000000000..50af5cc4b8cd
--- /dev/null
+++ b/pkgs/tools/security/ghidra/doc/tests/eclipse-01.nix
@@ -0,0 +1,8 @@
+# Expected result:
+# An Eclipse instance should start, with the GhidraDev
+# plugin attached as a debugger to a headless Ghidra
+# that is built with an out-of-tree plugin. The debugger
+# should stop in a breakpoint in the plugin source code
+# and display the appropriate source location.
+
+#TODO not yet implemented
diff --git a/pkgs/tools/security/ghidra/doc/tests/ghidra.nix b/pkgs/tools/security/ghidra/doc/tests/ghidra.nix
new file mode 100644
index 000000000000..f43381567458
--- /dev/null
+++ b/pkgs/tools/security/ghidra/doc/tests/ghidra.nix
@@ -0,0 +1,2 @@
+{callPackage}:
+  callPackage ../../default.nix {}
diff --git a/pkgs/tools/security/ghidra/doc/tests/gui-00.nix b/pkgs/tools/security/ghidra/doc/tests/gui-00.nix
new file mode 100644
index 000000000000..b5ee4834a3b3
--- /dev/null
+++ b/pkgs/tools/security/ghidra/doc/tests/gui-00.nix
@@ -0,0 +1,17 @@
+# Expected result:
+# A running Ghidra GUI instance
+
+let pkgs = import ./nixpkgs.nix; in
+
+let
+  inherit (pkgs) mkShell callPackage;
+
+  ghidra = callPackage ./ghidra.nix {};
+in
+  mkShell {
+    name = "ghidra";
+    buildInputs = [ ghidra ];
+    shellHook = ''
+      exec ghidraRun
+      '';
+    }
diff --git a/pkgs/tools/security/ghidra/doc/tests/gui-01.nix b/pkgs/tools/security/ghidra/doc/tests/gui-01.nix
new file mode 100644
index 000000000000..f325c5769289
--- /dev/null
+++ b/pkgs/tools/security/ghidra/doc/tests/gui-01.nix
@@ -0,0 +1,18 @@
+# Expected result:
+# A Ghidra GUI instance should start with the scala loader plugin listed under 
+#  File -> Install Extensions
+
+let pkgs = import ./nixpkgs.nix; in
+
+let
+  inherit (pkgs) mkShell callPackage;
+
+  ghidra = callPackage ./ghidra.nix {};
+in
+  mkShell {
+    name = "ghidra";
+    buildInputs = [ (ghidra.withPlugins (p: with p; [ ghidra-scala-loader ])) ];
+    shellHook = ''
+      exec ghidraRun
+      '';
+    }
diff --git a/pkgs/tools/security/ghidra/doc/tests/gui-02.nix b/pkgs/tools/security/ghidra/doc/tests/gui-02.nix
new file mode 100644
index 000000000000..6d23e093599a
--- /dev/null
+++ b/pkgs/tools/security/ghidra/doc/tests/gui-02.nix
@@ -0,0 +1,36 @@
+# Expected result:
+# Some trace output, the build, and then
+#   Listening for transport dt_socket at address: 18001
+
+let pkgs = import ./nixpkgs.nix; in
+
+let
+  inherit (pkgs) mkShell callPackage;
+
+  ghidra = callPackage ./ghidra.nix {};
+
+  newOpts = self: super: {
+    tracing = true;
+    config = super.pkgs.lib.recursiveUpdate super.config ({
+      defaultOpts.debug = {
+        enable = true;
+        }; 
+      });
+    };
+  newGh = self: super: {
+    ghidra = super.ghidra.override {
+      extraLaunchers = {
+        "myGhidraDebug" = self.lib.mkRunline { debug = { suspend = true; }; };
+        };
+      };
+    }; 
+in
+  mkShell {
+    name = "ghidra";
+    buildInputs = [
+      (((ghidra.extend newOpts).extend newGh).withPlugins (p: with p; [ ghidra-scala-loader ]))
+      ];
+    shellHook = ''
+      exec myGhidraDebug
+      '';
+    }
diff --git a/pkgs/tools/security/ghidra/doc/tests/headless-00.nix b/pkgs/tools/security/ghidra/doc/tests/headless-00.nix
new file mode 100644
index 000000000000..3f927b7641d2
--- /dev/null
+++ b/pkgs/tools/security/ghidra/doc/tests/headless-00.nix
@@ -0,0 +1,28 @@
+# Expected result:
+# It should dump the headless analyzer usage information
+
+let pkgs = import ./nixpkgs.nix; in
+
+let
+  inherit (pkgs) mkShell callPackage;
+
+  ghidra = callPackage ./ghidra.nix {};
+  newGh = self: super: {
+    ghidra = super.ghidra.override {
+      extraLaunchers = {
+        "myGhidra" = self.lib.mkRunline {
+           args = self.config.defaultOpts.args.headless;
+           };
+        };
+      };
+    }; 
+in
+  mkShell {
+    name = "ghidra";
+    buildInputs = [
+      ((ghidra.extend newGh).withPlugins (p: with p; [ ghidra-scala-loader ]))
+      ];
+    shellHook = ''
+      exec myGhidra
+      '';
+    }
diff --git a/pkgs/tools/security/ghidra/doc/tests/headless-01.nix b/pkgs/tools/security/ghidra/doc/tests/headless-01.nix
new file mode 100644
index 000000000000..b1d291d7a638
--- /dev/null
+++ b/pkgs/tools/security/ghidra/doc/tests/headless-01.nix
@@ -0,0 +1,28 @@
+# Expected result:
+# INFO  HelloWorldScript.scala> Hello world, I'm written in Scala! (GhidraScript)
+
+let pkgs = import ./nixpkgs.nix; in
+
+let
+  inherit (pkgs) mkShell callPackage;
+
+  ghidra = callPackage ./ghidra.nix {};
+  newGh = self: super: {
+    ghidra = super.ghidra.override {
+      extraLaunchers = {
+        "myGhidra" = self.lib.mkRunline {
+           args = self.config.defaultOpts.args.headless;
+           };
+        };
+      };
+    }; 
+in
+  mkShell {
+    name = "ghidra";
+    buildInputs = [
+      ((ghidra.extend newGh).withPlugins (p: with p; [ ghidra-scala-loader ]))
+      ];
+    shellHook = ''
+      exec myGhidra $(mktemp -d) TestProj -noanalysis -preScript HelloWorldScript.scala
+      '';
+    }
diff --git a/pkgs/tools/security/ghidra/doc/tests/nixpkgs.nix b/pkgs/tools/security/ghidra/doc/tests/nixpkgs.nix
new file mode 100644
index 000000000000..9919f90d2e13
--- /dev/null
+++ b/pkgs/tools/security/ghidra/doc/tests/nixpkgs.nix
@@ -0,0 +1 @@
+import ../../../../../.. {}
diff --git a/pkgs/tools/security/ghidra/layers/0_base.nix b/pkgs/tools/security/ghidra/layers/0_base.nix
new file mode 100644
index 000000000000..cf5b89748c5c
--- /dev/null
+++ b/pkgs/tools/security/ghidra/layers/0_base.nix
@@ -0,0 +1,17 @@
+{pkgs, lib}:
+self: {
+  # Don't pollute the namespace (for e.g. tab completion)
+  inherit pkgs;
+
+  # Thus we can take dependencies from both pkgs and Ghidra nevertheless.
+  # Packages from ghidra take precedence on collision.
+  callPackage = lib.callPackageWith ( self.pkgs // self );
+
+
+  tracing = false;
+  trace = str: val: 
+    if self.tracing then
+      lib.traceValFn (v: "${str}\n${lib.generators.toPretty {} v}") val
+    else
+      val;
+  }
diff --git a/pkgs/tools/security/ghidra/layers/1_util.nix b/pkgs/tools/security/ghidra/layers/1_util.nix
new file mode 100644
index 000000000000..1fa646df07cb
--- /dev/null
+++ b/pkgs/tools/security/ghidra/layers/1_util.nix
@@ -0,0 +1,63 @@
+self: super: {
+    config = {
+      pkg_path = "lib/ghidra";
+      ghidraDevPath = self.config.pkg_path + "/Extensions/Eclipse/GhidraDev/GhidraDev-2.0.0.zip";
+      ghidraDevVersion = "2.0.0";
+      launchers = [
+          "ghidraRun" "support/analyzeHeadless" "support/buildGhidraJar"
+          "support/convertStorage" "support/dumpGhidraThreads" "support/ghidraDebug"
+          "support/pythonRun" "support/sleigh"
+          ];
+      defaultOpts = import ../lib/defaultOpts.nix;
+      };
+
+
+    lib = {
+      # nix-shell -p nix-prefetch-github --run "nix-prefetch-github owner repo > ./plugins/json/theplugin.json"
+      fetchGitHubJSON = {JSONfile, ...}@args:
+        self.pkgs.fetchFromGitHub ({ inherit (self.pkgs.lib.importJSON JSONfile) owner repo rev sha256; } // (
+          builtins.removeAttrs args [ "JSONfile" ]
+          ));
+
+      # { args ? defaultOpts.args, debug ? defaultOpts.debug }: # The signature
+      mkRunline = self.callPackage ((import ../lib/mkRunline.nix) self.config.defaultOpts) {};
+
+      poorMkGradle = self.callPackage ../lib/poorMkGradle.nix {};
+
+      jdkWrapper = src: dst: ''
+        makeWrapper "$out/${src}" "$out/${dst}" \
+          --prefix PATH : '${self.pkgs.lib.makeBinPath [ self.jdk ]}' \
+          --run '. ${self.jdk}/nix-support/setup-hook' #set JAVA_HOME
+        '';
+
+      writeCustomLauncher = name: content: ''
+        cp -- "${self.pkgs.writeShellScriptBin name content}/bin/${name}" "$out/bin/.${name}"
+        ${self.lib.jdkWrapper "bin/.${name}" "bin/${name}" }
+        '';
+
+      # hash-name -> name
+      nameOf = i: with self.pkgs.lib;
+        let dropHash = s: concatStringsSep "-" (tail (splitString "-" s)); in
+          dropHash (removeSuffix ".zip" (builtins.baseNameOf i));
+
+      unpackPlugin = pluginZip:
+        self.pkgs.stdenv.mkDerivation {
+          name = builtins.unsafeDiscardStringContext (self.lib.nameOf pluginZip);
+          phases = [ "unpackPhase" "installPhase" ];
+          buildInputs = [ self.pkgs.unzip ];
+          src = pluginZip;
+          installPhase = ''
+            mkdir -p -- "$out"
+            cp -r -- ./* "$out"
+            '';
+          };
+
+      #TODO mk extracted plugin derivation and ln that? <--use multiple output?
+      installPlugin = plugin: ''
+        ln -s -- "${plugin}" "$out/${self.config.pkg_path}/Ghidra/Extensions/${self.lib.nameOf (builtins.baseNameOf plugin)}"
+        '';
+      };
+
+
+    withPlugins = f: self.ghidra.override { plugins = f self; };
+    }
diff --git a/pkgs/tools/security/ghidra/layers/2_base_packages.nix b/pkgs/tools/security/ghidra/layers/2_base_packages.nix
new file mode 100644
index 000000000000..77ef187d9bb1
--- /dev/null
+++ b/pkgs/tools/security/ghidra/layers/2_base_packages.nix
@@ -0,0 +1,15 @@
+self: super: {
+  jdk = self.pkgs.jdk11;
+  gradleGen = (self.pkgs.gradleGen.override {jdk = self.jdk;}).gradle_latest;
+
+  ghidra = self.callPackage ../lib/ghidra.nix {};
+  # For use with `eclipses.eclipseWithPlugins`, see tests/eclipse-00.nix
+  ghidraDev = self.pkgs.eclipses.plugins.buildEclipseUpdateSite rec {
+    name = "GhidraDev";
+    version = self.config.ghidraDevVersion;
+
+    sourceRoot = ".";
+
+    src = self.ghidra + "/" + self.config.ghidraDevPath; 
+    };
+  }
diff --git a/pkgs/tools/security/ghidra/layers/3_packages.nix b/pkgs/tools/security/ghidra/layers/3_packages.nix
new file mode 100644
index 000000000000..0c00edd521ac
--- /dev/null
+++ b/pkgs/tools/security/ghidra/layers/3_packages.nix
@@ -0,0 +1,6 @@
+# NOTE to maintainers: please check whether plugins include binaries or JARs in their distributions,
+# as opposed to getting them from proper sources - accepting this is highly discouraged!
+# The plugin building code will check for files with .jar extensions, but not more than that.
+self: super: {
+  ghidra-scala-loader = self.callPackage ./4_plugins/ghidra-scala-loader.nix { scala = self.pkgs.scala_2_11; };
+    }
diff --git a/pkgs/tools/security/ghidra/layers/4_plugins/ghidra-scala-loader.nix b/pkgs/tools/security/ghidra/layers/4_plugins/ghidra-scala-loader.nix
new file mode 100644
index 000000000000..950fe61bccba
--- /dev/null
+++ b/pkgs/tools/security/ghidra/layers/4_plugins/ghidra-scala-loader.nix
@@ -0,0 +1,24 @@
+{scala, lib}:
+  let
+    src = lib.fetchGitHubJSON { JSONfile = ./json/ghidra-scala-loader.json; };
+  in
+  (lib.poorMkGradle "ghidra-scala-loader" src).overrideAttrs (a: {
+    removeJars = ''
+      pushd lib
+      rm -- *
+      popd
+      '';
+    addJars = ''
+      pushd lib
+      unpacked=$(mktemp -d)
+      pushd -- $unpacked
+      cp -- ${scala.src} .
+      tar axvf "$(basename -- *)"
+      mv -- scala-*/* .
+      popd
+      cp -- "$unpacked/lib/scala-compiler.jar" ./scala-compiler-2.11.12.jar
+      cp -- "$unpacked/lib/scala-library.jar" ./scala-library-2.11.12.jar
+      cp -- "$unpacked/lib/scala-reflect.jar" ./scala-reflect-2.11.12.jar
+      popd
+      '';
+    })
diff --git a/pkgs/tools/security/ghidra/layers/4_plugins/json/ghidra-scala-loader.json b/pkgs/tools/security/ghidra/layers/4_plugins/json/ghidra-scala-loader.json
new file mode 100644
index 000000000000..743ecf94d2dc
--- /dev/null
+++ b/pkgs/tools/security/ghidra/layers/4_plugins/json/ghidra-scala-loader.json
@@ -0,0 +1,6 @@
+{
+    "owner": "edmcman",
+    "repo": "ghidra-scala-loader",
+    "rev": "392a2af0441f3c53dbbd749ec8d86539e7bcb901",
+    "sha256": "0drphh7fjvlkqwwk0lcr3818vk7mqs6xkm6iv3xp6c7vl3d32b1c"
+}
diff --git a/pkgs/tools/security/ghidra/lib/defaultOpts.nix b/pkgs/tools/security/ghidra/lib/defaultOpts.nix
new file mode 100644
index 000000000000..a15ab7bb6cda
--- /dev/null
+++ b/pkgs/tools/security/ghidra/lib/defaultOpts.nix
@@ -0,0 +1,25 @@
+# This is essentially for mkRunline, but if it becomes useful to have
+# default arguments for something else, this is where they should go.
+{
+  debug = {
+    enable = false;
+    suspend = false;
+    port = "18001";
+    # host = "127.0.0.1"; #TODO for implementation when ghidra version is updated
+    };
+
+  args = {
+    name = "Ghidra";
+    maxMemory = "";
+    vmArgs = "";
+    class = "ghidra.GhidraRun";
+    extraArgs = "";
+    enableUserShellArgs = true;
+
+    #Convenience, see tests/headless-00.nix for an example.
+    headless = {
+      name = "Ghidra-Headless";
+      class = "ghidra.app.util.headless.AnalyzeHeadless";
+      };
+    };
+  }
diff --git a/pkgs/tools/security/ghidra/lib/ghidra.nix b/pkgs/tools/security/ghidra/lib/ghidra.nix
new file mode 100644
index 000000000000..984e8449eeee
--- /dev/null
+++ b/pkgs/tools/security/ghidra/lib/ghidra.nix
@@ -0,0 +1,68 @@
+#TODO It may be possible to use symlinkjoin to add plugins if you write the unwrapped launcher script to not use readlink
+
+# plugins is a list of derivations to symlink into <ghidraroot>/Ghidra/Extensions,
+# this is entirely sufficient for ghidra to operate.
+{
+  stdenv, fetchurl, unzip, makeWrapper, autoPatchelfHook, # Utilities
+  jdk, pam, # Deps
+  lib, config, plugins ? [], extraLaunchers ? {}, # Ghidra
+  pkgs #.lib
+  }:
+
+#Recursive let means these two need to be separate
+let
+  inherit (lib) jdkWrapper installPlugin unpackPlugin writeCustomLauncher;
+in
+let
+  lib = pkgs.lib;
+in
+
+  stdenv.mkDerivation rec {
+    name = "ghidra-${version}-bin";
+    version = "9.0.2";
+
+    src = fetchurl {
+      url = "https://ghidra-sre.org/ghidra_9.0.2_PUBLIC_20190403.zip";
+      sha256 = "17wfixab6fspf0kw9hrrx4nhxwqyqj36gncf3iimp7vf4rfddzqh";
+      };
+
+    nativeBuildInputs = [
+      makeWrapper
+      autoPatchelfHook
+      unzip
+      ];
+
+    # For autoPatchelf
+    buildInputs = [
+      stdenv.cc.cc.lib
+      pam
+      ];
+
+    propagatedBuildInputs = [
+      jdk
+      ];
+
+    dontStrip = true;
+
+    installPhase = ''
+      mkdir -p -- "$out/${config.pkg_path}"
+      cp -a -- * "$out/${config.pkg_path}"
+      '';
+
+    postFixup = ''
+      mkdir -p -- "$out/bin"
+      # Make wrappers
+      ${lib.concatMapStrings (l: jdkWrapper "${config.pkg_path}/${l}" "bin/${builtins.baseNameOf l}") config.launchers}
+      ${lib.concatStrings (lib.mapAttrsToList writeCustomLauncher extraLaunchers)}
+      # Install plugins
+      ${lib.concatMapStrings (p: installPlugin (unpackPlugin p)) plugins}
+      '';
+
+    meta = with lib; {
+      description = "A software reverse engineering (SRE) suite of tools developed by NSA's Research Directorate in support of the Cybersecurity mission";
+      homepage = "https://ghidra-sre.org/";
+      platforms = [ "x86_64-linux" ];
+      license = licenses.asl20;
+      maintainers = [ maintainers.ck3d ];
+      };
+    }
diff --git a/pkgs/tools/security/ghidra/lib/mkRunline.nix b/pkgs/tools/security/ghidra/lib/mkRunline.nix
new file mode 100644
index 000000000000..b3cf313a3ac2
--- /dev/null
+++ b/pkgs/tools/security/ghidra/lib/mkRunline.nix
@@ -0,0 +1,39 @@
+# The strange application order is so that this can be a .lib function
+# (with a self.callPackage inside and partially applied over defaultOpts)
+defaultOpts: { trace, config, pkgs }: { args ? defaultOpts.args, debug ? defaultOpts.debug }:
+    let
+      inherit (pkgs) lib;
+      inherit (trace "debug args:" (defaultOpts.debug // debug)) enable suspend port;
+      inherit (trace "args:" (defaultOpts.args // args)) name class maxMemory vmArgs extraArgs enableUserShellArgs;
+    in
+    let
+      opt = pkgs.lib.optionalString;
+      nonEmpty = l: builtins.length l != 0;
+      nonEmptyS = s: s != "";
+      withArgs = cmd: args: cmd + (lib.concatMapStrings (s: " ${s}") args);
+      e = lib.escapeShellArg;
+    in
+    let
+      debugPortEnv = "DEBUG_PORT=${e port}"; # TODO update to full address with ghidra update
+      envVars = builtins.filter nonEmptyS [ (opt enable debugPortEnv) ]; 
+    in ''
+      #TODO cannibalized from ghidra launchers
+      SCRIPT_FILE="$(readlink -f "$0" 2>/dev/null || readlink "$0" 2>/dev/null || echo "$0")"
+      SCRIPT_DIR="''${SCRIPT_FILE%/*}"
+
+      envVars=(${opt (nonEmpty envVars) (withArgs "env" envVars) }) # https://github.com/koalaman/shellcheck/wiki/SC2086
+      launcher="$SCRIPT_DIR/../${config.pkg_path}/support/launch.sh"
+      launchMode="${
+        if enable
+          then "debug${opt suspend "-suspend"}"
+          else "fg"
+          }";
+      name=${e name}
+      maxMemory=${e maxMemory}
+      vmArgs="${vmArgs}" # Note this is unescaped
+      class=${e class}
+      extraArgs=(${extraArgs}) # Note this is unescaped
+
+      "''${envVars[@]}" "$launcher" "$launchMode" "$name" "$maxMemory" "$vmArgs" "$class" \
+        "''${extraArgs[@]}" ${opt enableUserShellArgs ''"$@"''}
+      ''
diff --git a/pkgs/tools/security/ghidra/lib/poorMkGradle.nix b/pkgs/tools/security/ghidra/lib/poorMkGradle.nix
new file mode 100644
index 000000000000..6c9c94e64724
--- /dev/null
+++ b/pkgs/tools/security/ghidra/lib/poorMkGradle.nix
@@ -0,0 +1,53 @@
+# NOTE This is already partially applied over Ghidra, which is
+# why Ghidra doesn't need to be directly mentioned in a plugin
+# definition, even though they depend on the builder script in
+# the Ghidra distribution.
+
+# NOTE that JDK11 is the version of Java currently required by
+# Ghidra, and the Gradle JDK must be overridden to it. See the
+# definition in the base_packages layer.
+ 
+# based on https://github.com/NixOS/nixpkgs/blob/c62742719bca11070552f5050204c09ba0df14e2/pkgs/tools/security/jd-gui/default.nix
+# per https://github.com/NixOS/nixpkgs/issues/17342
+# TODO should be replaced when and if gradle integration happens
+{stdenv, gradleGen, ghidra, config}:
+    name: src: stdenv.mkDerivation {
+      name = name + ".zip";
+
+      inherit src;
+
+      nativeBuildInputs = [
+        gradleGen
+        ];
+
+      # noCheckInputs = "true"; #Disable disallowing injesting JARs in plugins
+
+      # TODO: this is a hack to work around all the plugins getting the same archive and directory name
+      # The builder seems to just use the name of parent directory as opposed to whats in the configs.
+      setSourceRoot = ''
+        mv source '${name}'
+        sourceRoot='${name}'
+        '';
+
+    # Filter ingested plugin jars, get new jars   
+    jarsForPreBuild = ''
+        runHook removeJars
+        findOut=$(find . -type f -iname '*.jar')
+        if [[ "$findOut" && (! "$noCheckInputs") ]]; then
+          echo "Don't use random (sketchy) JARs off random repos! (I'm not checking anything else. Audit your inputs!)"
+          echo "$findOut"
+          exit 1
+          fi
+        runHook addJars
+        '';
+
+      buildPhase = ''
+        runHook jarsForPreBuild
+
+        GHIDRA_INSTALL_DIR='${ghidra + "/" + config.pkg_path}' gradle --offline --no-daemon buildExtension
+        '';
+
+      installPhase = ''
+         cp dist/*.zip $out
+        '';
+      }
diff --git a/pkgs/tools/security/ghidra/packages.nix b/pkgs/tools/security/ghidra/packages.nix
new file mode 100644
index 000000000000..579c726246b0
--- /dev/null
+++ b/pkgs/tools/security/ghidra/packages.nix
@@ -0,0 +1,13 @@
+# Construct the package set from some ad-hoc / slightly structured layers.
+{lib, callPackage}:
+let
+  baseLayer = ./layers/0_base.nix; # Functionality pertaining to package sets in general
+  layers = [
+    ./layers/1_util.nix # Functions for constructing Ghidra packages
+    ./layers/2_base_packages.nix # The base Ghidra packages (Ghidra and GhidraDev, ...)
+    ./layers/3_packages.nix # Plugin packages
+    ];
+  mkBase = lib.makeExtensible (callPackage baseLayer {});
+  extend = layer: layer.extend; # A definition we can use in fold
+in
+  lib.foldl extend mkBase (map import layers)
