From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bifroest: init at 1.1.6
Date: Mon, 09 Nov 2026 16:52:02 +0000
Message-ID: <585575.patch.7441a3ecb8fd@nixpkgs.nixlore.dev>
In-Reply-To: <585575@nixpkgs.nixlore.dev>
References: <585575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585575/commits/7441a3ecb8fd6ac10d26115b9a061e8a449a364d
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://bifroest.engity.org

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/bi/bifroest/package.nix | 154 +++++++++++++++++++++++++++
 1 file changed, 154 insertions(+)
 create mode 100644 pkgs/by-name/bi/bifroest/package.nix

diff --git a/pkgs/by-name/bi/bifroest/package.nix b/pkgs/by-name/bi/bifroest/package.nix
new file mode 100644
index 000000000000..7561f61bfe06
--- /dev/null
+++ b/pkgs/by-name/bi/bifroest/package.nix
@@ -0,0 +1,154 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchzip,
+  bun,
+  jq,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+  zstd,
+  nix-update-script,
+
+  extended ? stdenv.hostPlatform.isLinux && (!stdenv.hostPlatform.isStatic),
+  linux-pam,
+
+  vendor ? "NixOS",
+  strictVersionChecks ? false,
+}:
+buildGoModule (finalAttrs: {
+  pname = "bifroest";
+  version = "1.1.6";
+
+  __structuredAttrs = true;
+
+  # Upstream prepares special scripts meant for downstream source builds, and
+  # using the default git source requires compiling through a different entry
+  # point. (mise-en-place)
+  src = fetchzip {
+    url = "https://github.com/engity-com/bifroest/releases/download/v${finalAttrs.version}/bifroest-source-bundle.tzst";
+    hash = "sha256-o2u6A5aY0DgOQJXxjTEuEV3nLcAeb5PT0xVSzg/QN3s=";
+    nativeBuildInputs = [ zstd ];
+    stripRoot = false;
+    extension = "tgz";
+  };
+
+  vendorHash = null;
+
+  node_modules = stdenv.mkDerivation {
+    pname = "${finalAttrs.pname}-node_modules";
+    inherit (finalAttrs) version src;
+
+    nativeBuildInputs = [
+      bun
+      writableTmpDirAsHomeHook
+    ];
+
+    dontConfigure = true;
+
+    buildPhase = ''
+      runHook preBuild
+
+      cd web/
+
+      bun install \
+        --backend=copyfile \
+        --cpu="*" \
+        --frozen-lockfile \
+        --ignore-scripts \
+        --no-progress \
+        --os="*"
+
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out
+      find . -type d -name node_modules -exec cp -R --parents {} $out \;
+
+      runHook postInstall
+    '';
+
+    dontFixup = true;
+
+    outputHash = "sha256-zUYqfZa7GAk7tfuuoiYcBQEjUTtoBEt+iDAW0yJ9lsM=";
+    outputHashMode = "recursive";
+  };
+
+  nativeBuildInputs = [
+    bun
+    jq
+  ];
+
+  buildInputs = lib.optionals extended [
+    linux-pam
+  ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  versionCheckProgramArg = "version";
+
+  doInstallCheck = true;
+
+  # Handled by the build phase.
+  dontInstall = true;
+
+  # Upstream has a bespoke build system, which is incompatible
+  # with buildGoModule's checkPhase.
+  doCheck = false;
+
+  preConfigure = ''
+    export SOURCE_DATE_EPOCH=$(jq .sourceDateEpoch source-bundle.json)
+    ${lib.optionalString (!strictVersionChecks) "export BIFROEST_SKIP_TOOL_VERSION_CHECKS=1"}
+
+    cp -R ${finalAttrs.node_modules}/. web/
+    patchShebangs web/node_modules
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    ./build.sh ${
+      lib.cli.toCommandLineShellGNU { } {
+        os = stdenv.hostPlatform.go.GOOS;
+        arch = stdenv.hostPlatform.go.GOARCH;
+        arm = if (stdenv.hostPlatform.go.GOARM != "") then stdenv.hostPlatform.go.GOARM else false;
+        edition = if extended then "extended" else "generic";
+        output = "${placeholder "out"}/bin/bifroest";
+        skip-web-install = true;
+        inherit vendor;
+      }
+    }
+
+    runHook postBuild
+  '';
+
+  preFixup = ''
+    mkdir -p $out/share/bifroest
+    mv $out/bin/bifroest.third-party-notices.txt $out/share/bifroest/THIRD_PARTY_NOTICES.txt
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "SSH server and gateway for standard SSH clients and browers featuring OIDC Device Authorization, Docker/Kubernetes sessions, verifiable audit and recording";
+    homepage = "https://bifroest.engity.org";
+    license = with lib.licenses; [
+      # Bifroest.
+      asl20
+      # Bundled dependencies.
+      mit
+      isc
+      bsd3
+      bsd2
+      mpl20
+    ];
+    maintainers = with lib.maintainers; [ sigmasquadron ];
+    platforms = lib.platforms.all;
+    mainProgram = "bifroest";
+  };
+})
