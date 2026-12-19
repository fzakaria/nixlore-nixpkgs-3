From: "zendo" <linzway@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geetree: init at 0.12.0
Date: Sat, 19 Dec 2026 12:18:37 +0000
Message-ID: <604622.patch.c6ff4e60c8cf@nixpkgs.nixlore.dev>
In-Reply-To: <604622@nixpkgs.nixlore.dev>
References: <604622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604622/commits/c6ff4e60c8cfdd9c711a86e24577c7c094d56bf9
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geetree/package.nix | 65 +++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/ge/geetree/package.nix

diff --git a/pkgs/by-name/ge/geetree/package.nix b/pkgs/by-name/ge/geetree/package.nix
new file mode 100644
index 000000000000..dd367b35c626
--- /dev/null
+++ b/pkgs/by-name/ge/geetree/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  dpkg,
+  autoPatchelfHook,
+  libgcc,
+  libglvnd,
+  libxcb,
+  libxkbcommon,
+  vulkan-loader,
+  wayland,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "geetree";
+  version = "0.12.0";
+
+  src = fetchurl {
+    url = "https://github.com/cmzy/geetree/releases/download/v${finalAttrs.version}/GeeTree_amd64.deb";
+    hash = "sha256-S3H28n7RPZAcuy3jEGNATSLFrZ3u/oVFs18t0iuz+9E=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    libgcc.lib
+    libxcb
+    libxkbcommon
+  ];
+
+  runtimeDependencies = [
+    libglvnd
+    vulkan-loader
+    wayland
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    cp -a usr/. $out/
+    runHook postInstall
+  '';
+
+  stripAllList = [ "bin" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Git client for very large repositories, written in Rust with GPUI";
+    homepage = "https://geetree.app";
+    downloadPage = "https://github.com/cmzy/geetree/releases";
+    license = lib.licenses.unfreeRedistributable;
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ zendo ];
+    mainProgram = "geetree";
+  };
+})
