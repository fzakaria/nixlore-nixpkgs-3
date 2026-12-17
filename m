From: "Saurabh" <jhanjeesaurabh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] opentodo: init at 1.25.1
Date: Thu, 17 Dec 2026 00:44:32 +0000
Message-ID: <603465.patch.2f89fc0df41a@nixpkgs.nixlore.dev>
In-Reply-To: <603465@nixpkgs.nixlore.dev>
References: <603465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603465/commits/2f89fc0df41ad099cb01d9eab984e07fba6eaab8
X-GitHub-Login: Shrub24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (Opus 5.5)
---
 pkgs/by-name/op/opentodo/package.nix | 128 +++++++++++++++++++++++++++
 1 file changed, 128 insertions(+)
 create mode 100644 pkgs/by-name/op/opentodo/package.nix

diff --git a/pkgs/by-name/op/opentodo/package.nix b/pkgs/by-name/op/opentodo/package.nix
new file mode 100644
index 000000000000..b82085d5aba5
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
+  version = "1.25.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "OpenTodoApp";
+    repo = "OpenTodo";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-orzDARwLsIN2W26OLJkIxzZr3JZ5UwRR6hGdubxRQ3s=";
+  };
+
+  vendorHash = "sha256-vJWRSoPZjwtVrAPTGFRA6s+jA8pIGL0CJWherZniORc=";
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
+      hash = "sha256-2Qp3Zx8sod0H1aPwA/8HmFrdS5rLNUD0VWu6Byyjd8U=";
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
+      npmDepsHash = "sha256-zLphy+AdGEo5cRiXBmeaFe+vMdGJJpOXdEXHzNN/w9E=";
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
