From: "Kitsun" <wulpine@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] googlesans-flex: init at 6.000
Date: Sat, 10 Oct 2026 01:08:05 +0000
Message-ID: <572304.patch.a6be23531e6c@nixpkgs.nixlore.dev>
In-Reply-To: <572304@nixpkgs.nixlore.dev>
References: <572304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572304/commits/a6be23531e6ca3b45adb4f51fa632f5968b0cfaa
X-GitHub-Login: wulpine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/googlesans-flex/package.nix | 79 +++++++++++++++++++++
 1 file changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/go/googlesans-flex/package.nix

diff --git a/pkgs/by-name/go/googlesans-flex/package.nix b/pkgs/by-name/go/googlesans-flex/package.nix
new file mode 100644
index 000000000000..6b40d1b20e9e
--- /dev/null
+++ b/pkgs/by-name/go/googlesans-flex/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  fontc,
+  installFonts,
+  nix-update-script,
+  python3Packages,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "googlesans-flex";
+  version = "6.000";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "googlefonts";
+    repo = "googlesans-flex";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ziVDaHdAFgcveDFidLed7NyMmnZQ+g4OHOJvMKQ4Vv0=";
+  };
+
+  nativeBuildInputs = [
+    installFonts
+    python3Packages.fonttools
+    python3Packages.gftools
+    python3Packages.python
+  ];
+
+  # gftools propagates ninja which isn't used here
+  dontUseNinjaBuild = true;
+  dontUseNinjaCheck = true;
+  dontUseNinjaInstall = true;
+
+  postPatch = ''
+    # Remove demo fonts so that they don't get copied over by installFonts
+    rm documentation/demo-fonts/*
+
+    # Use dependencies from nixpkgs
+    substituteInPlace Makefile \
+      --replace-fail '$(UV_RUN) gftools' "gftools" \
+      --replace-fail \
+        '$(shell uv run --with-requirements requirements.txt which fontc)' \
+        "${lib.getExe fontc}" \
+      --replace-fail '$(UV_RUN)' "python"
+  '';
+
+  buildFlags = [
+    # Do not append a commit hash to the version
+    "SKIP_FONTV=1"
+    "build"
+  ];
+
+  # Do nothing, installFonts handles the installation
+  installPhase = ''
+    runHook preInstall
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      # Upstream has test tags that look like versions but don't correspond to
+      # any real releases.
+      # Also allows us to skip betas and other pre-releases.
+      "--use-github-releases"
+    ];
+  };
+
+  meta = {
+    description = "Next generation of Google's brand typeface";
+    homepage = "https://fonts.google.com/specimen/Google+Sans+Flex";
+    changelog = "https://github.com/googlefonts/googlesans-flex/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.ofl;
+    maintainers = with lib.maintainers; [ wulpine ];
+    platforms = lib.platforms.all;
+  };
+})
