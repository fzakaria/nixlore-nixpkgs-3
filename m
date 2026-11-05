From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] mesh-llmPlugins: test that every plugin starts with mesh-llm
Date: Thu, 05 Nov 2026 10:37:33 +0000
Message-ID: <583566.patch.3d902d0a3fd1@nixpkgs.nixlore.dev>
In-Reply-To: <583566@nixpkgs.nixlore.dev>
References: <583566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583566/commits/3d902d0a3fd1deb961a8cac7157e7b6e40d1f189
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/me/mesh-llm/package.nix          |  3 +
 .../me/mesh-llm/plugins/capsules/package.nix  |  2 +
 .../plugins/openai-endpoint/package.nix       |  4 +
 .../me/mesh-llm/plugins/starts-test.nix       | 79 +++++++++++++++++++
 4 files changed, 88 insertions(+)
 create mode 100644 pkgs/by-name/me/mesh-llm/plugins/starts-test.nix

diff --git a/pkgs/by-name/me/mesh-llm/package.nix b/pkgs/by-name/me/mesh-llm/package.nix
index 5615a267f128..89b34018c0fc 100644
--- a/pkgs/by-name/me/mesh-llm/package.nix
+++ b/pkgs/by-name/me/mesh-llm/package.nix
@@ -6,6 +6,7 @@
   fetchFromGitHub,
   fetchPnpmDeps,
   cacert,
+  callPackage,
   aws-lc,
   makeBinaryWrapper,
   nodejs,
@@ -225,6 +226,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
       # Upstream's package QA (Mesh-LLM/mesh-packaging): mesh-llm lists the
       # bundle it is built with.
       runtime-discovery = runtimeDiscovery finalAttrs.finalPackage runtime;
+      # Every plugin of mesh-llmPlugins starts with this mesh-llm.
+      plugins = callPackage ./plugins/starts-test.nix { mesh-llm = finalAttrs.finalPackage; };
       # Upstream's package QA (Mesh-LLM/mesh-packaging): a client reaches
       # readiness offline and stops cleanly on SIGINT.
       client-ready =
diff --git a/pkgs/by-name/me/mesh-llm/plugins/capsules/package.nix b/pkgs/by-name/me/mesh-llm/plugins/capsules/package.nix
index f5710b249da2..74bdf718377b 100644
--- a/pkgs/by-name/me/mesh-llm/plugins/capsules/package.nix
+++ b/pkgs/by-name/me/mesh-llm/plugins/capsules/package.nix
@@ -7,6 +7,7 @@
   pkg-config,
   sqlite,
   nix-update-script,
+  mesh-llm,
 }:
 
 let
@@ -69,6 +70,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # The name the plugin reports to the host, which must match its [[plugin]] entry.
     pluginName = "capsules";
     updateScript = nix-update-script { };
+    tests.starts = mesh-llm.tests.plugins;
   };
 
   meta = {
diff --git a/pkgs/by-name/me/mesh-llm/plugins/openai-endpoint/package.nix b/pkgs/by-name/me/mesh-llm/plugins/openai-endpoint/package.nix
index dfc03a2c3e28..af9d24021711 100644
--- a/pkgs/by-name/me/mesh-llm/plugins/openai-endpoint/package.nix
+++ b/pkgs/by-name/me/mesh-llm/plugins/openai-endpoint/package.nix
@@ -7,6 +7,7 @@
   pkg-config,
   openssl,
   nix-update-script,
+  mesh-llm,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -34,6 +35,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # The name the plugin reports to the host, which must match its [[plugin]] entry.
     pluginName = "openai-endpoint";
     updateScript = nix-update-script { };
+    # Without a server URL the plugin has nothing to attach and the test node has no server.
+    testSettings.settings.url = "http://127.0.0.1:8000/v1";
+    tests.starts = mesh-llm.tests.plugins;
   };
 
   meta = {
diff --git a/pkgs/by-name/me/mesh-llm/plugins/starts-test.nix b/pkgs/by-name/me/mesh-llm/plugins/starts-test.nix
new file mode 100644
index 000000000000..03963aca91f4
--- /dev/null
+++ b/pkgs/by-name/me/mesh-llm/plugins/starts-test.nix
@@ -0,0 +1,79 @@
+# Starts mesh-llm offline with every plugin of mesh-llmPlugins, configured as
+# services.mesh-llm.plugins does, and waits until the host reports each running.
+{
+  lib,
+  runCommand,
+  formats,
+  curl,
+  jq,
+  mesh-llm,
+  mesh-llmPlugins,
+}:
+
+let
+  plugins = lib.filter lib.isDerivation (lib.attrValues mesh-llmPlugins);
+  names = map (p: p.pluginName) plugins;
+  # Darwin builds share the network. Ports from mesh-llm and the plugins keep
+  # any other version of this test off this one's ports.
+  inputs = builtins.unsafeDiscardStringContext (toString ([ mesh-llm ] ++ plugins));
+  offset = lib.mod (lib.fromHexString (
+    builtins.substring 0 4 (builtins.hashString "sha256" inputs)
+  )) 1000;
+  port = base: toString (base + offset);
+  config = (formats.toml { }).generate "mesh-llm-config.toml" {
+    version = 1;
+    plugin = map (
+      p:
+      {
+        name = p.pluginName;
+        command = lib.getExe p;
+      }
+      # What a plugin needs to start at all, such as the URL of its server.
+      // p.testSettings or { }
+    ) plugins;
+  };
+in
+runCommand "mesh-llm-plugins-start"
+  {
+    nativeBuildInputs = [
+      mesh-llm
+      curl
+      jq
+    ];
+    # The node binds its API, console and mesh ports on localhost.
+    __darwinAllowLocalNetworking = true;
+    # On Darwin, iroh's interface detection reads ICU data from the system, as for mesh-llm.
+    sandboxProfile = ''
+      (allow file-read* (subpath "/usr/share/icu"))
+    '';
+  }
+  ''
+    export HOME=$TMPDIR/home XDG_CACHE_HOME=$TMPDIR/cache XDG_CONFIG_HOME=$TMPDIR/config
+    export XDG_STATE_HOME=$TMPDIR/state MESH_LLM_NATIVE_RUNTIME_CACHE_DIR=$TMPDIR/runtimes
+    export MESH_LLM_NO_RUNTIME_DOWNLOAD=1
+    install -D -m 0600 ${config} $HOME/.mesh-llm/config.toml
+    mesh-llm serve --headless --log-format json \
+      --port ${port 21000} --console ${port 23000} --bind-port ${port 25000} > serve.jsonl 2>&1 &
+    pid=$!
+    trap '[ -e $out ] || cat serve.jsonl' EXIT
+    running() {
+      curl -fsS http://127.0.0.1:${port 23000}/api/plugins \
+        | jq -e --arg n "$1" 'map(select(.name == $n))[0].status == "running"' > /dev/null
+    }
+    for name in ${lib.escapeShellArgs names}; do
+      for _ in $(seq 240); do
+        running "$name" && break
+        kill -0 $pid || { echo "mesh-llm exited before $name was running" >&2; exit 1; }
+        sleep 0.5
+      done
+      running "$name" || { echo "$name not running within 2 minutes" >&2; exit 1; }
+      echo "$name is running"
+    done
+    # A plugin that crashed while the later ones started counts too.
+    for name in ${lib.escapeShellArgs names}; do
+      running "$name" || { echo "$name stopped running" >&2; exit 1; }
+    done
+    kill -INT $pid
+    timeout 30 tail --pid=$pid -f /dev/null || { echo "mesh-llm did not stop after SIGINT" >&2; exit 1; }
+    touch $out
+  ''
