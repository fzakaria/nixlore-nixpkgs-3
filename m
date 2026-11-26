From: "Sergey" <merdedok@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] wiki-js_3: init at 3.6.1
Date: Thu, 26 Nov 2026 14:40:30 +0000
Message-ID: <593662.patch.6f15e475e7d1@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/6f15e475e7d158fa54e46b10d7e234c3e112a323
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wiki-js_3/package.nix | 93 +++++++++++++++++++++++++++
 1 file changed, 93 insertions(+)
 create mode 100644 pkgs/by-name/wi/wiki-js_3/package.nix

diff --git a/pkgs/by-name/wi/wiki-js_3/package.nix b/pkgs/by-name/wi/wiki-js_3/package.nix
new file mode 100644
index 000000000000..77612b3e96fb
--- /dev/null
+++ b/pkgs/by-name/wi/wiki-js_3/package.nix
@@ -0,0 +1,93 @@
+{
+  stdenv,
+  nix-update-script,
+  lib,
+  nixosTests,
+  fetchFromGitHub,
+  npm-lockfile-fix,
+  buildNpmPackage,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wiki-js_3";
+  version = "3.6.1";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "requarks";
+    repo = "wiki";
+    rev = finalAttrs.version;
+    hash = "sha256-6FUOG53t1Q18fCNCLg7vBrhBop44ypC5sOzPAcIQ+Cs=";
+
+    postFetch = ''
+      ${lib.getExe npm-lockfile-fix} -r $out/frontend/package-lock.json
+    '';
+  };
+
+  frontend = buildNpmPackage {
+    inherit (finalAttrs) version src;
+    pname = "${finalAttrs.pname}-frontend";
+    sourceRoot = "${finalAttrs.src.name}/frontend";
+    npmDepsHash = "sha256-+l8UgBaRgs4p26HXDNClX4t5P1jEBZWLR+ofXVF3LYA=";
+
+    dontNpmInstall = true;
+
+    preBuild = ''
+      npm pkg set version="$version"
+      substituteInPlace vite.config.js \
+        --replace-fail "../assets" "${placeholder "out"}/assets"
+    '';
+  };
+
+  blocks = buildNpmPackage {
+    inherit (finalAttrs) version src;
+    pname = "${finalAttrs.pname}-blocks";
+    sourceRoot = "${finalAttrs.src.name}/blocks";
+    npmDepsHash = "sha256-0aBGfzuWBuLcVC5bvx7pJzPMpxH5DvS3Gdm69JHZBoo=";
+
+    dontNpmInstall = true;
+    npmBuildFlags = [
+      "--"
+      "-d"
+      "${placeholder "out"}/blocks/compiled"
+    ];
+  };
+
+  backend = buildNpmPackage {
+    inherit (finalAttrs) version src;
+    pname = "${finalAttrs.pname}-backend";
+    sourceRoot = "${finalAttrs.src.name}/backend";
+    npmDepsHash = "sha256-lvHbAMLWuGQSEAw0pxP1Xs7niFkeq0iEbGQxEAbXkMA=";
+
+    dontNpmBuild = true;
+
+    preBuild = ''
+      npm pkg set version="$version"
+    '';
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/blocks
+    cp -r ${finalAttrs.frontend}/assets $out/assets
+    cp -r ${finalAttrs.blocks}/blocks/compiled $out/blocks/compiled
+    cp -r ${finalAttrs.backend}/lib/node_modules/wiki-backend/ $out/backend/
+    cp config.sample.yml $out/config.sample.yml
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    tests = { inherit (nixosTests) wiki-js_3; };
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    homepage = "https://js.wiki/";
+    description = "Modern and powerful wiki app built on Node.js";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ minosimo Merded ];
+  };
+})
