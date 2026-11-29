From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] allo: init at 1.2.5
Date: Sun, 29 Nov 2026 15:40:20 +0000
Message-ID: <595086.patch.05c391b831ef@nixpkgs.nixlore.dev>
In-Reply-To: <595086@nixpkgs.nixlore.dev>
References: <595086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595086/commits/05c391b831ef1ebcfb59c44eca4370665e2021d2
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/allo/package.nix | 72 ++++++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/al/allo/package.nix

diff --git a/pkgs/by-name/al/allo/package.nix b/pkgs/by-name/al/allo/package.nix
new file mode 100644
index 000000000000..cb913d8b18bf
--- /dev/null
+++ b/pkgs/by-name/al/allo/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  installFonts,
+  python3,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "allo";
+  version = "1.2.5";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "joshpuckett";
+    repo = "allo";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-uVcH0rLcOy1HPGP/pRxKk+ViuzDUbmwQcA1yv7ir/kY=";
+  };
+
+  postPatch = ''
+    rm -rf fonts
+    substituteInPlace allo.css allo-friendly.css \
+      --replace-fail "./fonts/webfonts/" "./"
+  '';
+
+  nativeBuildInputs = [
+    installFonts
+    (python3.withPackages (
+      ps: with ps; [
+        afdko
+        brotli
+        cffsubr
+        fonttools
+        ufo2ft
+        ufolib2
+        zopfli
+      ]
+    ))
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    python3 build.py
+
+    runHook postBuild
+  '';
+
+  postInstall = ''
+    install -Dm644 allo.css allo-friendly.css -t "$webfont/share/fonts/woff2"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Friendly sans-serif typeface optimized for screens and interfaces";
+    homepage = "https://allo.joshpuckett.me";
+    changelog = "https://github.com/joshpuckett/allo/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.ofl;
+    maintainers = with lib.maintainers; [ moraxyc ];
+    platforms = lib.platforms.all;
+  };
+})
