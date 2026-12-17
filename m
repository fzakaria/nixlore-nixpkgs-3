From: "Saurabh" <jhanjeesaurabh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] opentodo: init at 1.22.2
Date: Thu, 17 Dec 2026 00:44:32 +0000
Message-ID: <603465.patch.baad4cd6e51f@nixpkgs.nixlore.dev>
In-Reply-To: <603465@nixpkgs.nixlore.dev>
References: <603465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603465/commits/baad4cd6e51f1c8945bd49ddcb00f6f92d475007
X-GitHub-Login: Shrub24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217004432.QNZf19NktzQkOEEqoXGKvE066M6d82GaYAuDrmZ7KlE@z>

Assisted-by: Pi (Opus 5.5)
---
 pkgs/by-name/op/opentodo/package.nix | 128 +++++++++++++++++++++++++++
 1 file changed, 128 insertions(+)
 create mode 100644 pkgs/by-name/op/opentodo/package.nix

diff --git a/pkgs/by-name/op/opentodo/package.nix b/pkgs/by-name/op/opentodo/package.nix
new file mode 100644
index 000000000000..0465b63f380e
--- /dev/null
+++ b/pkgs/by-name/op/opentodo/package.nix
@@ -0,0 +1,128 @@
+{
+  lib,
+  buildGoModule,
+  buildNpmPackage,
+  fetchFromGitHub,
+  fetchurl,
+  jq,
+  nix-update-script,
+  nixosTests,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "opentodo";
+  version = "1.22.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "OpenTodoApp";
+    repo = "OpenTodo";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TvrehRNJNvxFuttUrJNGTzlPkS67G7cbEcSa27vXK04=";
+  };
+
+  vendorHash = "sha256-8ncERvllkrc4jWaT5mmXUkhlbf/pla/JDsyn4uwaSDo=";
+
+  subPackages = [ "cmd/opentodo" ];
+
+  # Static, as upstream builds it; the SQLite driver is pure Go.
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=v${finalAttrs.version}"
+  ];
+
+  # Replace upstream's placeholder with the web app, which the binary embeds.
+  preBuild = ''
+    rm -rf internal/web/dist
+    cp -r --no-preserve=mode ${finalAttrs.passthru.web} internal/web/dist
+  '';
+
+  # Keep vendorHash independent of the web app.
+  overrideModAttrs = _: { preBuild = ""; };
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru = {
+    # The release signs the web app's file list, and installed apps that trusted
+    # that signature refuse an unsigned one. The signature stays valid only
+    # while the files it lists are byte for byte the release's.
+    webManifest = fetchurl {
+      url = "https://github.com/OpenTodoApp/OpenTodo/releases/download/v${finalAttrs.version}/opentodo-web-manifest-v${finalAttrs.version}.json";
+      hash = "sha256-9P5GWolwvw1hyKWkzfntPN0VxpbFl3grGZpAhXI8M4E=";
+    };
+
+    web = buildNpmPackage {
+      pname = "opentodo-web";
+      inherit (finalAttrs) version src;
+
+      sourceRoot = "${finalAttrs.src.name}/web";
+      # The build reads docs and fixtures from the whole tree and writes to
+      # ../internal/web/dist, outside the npm root.
+      postUnpack = ''
+        chmod -R u+w "$sourceRoot/.."
+      '';
+
+      npmDepsHash = "sha256-JZnghVJzt6HPrJVTWjVQxgEo1yI4TdGH6e8b4D4DP7A=";
+
+      env.OPENTODO_VERSION = "v${finalAttrs.version}";
+
+      nativeBuildInputs = [ jq ];
+
+      installPhase = ''
+        runHook preInstall
+
+        dist=../internal/web/dist
+        if ! jq -e --slurpfile release ${finalAttrs.passthru.webManifest} \
+          '.format == $release[0].format and .payload == $release[0].payload' \
+          "$dist/app-manifest.json" >/dev/null; then
+          echo "opentodo-web: the built app differs from the files the v${finalAttrs.version} release signs" >&2
+          exit 1
+        fi
+        cp ${finalAttrs.passthru.webManifest} "$dist/app-manifest.json"
+        cp -r "$dist" "$out"
+
+        runHook postInstall
+      '';
+    };
+
+    websign = buildGoModule {
+      pname = "opentodo-websign";
+      inherit (finalAttrs)
+        version
+        src
+        vendorHash
+        env
+        ;
+      subPackages = [ "cmd/websign" ];
+      meta.mainProgram = "websign";
+    };
+
+    # Lets nix-update find the web app's npmDepsHash.
+    inherit (finalAttrs.passthru.web) npmDeps;
+
+    tests.nixos = nixosTests.opentodo;
+
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--custom-dep"
+        "webManifest"
+      ];
+    };
+  };
+
+  meta = {
+    description = "Self-hosted, offline-first task manager with a web app, CalDAV and MCP";
+    homepage = "https://open-todo.app";
+    changelog = "https://github.com/OpenTodoApp/OpenTodo/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ shrub24 ];
+    platforms = lib.platforms.unix;
+    mainProgram = "opentodo";
+  };
+})
