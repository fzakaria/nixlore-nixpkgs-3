From: "zendo" <linzway@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geetree: init at 0.10.0
Date: Sat, 19 Dec 2026 12:18:37 +0000
Message-ID: <604622.patch.8f4475e2acdc@nixpkgs.nixlore.dev>
In-Reply-To: <604622@nixpkgs.nixlore.dev>
References: <604622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604622/commits/8f4475e2acdc99a66b31db5820a3c65a558169aa
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geetree/package.nix | 63 +++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/ge/geetree/package.nix

diff --git a/pkgs/by-name/ge/geetree/package.nix b/pkgs/by-name/ge/geetree/package.nix
new file mode 100644
index 000000000000..aa845ba101cb
--- /dev/null
+++ b/pkgs/by-name/ge/geetree/package.nix
@@ -0,0 +1,63 @@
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
+  version = "0.10.0";
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    url = "https://github.com/cmzy/geetree/releases/download/v${finalAttrs.version}/GeeTree_amd64.deb";
+    hash = "sha256-3ZHAWcOL+pfSJAR8aFf+3h/NSQz92PKv6/EXznWEPqs=";
+  };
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
