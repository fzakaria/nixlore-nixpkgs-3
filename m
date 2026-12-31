From: "Julien Moutinho" <julm@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openfire: reinit at 5.1.2
Date: Thu, 31 Dec 2026 07:00:10 +0000
Message-ID: <609727.patch.7453a9c8a4f8@nixpkgs.nixlore.dev>
In-Reply-To: <609727@nixpkgs.nixlore.dev>
References: <609727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609727/commits/7453a9c8a4f866835495c45cb2f2fa7137fb7deb
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Hermes Agent (deepseek-v4.1-flash:1214)
---
 pkgs/build-support/openfire/mk-plugin.nix     | 96 +++++++++++++++++++
 .../op/openfire-galene-plugin/package.nix     | 22 +++++
 .../op/openfire-rest-api-plugin/package.nix   | 22 +++++
 pkgs/by-name/op/openfire/package.nix          | 84 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 5 files changed, 225 insertions(+)
 create mode 100644 pkgs/build-support/openfire/mk-plugin.nix
 create mode 100644 pkgs/by-name/op/openfire-galene-plugin/package.nix
 create mode 100644 pkgs/by-name/op/openfire-rest-api-plugin/package.nix
 create mode 100644 pkgs/by-name/op/openfire/package.nix

diff --git a/pkgs/build-support/openfire/mk-plugin.nix b/pkgs/build-support/openfire/mk-plugin.nix
new file mode 100644
index 000000000000..28a19a7e0650
--- /dev/null
+++ b/pkgs/build-support/openfire/mk-plugin.nix
@@ -0,0 +1,96 @@
+# Builds an Openfire plugin from its own Maven project.
+#
+# The tree of the server does not contain its plugins: each one is a separate project whose
+# parent POM is published in `https://igniterealtime.org/archiva/repository/maven/`, and whose
+# `openfire-plugin-assembly` output is the jar the server loads. It is installed into
+# `$out/opt/plugins`, which is the layout the server reads and the module links.
+{
+  lib,
+  maven,
+  fetchFromGitHub,
+  jdk_headless,
+  runCommandLocal,
+  unzip,
+  gnused,
+}:
+{
+  pname,
+  owner,
+  repo,
+  version,
+  srcHash,
+  mvnHash,
+  # Name of the jar inside the plugin assembly, as the server expects it.
+  jarName,
+  # Lowest version of the server the plugin works with, as its descriptor declares it. Declared
+  # here so that a configuration can refuse the plugin without building it; the test below
+  # checks the value against the jar.
+  minServerVersion,
+  meta,
+}:
+maven.buildMavenPackage (finalAttrs: {
+  inherit pname version;
+
+  src = fetchFromGitHub {
+    inherit owner repo;
+    tag = "v${version}";
+    hash = srcHash;
+  };
+
+  mvnJdk = jdk_headless;
+  inherit mvnHash;
+
+  # The tests of a plugin need a running Openfire server.
+  mvnParameters = "-Dmaven.test.skip";
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 target/*openfire-plugin-assembly.jar $out/opt/plugins/${jarName}.jar
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    inherit minServerVersion;
+
+    # The descriptor is the part of the jar that the build of the plugin produces, so it pins
+    # the artifact to the source: a tag that does not match the versions it advertises, or an
+    # assembly that is not the plugin, is caught without a running server.
+    tests.descriptor =
+      runCommandLocal "${pname}-descriptor-test"
+        {
+          nativeBuildInputs = [
+            unzip
+            gnused
+          ];
+        }
+        ''
+          if ! descriptor="$(unzip -p ${finalAttrs.finalPackage}/opt/plugins/${jarName}.jar plugin.xml)"; then
+            echo "the jar has no plugin.xml descriptor"
+            exit 1
+          fi
+
+          declared="$(printf '%s' "$descriptor" | sed -n 's|.*<version>\(.*\)</version>.*|\1|p' | head --lines=1)"
+          if [ "$declared" != "${version}" ]; then
+            echo "the descriptor declares version '$declared' instead of '${version}'"
+            exit 1
+          fi
+
+          minimum="$(printf '%s' "$descriptor" | sed -n 's|.*<minServerVersion>\(.*\)</minServerVersion>.*|\1|p' | head --lines=1)"
+          if [ "$minimum" != "${minServerVersion}" ]; then
+            echo "the descriptor declares '$minimum' as its minimum server version, not '${minServerVersion}'"
+            exit 1
+          fi
+
+          touch $out
+        '';
+  };
+
+  meta = {
+    platforms = lib.platforms.all;
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+    teams = with lib.teams; [ ngi ];
+  }
+  // meta;
+})
diff --git a/pkgs/by-name/op/openfire-galene-plugin/package.nix b/pkgs/by-name/op/openfire-galene-plugin/package.nix
new file mode 100644
index 000000000000..c5ff6580029a
--- /dev/null
+++ b/pkgs/by-name/op/openfire-galene-plugin/package.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  mkOpenfirePlugin,
+}:
+
+mkOpenfirePlugin {
+  pname = "openfire-galene-plugin";
+  owner = "igniterealtime";
+  repo = "openfire-galene-plugin";
+  version = "0.9.7";
+  srcHash = "sha256-ECuA+MwUmizBl0aMAw/8KVMtinHK4lpBx11DBP1zp9o=";
+  mvnHash = "sha256-HVv1mxr3o1whcLVG8eNNSvrhyzFPQDyDhuDPDgbRShQ=";
+  jarName = "galene";
+  minServerVersion = "5.0.0";
+
+  meta = {
+    description = "Galene video conferencing integration for an Openfire server";
+    homepage = "https://github.com/igniterealtime/openfire-galene-plugin";
+    license = lib.licenses.asl20;
+    teams = with lib.teams; [ ngi ];
+  };
+}
diff --git a/pkgs/by-name/op/openfire-rest-api-plugin/package.nix b/pkgs/by-name/op/openfire-rest-api-plugin/package.nix
new file mode 100644
index 000000000000..3d77b8b1d2a4
--- /dev/null
+++ b/pkgs/by-name/op/openfire-rest-api-plugin/package.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  mkOpenfirePlugin,
+}:
+
+mkOpenfirePlugin {
+  pname = "openfire-rest-api-plugin";
+  owner = "igniterealtime";
+  repo = "openfire-restAPI-plugin";
+  version = "1.12.0";
+  srcHash = "sha256-XA9vBjETcTPgGotZak2v16MsXsZcBZVG6ysFttYq5EU=";
+  mvnHash = "sha256-vz0fpsBkuuML3WKhIEv2rzpkfVyEOVFPnV43da2EBD0=";
+  jarName = "restAPI";
+  minServerVersion = "5.0.0";
+
+  meta = {
+    description = "Administration of an Openfire server through a REST API";
+    homepage = "https://github.com/igniterealtime/openfire-restAPI-plugin";
+    license = lib.licenses.asl20;
+    teams = with lib.teams; [ ngi ];
+  };
+}
diff --git a/pkgs/by-name/op/openfire/package.nix b/pkgs/by-name/op/openfire/package.nix
new file mode 100644
index 000000000000..cae74b898df0
--- /dev/null
+++ b/pkgs/by-name/op/openfire/package.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  maven,
+  fetchFromGitHub,
+  jdk_headless,
+  makeWrapper,
+  coreutils,
+  gawk,
+  gnugrep,
+  gnused,
+  procps,
+}:
+
+maven.buildMavenPackage rec {
+  pname = "openfire";
+  version = "5.1.2";
+
+  src = fetchFromGitHub {
+    owner = "igniterealtime";
+    repo = "Openfire";
+    tag = "v${version}";
+    hash = "sha256-QeTEYF0PEoE7Er18/oHGLUDoMGxRT3EnQip+8iRtkAQ=";
+  };
+
+  mvnJdk = jdk_headless;
+  mvnHash = "sha256-7eOzOFoTdQdu1VvswfBW5fFLPYbTQsxijIKLAAev4ag=";
+
+  # The tests of the distribution need a database and network access.
+  mvnParameters = "-Dmaven.test.skip";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  # `openfirectl` sets a PATH of the file system hierarchy, where the tools it calls are not;
+  # it gets the ones it uses instead. The wrappers below cannot do this, since the script
+  # overwrites their PATH.
+  postPatch = ''
+    substituteInPlace distribution/src/bin/openfirectl \
+      --replace-fail 'PATH="/sbin:/bin:/usr/bin:/usr/sbin"' \
+      'PATH="${
+        lib.makeBinPath [
+          coreutils
+          gnugrep
+          gnused
+          gawk
+          procps
+        ]
+      }"'
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,opt}
+
+    cp -R ./distribution/target/distribution-base/* $out/opt
+
+    # `openfire.sh` calls `id`, `uname`, `ls`, `grep` and `sed` by name and keeps the PATH it
+    # is given, so the wrappers provide them.
+    for file in openfire.sh openfirectl; do
+      wrapProgram $out/opt/bin/$file \
+        --set JAVA_HOME ${jdk_headless.home} \
+        --prefix PATH : ${
+          lib.makeBinPath [
+            coreutils
+            gnugrep
+            gnused
+          ]
+        }
+      install -Dm555 $out/opt/bin/$file -t $out/bin
+    done
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "XMPP server";
+    homepage = "https://github.com/igniterealtime/Openfire";
+    changelog = "https://github.com/igniterealtime/Openfire/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    mainProgram = "openfire.sh";
+    platforms = lib.platforms.all;
+    teams = with lib.teams; [ ngi ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3904b9c28fa0..0a4930fd7aad 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -743,6 +743,7 @@ with pkgs;
   mkShellNoCC = mkShell.override { stdenv = stdenvNoCC; };
 
   mkSignedPackages = callPackage ../misc/signed-packages { };
+  mkOpenfirePlugin = callPackage ../build-support/openfire/mk-plugin.nix { };
   testSignedPackages = recurseIntoAttrs (
     callPackage ../misc/signed-packages/test-signed-packages.nix { }
   );
