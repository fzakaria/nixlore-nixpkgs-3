From: "Julien Moutinho" <julm@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openfire: reinit at 5.1.2
Date: Thu, 31 Dec 2026 07:00:10 +0000
Message-ID: <609727.patch.e65b40c2b6b6@nixpkgs.nixlore.dev>
In-Reply-To: <609727@nixpkgs.nixlore.dev>
References: <609727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609727/commits/e65b40c2b6b6389973fedbf1e9e595ea287b6a3b
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: deepseek-v4.1-flash
---
 .../op/openfire-galene-plugin/package.nix     | 38 +++++++++
 .../op/openfire-rest-api-plugin/package.nix   | 38 +++++++++
 pkgs/by-name/op/openfire/mk-plugin.nix        | 85 +++++++++++++++++++
 pkgs/by-name/op/openfire/package.nix          | 60 +++++++++++++
 4 files changed, 221 insertions(+)
 create mode 100644 pkgs/by-name/op/openfire-galene-plugin/package.nix
 create mode 100644 pkgs/by-name/op/openfire-rest-api-plugin/package.nix
 create mode 100644 pkgs/by-name/op/openfire/mk-plugin.nix
 create mode 100644 pkgs/by-name/op/openfire/package.nix

diff --git a/pkgs/by-name/op/openfire-galene-plugin/package.nix b/pkgs/by-name/op/openfire-galene-plugin/package.nix
new file mode 100644
index 000000000000..6ff62f8b36b2
--- /dev/null
+++ b/pkgs/by-name/op/openfire-galene-plugin/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  maven,
+  fetchFromGitHub,
+  jdk_headless,
+  runCommandLocal,
+  unzip,
+  gnused,
+}:
+
+import ../openfire/mk-plugin.nix
+  {
+    inherit
+      lib
+      maven
+      fetchFromGitHub
+      jdk_headless
+      runCommandLocal
+      unzip
+      gnused
+      ;
+  }
+  {
+    pname = "openfire-galene-plugin";
+    owner = "igniterealtime";
+    repo = "openfire-galene-plugin";
+    version = "0.9.7";
+    srcHash = "sha256-ECuA+MwUmizBl0aMAw/8KVMtinHK4lpBx11DBP1zp9o=";
+    mvnHash = "sha256-HVv1mxr3o1whcLVG8eNNSvrhyzFPQDyDhuDPDgbRShQ=";
+    jarName = "galene";
+
+    meta = {
+      description = "Galene video conferencing integration for an Openfire server";
+      homepage = "https://github.com/igniterealtime/openfire-galene-plugin";
+      license = lib.licenses.asl20;
+      teams = with lib.teams; [ ngi ];
+    };
+  }
diff --git a/pkgs/by-name/op/openfire-rest-api-plugin/package.nix b/pkgs/by-name/op/openfire-rest-api-plugin/package.nix
new file mode 100644
index 000000000000..8bd25272d375
--- /dev/null
+++ b/pkgs/by-name/op/openfire-rest-api-plugin/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  maven,
+  fetchFromGitHub,
+  jdk_headless,
+  runCommandLocal,
+  unzip,
+  gnused,
+}:
+
+import ../openfire/mk-plugin.nix
+  {
+    inherit
+      lib
+      maven
+      fetchFromGitHub
+      jdk_headless
+      runCommandLocal
+      unzip
+      gnused
+      ;
+  }
+  {
+    pname = "openfire-rest-api-plugin";
+    owner = "igniterealtime";
+    repo = "openfire-restAPI-plugin";
+    version = "1.12.0";
+    srcHash = "sha256-XA9vBjETcTPgGotZak2v16MsXsZcBZVG6ysFttYq5EU=";
+    mvnHash = "sha256-vz0fpsBkuuML3WKhIEv2rzpkfVyEOVFPnV43da2EBD0=";
+    jarName = "restAPI";
+
+    meta = {
+      description = "Administration of an Openfire server through a REST API";
+      homepage = "https://github.com/igniterealtime/openfire-restAPI-plugin";
+      license = lib.licenses.asl20;
+      teams = with lib.teams; [ ngi ];
+    };
+  }
diff --git a/pkgs/by-name/op/openfire/mk-plugin.nix b/pkgs/by-name/op/openfire/mk-plugin.nix
new file mode 100644
index 000000000000..995e79984841
--- /dev/null
+++ b/pkgs/by-name/op/openfire/mk-plugin.nix
@@ -0,0 +1,85 @@
+# Builds an Openfire plugin from its own Maven project.
+#
+# The tree of the server does not contain its plugins: each one is a separate project
+# whose parent POM is published in `https://igniterealtime.org/archiva/repository/maven/`,
+# and whose `openfire-plugin-assembly` output is the jar that the server loads.
+#
+# The jar is installed into `$out/opt/plugins`, the layout the server reads,
+# so that a plugin can also be merged with the server by `symlinkJoin`.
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
+  # The descriptor inside the jar is the part of the plugin that upstream's own build
+  # produces, so it is what pins the artifact to the source: a tag that does not match
+  # the version it advertises, or an assembly that is not the plugin, is caught here
+  # without a running server.
+  passthru.tests.descriptor =
+    runCommandLocal "${pname}-descriptor-test"
+      {
+        nativeBuildInputs = [
+          unzip
+          gnused
+        ];
+      }
+      ''
+        if ! descriptor="$(unzip -p ${finalAttrs.finalPackage}/opt/plugins/${jarName}.jar plugin.xml)"; then
+          echo "the jar has no plugin.xml descriptor"
+          exit 1
+        fi
+
+        declared="$(printf '%s' "$descriptor" | sed -n 's|.*<version>\(.*\)</version>.*|\1|p' | head --lines=1)"
+        if [ "$declared" != "${version}" ]; then
+          echo "the descriptor declares version '$declared' instead of '${version}'"
+          exit 1
+        fi
+
+        touch $out
+      '';
+
+  meta = {
+    platforms = lib.platforms.all;
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+    teams = with lib.teams; [ ngi ];
+  }
+  // meta;
+})
diff --git a/pkgs/by-name/op/openfire/package.nix b/pkgs/by-name/op/openfire/package.nix
new file mode 100644
index 000000000000..b63c8b0e126e
--- /dev/null
+++ b/pkgs/by-name/op/openfire/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  maven,
+  fetchFromGitHub,
+  jdk_headless,
+  makeWrapper,
+  coreutils,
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
+  # `openfirectl` calls `id` without a path, which does not exist in the sandbox.
+  preBuild = ''
+    substituteInPlace distribution/src/bin/openfirectl \
+      --replace-fail '"$(id -u)"' '"$(${lib.getExe' coreutils "id"} -u)"'
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,opt}
+
+    cp -R ./distribution/target/distribution-base/* $out/opt
+
+    for file in openfire.sh openfirectl; do
+      wrapProgram $out/opt/bin/$file \
+        --set JAVA_HOME ${jdk_headless.home}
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
