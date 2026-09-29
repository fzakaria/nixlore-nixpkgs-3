From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] vernissage-push: init at 1.1.1
Date: Tue, 29 Sep 2026 16:27:21 +0000
Message-ID: <568316.patch.42d0e8951b4c@nixpkgs.nixlore.dev>
In-Reply-To: <568316@nixpkgs.nixlore.dev>
References: <568316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568316/commits/42d0e8951b4c832894dce7405af59b85ffc3a005
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vernissage-push/package.nix | 48 +++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/ve/vernissage-push/package.nix

diff --git a/pkgs/by-name/ve/vernissage-push/package.nix b/pkgs/by-name/ve/vernissage-push/package.nix
new file mode 100644
index 000000000000..5e8640c7d5e5
--- /dev/null
+++ b/pkgs/by-name/ve/vernissage-push/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nodejs,
+  nix-update-script,
+}:
+buildNpmPackage (finalAttrs: {
+  pname = "vernissage-push";
+  version = "1.1.1";
+
+  src = fetchFromGitHub {
+    owner = "VernissageApp";
+    repo = "VernissagePush";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5tatZsXjkVdfOO6FgJS6TmW73ml5/7MBp7qt4d3uJ78=";
+  };
+  npmDepsHash = "sha256-WaOPONnXaJSttMjwu+1akDvYghclza/p+XE/wK8o3wI=";
+
+  strictDeps = true;
+
+  dontNpmBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/dist
+    cp -R node_modules ./server.js $out/dist
+
+    makeWrapper ${nodejs}/bin/node $out/bin/VernissagePush \
+      --add-flags "$out/dist/server.js"
+
+    runHook postInstall
+  '';
+
+  __structuredAttrs = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Vernissage push service";
+    homepage = "https://github.com/VernissageApp/VernissagePush";
+    changelog = "https://github.com/VernissageApp/VernissagePush/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ Cameo007 ];
+    mainProgram = "VernissagePush";
+  };
+})
