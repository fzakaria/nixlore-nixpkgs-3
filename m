From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] banana-accounting: drop
Date: Fri, 18 Dec 2026 20:41:38 +0000
Message-ID: <604393.patch.5336d86fcb68@nixpkgs.nixlore.dev>
In-Reply-To: <604393@nixpkgs.nixlore.dev>
References: <604393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604393/commits/5336d86fcb68dac87ee67e96ee9ce600297831a0
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/banana-accounting/package.nix | 67 -------------------
 1 file changed, 67 deletions(-)
 delete mode 100644 pkgs/by-name/ba/banana-accounting/package.nix

diff --git a/pkgs/by-name/ba/banana-accounting/package.nix b/pkgs/by-name/ba/banana-accounting/package.nix
deleted file mode 100644
index bbdf31e2a98a..000000000000
--- a/pkgs/by-name/ba/banana-accounting/package.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  autoPatchelfHook,
-  wrapGAppsHook3,
-  cairo,
-  e2fsprogs,
-  gmp,
-  gtk3,
-  libGL,
-  libx11,
-  libgcrypt,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "banana-accounting";
-  version = "10.1.24";
-
-  srcs = fetchurl {
-    url = "https://web.archive.org/web/20250416013207/https://www.banana.ch/accounting/files/bananaplus/exe/bananaplus.tgz";
-    hash = "sha256-5GewPGOCyeS6faL8aMUZ/JDUUn2PGuur0ws/7nlNX6M=";
-  };
-
-  sourceRoot = ".";
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    cairo
-    e2fsprogs
-    gmp
-    gtk3
-    (lib.getLib stdenv.cc.cc)
-    libGL
-    libx11
-    libgcrypt
-  ];
-
-  dontConfigure = true;
-
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/opt $out/bin $out/share
-    cp -r . $out/opt/banana-accounting
-    ln -s $out/opt/banana-accounting/usr/bin/bananaplus $out/bin/bananaplus
-    ln -s $out/opt/banana-accounting/usr/share/applications $out/share/applications
-    ln -s $out/opt/banana-accounting/usr/share/icons $out/share/icons
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Accounting Software for small companies, associations and individuals";
-    homepage = "https://www.banana.ch";
-    license = lib.licenses.unfree;
-    platforms = [ "x86_64-linux" ];
-    maintainers = with lib.maintainers; [ jacg ];
-    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-  };
-})
