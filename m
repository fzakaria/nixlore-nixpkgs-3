From: "marcodm" <marcodemayda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sumatrapdf: init at 26.12.22
Date: Fri, 25 Dec 2026 00:08:00 +0000
Message-ID: <607090.patch.b18fc3ca66d7@nixpkgs.nixlore.dev>
In-Reply-To: <607090@nixpkgs.nixlore.dev>
References: <607090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607090/commits/b18fc3ca66d7e63cf2ed6efe7ca30222c1b8397f
X-GitHub-Login: marcodemayda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assited-by: Gemini

better match meta.description guidelines

merge

typo
---
 pkgs/by-name/su/sumatrapdf/package.nix | 82 ++++++++++++++++++++++++++
 1 file changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/su/sumatrapdf/package.nix

diff --git a/pkgs/by-name/su/sumatrapdf/package.nix b/pkgs/by-name/su/sumatrapdf/package.nix
new file mode 100644
index 000000000000..bec585349f3e
--- /dev/null
+++ b/pkgs/by-name/su/sumatrapdf/package.nix
@@ -0,0 +1,82 @@
+# TODO some way to auto-update might be nice.
+
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+
+  cairo,
+  curl,
+  fontconfig,
+  gdk-pixbuf,
+  glib,
+  libx11,
+  libxcursor,
+  libxext,
+  libxi,
+  libxrandr,
+  openssl,
+  pango,
+}:
+
+let
+  pname = "sumatrapdf";
+  version = "26.12.22";
+  url = "https://www.sumatrapdfreader.org/dlng/linux/26.12.22/sumatrapdf-${version}-linux-x86_64.tar.xz";
+  hash = "sha256-tpXL65FH0znonTl0QnFV2dLP6hZnfL8D+IecHKceSZY="; # lib.fakeHash;
+in
+stdenv.mkDerivation (finalAttrs: {
+  inherit pname version;
+
+  src = fetchurl {
+    inherit url hash;
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    stdenv.cc.cc.lib
+
+    cairo
+    curl
+    fontconfig
+    gdk-pixbuf
+    glib
+    libx11
+    libxcursor
+    libxext
+    libxi
+    libxrandr
+    openssl
+    pango
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -r usr/. $out
+    # find $out
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Fast, small and customizable multi-format (PDF, EPUB, DjVu, etc...) reader";
+    homepage = "https://www.sumatrapdfreader.org/";
+    license = with lib.licenses; [
+      gpl3Only
+      bsd3
+    ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ marcodemayda ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "sumatrapdf";
+  };
+})
