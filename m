From: "Kitsun" <wulpine@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] googlesans{-static}: init at 14.000
Date: Sat, 10 Oct 2026 01:08:04 +0000
Message-ID: <572304.patch.eda79c25f634@nixpkgs.nixlore.dev>
In-Reply-To: <572304@nixpkgs.nixlore.dev>
References: <572304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572304/commits/eda79c25f634d90dd993874ce321647b0e8fab3b
X-GitHub-Login: wulpine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/googlesans-static/package.nix |  7 ++
 pkgs/by-name/go/googlesans/package.nix        | 77 +++++++++++++++++++
 2 files changed, 84 insertions(+)
 create mode 100644 pkgs/by-name/go/googlesans-static/package.nix
 create mode 100644 pkgs/by-name/go/googlesans/package.nix

diff --git a/pkgs/by-name/go/googlesans-static/package.nix b/pkgs/by-name/go/googlesans-static/package.nix
new file mode 100644
index 000000000000..7978a66eff70
--- /dev/null
+++ b/pkgs/by-name/go/googlesans-static/package.nix
@@ -0,0 +1,7 @@
+{
+  googlesans,
+}:
+
+googlesans.override {
+  static = true;
+}
diff --git a/pkgs/by-name/go/googlesans/package.nix b/pkgs/by-name/go/googlesans/package.nix
new file mode 100644
index 000000000000..8a7ce9ff4279
--- /dev/null
+++ b/pkgs/by-name/go/googlesans/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  installFonts,
+  nix-update-script,
+  python3Packages,
+  static ? false,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "googlesans" + lib.optionalString static "-static";
+  version = "14.000";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "googlefonts";
+    repo = "googlesans";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-R/ebkcQu8tH/VZvodCEwLW5A2y83TSQb3yGa81fXKlM=";
+  };
+
+  nativeBuildInputs = [
+    installFonts
+    python3Packages.fontmake
+    python3Packages.fonttools
+    python3Packages.python
+    python3Packages.ufo2ft
+    python3Packages.ufolib2
+    python3Packages.uharfbuzz
+  ]
+  ++ python3Packages.fontmake.optional-dependencies.pathops;
+
+  postPatch = ''
+    # Remove test fonts so that they don't get copied over by installFonts
+    rm docs/old/GoogleSans-Text/Cyrillic/Text/Testing\ TTFs/*
+
+    # Do not append a commit hash to the version
+    substituteInPlace source/Makefile \
+      --replace-fail 'font-v write --sha1 $@' ""
+  '';
+
+  buildFlags = [
+    (if static then "gs-static" else "gs-vf")
+  ];
+
+  preInstall = ''
+    # Remove intermediate fonts so that they don't get copied over by installFonts
+    rm build/GoogleSans/.intermediate/*
+  '';
+
+  # Do nothing, installFonts handles the installation
+  installPhase = ''
+    runHook preInstall
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      # Skip betas and other pre-releases
+      "--use-github-releases"
+    ];
+  };
+
+  meta = {
+    description =
+      "Current generation of Google's brand typeface, with wide language support"
+      + lib.optionalString static " (static fonts)";
+    homepage = "https://fonts.google.com/specimen/Google+Sans";
+    changelog = "https://github.com/googlefonts/googlesans/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.ofl;
+    maintainers = with lib.maintainers; [ wulpine ];
+    platforms = lib.platforms.all;
+  };
+})
