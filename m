From: "Gabriel Santos" <git@gs-101.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] any2nix-website: init at 0.1.8
Date: Fri, 25 Dec 2026 20:02:34 +0000
Message-ID: <607358.patch.e01b87957b4e@nixpkgs.nixlore.dev>
In-Reply-To: <607358@nixpkgs.nixlore.dev>
References: <607358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607358/commits/e01b87957b4e7ed96031fcca2fad9fa0c9d7fac6
X-GitHub-Login: gs-101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225200234.7zLgerqDN3OKnywOz20vpGl0QkCgOD9Pl-Xc9Ecvqlk@z>

---
 pkgs/by-name/an/any2nix-website/package.nix | 71 +++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/an/any2nix-website/package.nix

diff --git a/pkgs/by-name/an/any2nix-website/package.nix b/pkgs/by-name/an/any2nix-website/package.nix
new file mode 100644
index 000000000000..c7694950725a
--- /dev/null
+++ b/pkgs/by-name/an/any2nix-website/package.nix
@@ -0,0 +1,71 @@
+{
+  bun,
+  fetchFromTangled,
+  lib,
+  nix-update-script,
+  rustPlatform,
+  stdenvNoCC,
+  writableTmpDirAsHomeHook,
+}:
+let
+  pname = "any2nix-website";
+  version = "0.1.8";
+
+  src = fetchFromTangled {
+    did = "did:plc:6apx5fp53feyw3wp45cs3qm3";
+    tag = "${pname}-v${version}";
+    hash = "sha256-RfRxb1nSWbrLBt1/Pqu4wcqPlNac94J6GhtwWUzqxYg=";
+  };
+
+  node_modules = stdenvNoCC.mkDerivation {
+    pname = "${pname}-node_modules";
+    inherit version;
+    src = "${src}/any2nix-website";
+    nativeBuildInputs = [
+      bun
+      writableTmpDirAsHomeHook
+    ];
+    dontConfigure = true;
+    dontFixup = true;
+    buildPhase = ''
+      bun install --frozen-lockfile --no-progress
+    '';
+    installPhase = ''
+      mkdir -p $out
+      cp -r node_modules $out/
+    '';
+    outputHash = "sha256-uQwopz6lzrGXXFezOtG/z+WUSUQxnP0GTHLAIazcBqw=";
+    outputHashAlgo = "sha256";
+    outputHashMode = "recursive";
+  };
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  inherit pname version src;
+  __structuredAttrs = true;
+  cargoHash = "sha256-k+7FXcyn5hdW3da9xFMePaZZ90ET3zrq0HtSHgGdS0I=";
+  buildAndTestSubdir = "any2nix-website";
+  nativeBuildInputs = [
+    bun
+    writableTmpDirAsHomeHook
+  ];
+  preBuild = ''
+    cp -r --no-preserve=mode ${node_modules}/node_modules any2nix-website/
+    cd any2nix-website
+    bun build assets/js/index.js --outdir dist --minify
+    bun build assets/css/index.css --outdir dist --minify
+    rm -rf node_modules
+    cd ..
+  '';
+  passthru.updateScript = nix-update-script { };
+  meta = {
+    description = "Web interface for translating from various formats to Nix.";
+    homepage = "https://tangled.org/gs-101.dev/any2nix";
+    license = with lib.licenses; [
+      gpl3Plus
+    ];
+    mainProgram = "any2nix-website";
+    maintainers = with lib.maintainers; [
+      gs-101
+    ];
+  };
+})
