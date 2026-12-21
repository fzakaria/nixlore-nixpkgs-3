From: "Uzlkav" <177883133+Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] db48x: init at v0.10.0
Date: Mon, 21 Dec 2026 20:47:10 +0000
Message-ID: <605705.patch.752eacb80b96@nixpkgs.nixlore.dev>
In-Reply-To: <605705@nixpkgs.nixlore.dev>
References: <605705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605705/commits/752eacb80b961f244e2e5b14ff78e82147627520
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/db48x/package.nix | 93 +++++++++++++++++++++++++++++++
 1 file changed, 93 insertions(+)
 create mode 100644 pkgs/by-name/db/db48x/package.nix

diff --git a/pkgs/by-name/db/db48x/package.nix b/pkgs/by-name/db/db48x/package.nix
new file mode 100644
index 000000000000..7b5dfdec98d5
--- /dev/null
+++ b/pkgs/by-name/db/db48x/package.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+
+  bash,
+  coreutils,
+  gnumake,
+  pkg-config,
+
+  clang,
+  freetype,
+  git,
+  libGL,
+  qt6Packages,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "db48x";
+  version = "0.10.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    fetchSubmodules = true;
+    owner = "c3d";
+    repo = "db48x";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-x5UJcwiDqV1ju9GROVKFcQkrJFJot6j3HEFti/u0Erk=";
+  };
+
+  postPatch = ''
+    patchShebangs recorder/ tools/ dmcp/
+    substituteInPlace recorder/make-it-quick/rules.mk \
+        --replace-fail "/bin/date" "${coreutils}/bin/date"
+    substituteInPlace recorder/make-it-quick/config.mk \
+        --replace-fail "/bin/echo" "${coreutils}/bin/echo"
+  '';
+
+  nativeBuildInputs = [
+    bash
+    coreutils
+    freetype
+    git
+
+    gnumake
+    pkg-config
+    qt6Packages.qtbase
+    qt6Packages.qtdeclarative
+    qt6Packages.qtmultimedia
+    qt6Packages.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    freetype
+    libGL
+    qt6Packages.qtbase
+    qt6Packages.qtdeclarative
+    qt6Packages.qtmultimedia
+  ];
+
+  preBuild = ''
+    export MAKEFLAGS+="-j $NIX_BUILD_CORES"
+  '';
+
+  makeFlags = "sims";
+
+  installPhase = ''
+    runHook preInstall
+    install -D db48x $out/bin/db48x
+    install -D db50x $out/bin/db50x
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex=v(.*)"
+    ];
+  };
+
+  meta = {
+    description = "RPL runtime for the DM42 calculator, in the spirit of HP48/49/50";
+    homepage = "https://github.com/c3d/db48x";
+    changelog = "https://github.com/c3d/db48x/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.lgpl3;
+    maintainers = with lib.maintainers; [
+      uzlkav
+    ];
+    mainProgram = "db48x";
+    platforms = lib.platforms.unix;
+  };
+})
