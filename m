From: "Robert Medeiros" <robert@crimeminister.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] jolt: init at 0.8.37
Date: Tue, 17 Nov 2026 02:22:52 +0000
Message-ID: <589285.patch.41c0b3996a49@nixpkgs.nixlore.dev>
In-Reply-To: <589285@nixpkgs.nixlore.dev>
References: <589285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589285/commits/41c0b3996a49f98be83bf7a559f048a2a1174a39
X-GitHub-Login: crimeminister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/jolt/package.nix | 122 +++++++++++++++++++++++++++++++
 1 file changed, 122 insertions(+)
 create mode 100644 pkgs/by-name/jo/jolt/package.nix

diff --git a/pkgs/by-name/jo/jolt/package.nix b/pkgs/by-name/jo/jolt/package.nix
new file mode 100644
index 000000000000..ace545062561
--- /dev/null
+++ b/pkgs/by-name/jo/jolt/package.nix
@@ -0,0 +1,122 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchurl,
+  linkFarm,
+  chez,
+  makeWrapper,
+  pkg-config,
+  xxd,
+  lz4,
+  zlib,
+  ncurses,
+  openssl,
+  cacert,
+  git,
+  unzip,
+  libuuid,
+  libiconv,
+  versionCheckHook,
+}:
+
+let
+  runtimePath = lib.makeBinPath [
+    git
+    unzip
+  ];
+  opensslLibraryPath = lib.makeLibraryPath [ openssl ];
+  cacertFile = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+  # Upstream no longer tracks host/chez/seed/{prelude,image}.ss; pre-fetch the
+  # bootstrap seed pinned in host/chez/stage0.lock for offline reminting.
+  stage0Rev = "51c7848807873f745da5e11c40a428dbc2dacbf3";
+  stage0Dir = linkFarm "jolt-stage0" [
+    {
+      name = "prelude.ss";
+      path = fetchurl {
+        url = "https://raw.githubusercontent.com/jolt-lang/jolt/${stage0Rev}/host/chez/seed/prelude.ss";
+        hash = "sha256-s4l1mz/4QXZ456vBH9eOKKngOIDE50Qgq6JLwIspBlY=";
+      };
+    }
+    {
+      name = "image.ss";
+      path = fetchurl {
+        url = "https://raw.githubusercontent.com/jolt-lang/jolt/${stage0Rev}/host/chez/seed/image.ss";
+        hash = "sha256-JT1JW0uQqX4OwRoiQzAM6RznV3gjzQ6MTkZC/QG20ig=";
+      };
+    }
+  ];
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "jolt";
+  version = "0.8.37";
+
+  src = fetchFromGitHub {
+    owner = "jolt-lang";
+    repo = "jolt";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-iAx51Ic8652X7vOlXrb0pmRXEn9QmR/CdPm6FuEtWOM=";
+    fetchSubmodules = true;
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    chez
+    makeWrapper
+    pkg-config
+    xxd
+  ];
+
+  buildInputs = [
+    lz4
+    zlib
+    ncurses
+    openssl
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ libuuid ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
+
+  env = {
+    JOLT_VERSION = finalAttrs.version;
+  };
+
+  dontConfigure = true;
+
+  buildPhase = ''
+    runHook preBuild
+    JOLT_CHEZ=scheme JOLT_STAGE0_DIR=${stage0Dir} sh host/chez/remint.sh --if-stale
+    scheme --script host/chez/build-jolt.ss release target/release/jolt
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 target/release/jolt $out/bin/jolt
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    wrapProgram "$out/bin/jolt" \
+      --prefix PATH : "${runtimePath}" \
+      --set-default JOLT_OPENSSL_LIBDIR "${opensslLibraryPath}" \
+      --set-default SSL_CERT_FILE "${cacertFile}"
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    description = "Clojure implementation on Chez Scheme";
+    homepage = "https://github.com/jolt-lang/jolt";
+    changelog = "https://github.com/jolt-lang/jolt/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.epl20;
+    maintainers = with lib.maintainers; [
+      crimeminister
+      yogthos
+    ];
+    platforms = lib.platforms.unix;
+    mainProgram = "jolt";
+  };
+})
