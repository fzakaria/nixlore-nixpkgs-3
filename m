From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] vernissage-web: init at 1.46.0
Date: Tue, 29 Sep 2026 16:27:20 +0000
Message-ID: <568316.patch.bdb72dce9ba0@nixpkgs.nixlore.dev>
In-Reply-To: <568316@nixpkgs.nixlore.dev>
References: <568316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568316/commits/bdb72dce9ba0c9c4bdec421d6d938ac878395474
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vernissage-web/package.nix | 67 ++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/ve/vernissage-web/package.nix

diff --git a/pkgs/by-name/ve/vernissage-web/package.nix b/pkgs/by-name/ve/vernissage-web/package.nix
new file mode 100644
index 000000000000..cfd312ca1139
--- /dev/null
+++ b/pkgs/by-name/ve/vernissage-web/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  angular-cli,
+  dart-sass,
+  nodejs,
+  nix-update-script,
+}:
+buildNpmPackage (finalAttrs: {
+  pname = "vernissage-web";
+  version = "1.46.0";
+
+  src = fetchFromGitHub {
+    owner = "VernissageApp";
+    repo = "VernissageWeb";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KKoT5UoGWqcNu+AIMvbAefSfWPBdEYXeexmdmgpQp6k=";
+    leaveDotGit = true;
+    postFetch = ''
+      cd "$out"
+      commit=$(git rev-parse --short HEAD) && sed -i -e "s/buildx/$commit/g" src/environments/environment.ts
+    '';
+  };
+  npmDepsHash = "sha256-M08cguGHJZP/PyK4vgvA81B5MPi19EOn/IqLaUbtWtw=";
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    angular-cli
+    dart-sass
+  ];
+
+  # sass-embedded's bundled Dart compiler won't run in the sandbox; use nixpkgs' dart-sass.
+  # https://github.com/sass/embedded-host-node/issues/334
+  preBuild = ''
+    substituteInPlace node_modules/sass-embedded/dist/lib/src/compiler-path.js \
+      --replace-fail 'compilerCommand = (() => {' 'compilerCommand = (() => { return ["dart-sass"];'
+  '';
+
+  buildInputs = [ angular-cli ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp -R dist $out/dist
+
+    makeWrapper ${nodejs}/bin/node $out/bin/VernissageWeb \
+      --add-flags "$out/dist/VernissageWeb/server/server.mjs"
+
+    runHook postInstall
+  '';
+
+  __structuredAttrs = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Vernissage web frontend";
+    homepage = "https://github.com/VernissageApp/VernissageWeb";
+    changelog = "https://github.com/VernissageApp/VernissageWeb/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ Cameo007 ];
+    mainProgram = "VernissageWeb";
+  };
+})
