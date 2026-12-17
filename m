From: =?utf-8?q?Th=C3=A9o_Barnouin?= <theo.barnouin@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] raw2ometiff: 0.10.1
Date: Thu, 17 Dec 2026 08:16:46 +0000
Message-ID: <603569.patch.877fe9f6e45e@nixpkgs.nixlore.dev>
In-Reply-To: <603569@nixpkgs.nixlore.dev>
References: <603569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603569/commits/877fe9f6e45e53c79eccb78d584620fda864e034
X-GitHub-Login: technics3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217081646.MZ6WVEm9MPE65N-xbaIzrBDwsCRWYeQUyYQH1Vu--uk@z>

---
 pkgs/by-name/ra/raw2ometiff/package.nix | 51 +++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/ra/raw2ometiff/package.nix

diff --git a/pkgs/by-name/ra/raw2ometiff/package.nix b/pkgs/by-name/ra/raw2ometiff/package.nix
new file mode 100644
index 000000000000..579502181b01
--- /dev/null
+++ b/pkgs/by-name/ra/raw2ometiff/package.nix
@@ -0,0 +1,51 @@
+{
+  stdenv,
+  lib,
+  makeWrapper,
+  fetchzip,
+  jdk11,
+  bftools,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "raw2ometiff";
+  version = "0.10.1";
+
+  src = fetchzip {
+    url = "https://github.com/glencoesoftware/raw2ometiff/releases/download/v${finalAttrs.version}/raw2ometiff-${finalAttrs.version}.zip";
+    sha256 = "sha256-ZmWXEI3qjBJ9u2+5IDKrx4DmTAkqSao/bORa75li/ko=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [
+    jdk11
+    bftools
+  ];
+
+  installPhase = ''
+    mkdir -p $out/bin $out/lib
+    find . -name "*.jar" -exec cp {} $out/lib/ \;
+
+    mkdir -p $out/lib/config
+    find . -name "logback.xml" -exec cp {} $out/lib/config/logback.xml \;
+
+    cat <<EOF > $out/bin/raw2ometiff
+      #!/bin/sh
+      exec ${jdk11}/bin/java -cp "$out/lib/*:${bftools}/share/java/bioformats_package.jar" com.glencoesoftware.pyramid.PyramidFromDirectoryWriter "\$@"
+    EOF
+
+    chmod +x $out/bin/raw2ometiff
+  '';
+
+  meta = with lib; {
+    description = "Java application to convert a directory of tiles to an OME-TIFF pyramid";
+    homepage = "https://github.com/glencoesoftware/raw2ometiff";
+    license = licenses.gpl2;
+    platforms = platforms.all;
+    sourceProvenance = with sourceTypes; [ binaryBytecode ];
+    maintainers = [ ];
+  };
+})
