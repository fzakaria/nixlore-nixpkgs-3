From: "zendo" <linzway@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geetree: init at 0.10.0
Date: Sat, 19 Dec 2026 12:18:37 +0000
Message-ID: <604622.patch.aa7447dbe797@nixpkgs.nixlore.dev>
In-Reply-To: <604622@nixpkgs.nixlore.dev>
References: <604622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604622/commits/aa7447dbe79755837d353d202b1a4610eb3a296d
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219121837.syl1OtyfGbnO-evPfH4h1gVr-BAHGtpCsRYlO1C3dco@z>

---
 pkgs/by-name/ge/geetree/package.nix | 65 +++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/ge/geetree/package.nix

diff --git a/pkgs/by-name/ge/geetree/package.nix b/pkgs/by-name/ge/geetree/package.nix
new file mode 100644
index 000000000000..e5bda9643537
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
+  version = "0.10.0";
+
+  src = fetchurl {
+    url = "https://github.com/cmzy/geetree/releases/download/v${finalAttrs.version}/GeeTree_amd64.deb";
+    hash = "sha256-3ZHAWcOL+pfSJAR8aFf+3h/NSQz92PKv6/EXznWEPqs=";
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
