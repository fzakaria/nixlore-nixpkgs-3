From: "Nathan Henrie" <nate@n8henrie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] notational-velocity: init at 2.5.2
Date: Sun, 27 Dec 2026 18:03:22 +0000
Message-ID: <608150.patch.22c17529e793@nixpkgs.nixlore.dev>
In-Reply-To: <608150@nixpkgs.nixlore.dev>
References: <608150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608150/commits/22c17529e793062dc1551dfe25549cd22305cf43
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: ChatGPT 6.2 Sol, with subsequent manual simplification, testing, and refinement
---
 .../no/notational-velocity/package.nix        | 53 +++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/no/notational-velocity/package.nix

diff --git a/pkgs/by-name/no/notational-velocity/package.nix b/pkgs/by-name/no/notational-velocity/package.nix
new file mode 100644
index 000000000000..86cd457b5abd
--- /dev/null
+++ b/pkgs/by-name/no/notational-velocity/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  xcbuildHook,
+  fetchFromGitHub,
+  ibtool,
+  apple-sdk_26,
+  zlib,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "notational-velocity";
+  version = "2.5.2";
+  src = fetchFromGitHub {
+    owner = "scrod";
+    repo = "nv";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-4GtsKxthmLBgpxg4aT2ky/VZVbrrFuYeYBkXHpGbjuo=";
+  };
+
+  nativeBuildInputs = [
+    xcbuildHook
+    ibtool
+  ];
+  buildInputs = [
+    apple-sdk_26
+    zlib
+  ];
+  xcbuildFlags = [
+    "-configuration"
+    "Deployment"
+  ];
+
+  postPatch = ''
+    substituteInPlace Notation.xcodeproj/project.pbxproj \
+      --replace-fail 'lastKnownFileType = image.png;' 'lastKnownFileType = file;' \
+      --replace-fail 'lastKnownFileType = image.tiff;' 'lastKnownFileType = file;'
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out/Applications"
+    cp -a "Products/Deployment/Notational Velocity.app" "$out/Applications/"
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Modeless, mouseless Mac OS X note-taking application";
+    homepage = "https://notational.net/";
+    changelog = "https://github.com/scrod/nv/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ n8henrie ];
+  };
+})
