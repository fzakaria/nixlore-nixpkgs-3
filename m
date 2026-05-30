From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] elasticsearch8: init at 8.19.25
Date: Sat, 30 May 2026 12:43:22 +0000
Message-ID: <525946.patch.68b4bb9fd21c@nixpkgs.nixlore.dev>
In-Reply-To: <525946@nixpkgs.nixlore.dev>
References: <525946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525946/commits/68b4bb9fd21cc82caaa0bbe4fd60089346e1f055
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Elasticsearch can upgrade to 9.x only from 8.x.

Signed-off-by: cinereal <cinereal@riseup.net>
Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_017HyDVPqU9bvNVjMiv6yPnV
---
 .../el/elasticsearch8/elasticsearch-env.patch |  37 +++++++
 pkgs/by-name/el/elasticsearch8/package.nix    | 100 ++++++++++++++++++
 2 files changed, 137 insertions(+)
 create mode 100644 pkgs/by-name/el/elasticsearch8/elasticsearch-env.patch
 create mode 100644 pkgs/by-name/el/elasticsearch8/package.nix

diff --git a/pkgs/by-name/el/elasticsearch8/elasticsearch-env.patch b/pkgs/by-name/el/elasticsearch8/elasticsearch-env.patch
new file mode 100644
index 000000000000..e7293782150e
--- /dev/null
+++ b/pkgs/by-name/el/elasticsearch8/elasticsearch-env.patch
@@ -0,0 +1,37 @@
+--- a/bin/elasticsearch-env
++++ b/bin/elasticsearch-env
+@@ -19,18 +19,25 @@
+   fi
+ done
+ 
+-# determine Elasticsearch home; to do this, we strip from the path until we find
+-# bin, and then strip bin (there is an assumption here that there is no nested
+-# directory under bin also named bin)
+-ES_HOME=`dirname "$SCRIPT"`
++# determine the install directory; to do this, we strip from the path until we
++# find bin, and then strip bin (there is an assumption here that there is no
++# nested directory under bin also named bin)
++ES_INSTALL_DIR=`dirname "$SCRIPT"`
+ 
+-# now make ES_HOME absolute
+-ES_HOME=`cd "$ES_HOME"; pwd`
++# now make ES_INSTALL_DIR absolute
++ES_INSTALL_DIR=`cd "$ES_INSTALL_DIR"; pwd`
+ 
+-while [ "`basename "$ES_HOME"`" != "bin" ]; do
+-  ES_HOME=`dirname "$ES_HOME"`
++while [ "`basename "$ES_INSTALL_DIR"`" != "bin" ]; do
++  ES_INSTALL_DIR=`dirname "$ES_INSTALL_DIR"`
+ done
+-ES_HOME=`dirname "$ES_HOME"`
++ES_INSTALL_DIR=`dirname "$ES_INSTALL_DIR"`
++
++# keep an ES_HOME from the environment: the NixOS module sets it to the data
++# directory, because the install directory is in the read-only Nix store
++ES_HOME="${ES_HOME:-$ES_INSTALL_DIR}"
++
++# use the JDK from Nixpkgs unless the environment selects a different one
++ES_JAVA_HOME="${ES_JAVA_HOME:-@jdk@}"
+ 
+ # now set the path to java
+ if [ ! -z "$ES_JAVA_HOME" ]; then
diff --git a/pkgs/by-name/el/elasticsearch8/package.nix b/pkgs/by-name/el/elasticsearch8/package.nix
new file mode 100644
index 000000000000..15e29c764fd0
--- /dev/null
+++ b/pkgs/by-name/el/elasticsearch8/package.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  replaceVars,
+  makeWrapper,
+  bash,
+  util-linuxMinimal,
+  gnugrep,
+  coreutils,
+  autoPatchelfHook,
+  zlib,
+  jdk25_headless,
+  versionCheckHook,
+}:
+
+let
+  info = lib.splitString "-" stdenv.hostPlatform.system;
+  arch = lib.elemAt info 0;
+  plat = lib.elemAt info 1;
+  hashes = {
+    x86_64-linux = "sha512-hgj4DQNyljGxJ27S8Of+ana/jGA8bNAz+1MSFM5O6qwgMRTk8DojLWBsJIxGUKpx7eu8Zv06qDtK7/1QOEjKNA==";
+    aarch64-linux = "sha512-dEBWBGyAtvCPxyGmCQQHFu92LtQGz1gA+3O2nBBBqkyrJp7p6w9bZ0VnkB27Vv9xUssyd47ElhLMZdPl4EGlAw==";
+    aarch64-darwin = "sha512-fkNT0mhFQz5G497DieAohC1MpUqHu5jUg3wT8Bk+WBvCcdq9C0tH1XvNJSM3AdFOs5LmJwaUa/rtoDc1GW999A==";
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "elasticsearch";
+  version = "8.19.25";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchurl {
+    url = "https://artifacts.elastic.co/downloads/elasticsearch/${finalAttrs.pname}-${finalAttrs.version}-${plat}-${arch}.tar.gz";
+    hash = hashes.${stdenv.hostPlatform.system} or (throw "Unknown architecture");
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+  ]
+  ++ lib.optional (!stdenv.hostPlatform.isDarwin) autoPatchelfHook;
+
+  buildInputs = [
+    bash
+    util-linuxMinimal
+    zlib
+  ];
+
+  runtimeDependencies = [ zlib ];
+
+  patches = [
+    (replaceVars ./elasticsearch-env.patch { jdk = jdk25_headless; })
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -R bin config lib modules plugins $out
+
+    chmod +x $out/bin/*
+
+    wrapProgram $out/bin/elasticsearch \
+      --prefix PATH : "${
+        lib.makeBinPath [
+          util-linuxMinimal
+          coreutils
+          gnugrep
+        ]
+      }"
+
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  meta = {
+    description = "Open Source, Distributed, RESTful Search Engine";
+    sourceProvenance = with lib.sourceTypes; [
+      binaryBytecode
+      binaryNativeCode
+    ];
+    license =
+      with lib.licenses;
+      OR [
+        agpl3Only
+        elastic20
+        sspl
+      ];
+    platforms = lib.attrNames hashes;
+    maintainers = with lib.maintainers; [
+      kiara
+      basvandijk
+    ];
+    mainProgram = "elasticsearch";
+  };
+})
