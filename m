From: =?utf-8?q?Th=C3=A9o_Barnouin?= <theo.barnouin@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] feat: add bioformats2raw
Date: Wed, 16 Dec 2026 16:29:39 +0000
Message-ID: <603260.patch.39dfdc332ffd@nixpkgs.nixlore.dev>
In-Reply-To: <603260@nixpkgs.nixlore.dev>
References: <603260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603260/commits/39dfdc332ffde1a445ec2e6a1160fef2589c8621
X-GitHub-Login: technics3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bioformats2raw/package.nix | 46 ++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/bi/bioformats2raw/package.nix

diff --git a/pkgs/by-name/bi/bioformats2raw/package.nix b/pkgs/by-name/bi/bioformats2raw/package.nix
new file mode 100644
index 000000000000..5352a2b48358
--- /dev/null
+++ b/pkgs/by-name/bi/bioformats2raw/package.nix
@@ -0,0 +1,46 @@
+{
+  stdenv,
+  lib,
+  makeWrapper,
+  fetchzip,
+  jdk11,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bioformats2raw";
+  version = "0.14.0";
+
+  src = fetchzip {
+    url = "https://github.com/glencoesoftware/bioformats2raw/releases/download/v${finalAttrs.version}/bioformats2raw-${finalAttrs.version}.zip";
+    sha256 = "sha256-c8m7VtoO+GFUnrAP4a+i1zXccw9XfKILBhsA9i02KbE=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ jdk11 ];
+
+  installPhase = ''
+        mkdir -p $out/bin $out/lib
+        
+        if [ -d "bioformats2raw-${finalAttrs.version}" ]; then
+          cp -r bioformats2raw-${finalAttrs.version}/* $out/lib/
+        else
+          cp -r . $out/lib/
+        fi
+        
+        cat <<EOF > $out/bin/bioformats2raw
+    #!${stdenv.cc}/bin/sh
+    export JAVA_OPTS="--add-opens java.base/java.lang=ALL-UNNAMED"
+    exec ${jdk11}/bin/java \$JAVA_OPTS -jar $out/lib/bioformats2raw-${finalAttrs.version}.jar "\$@"
+    EOF
+        chmod +x $out/bin/bioformats2raw
+  '';
+
+  meta = with lib; {
+    description = "Java application to convert image file formats to OME-NGFF Zarr";
+    homepage = "https://github.com/glencoesoftware/bioformats2raw";
+    license = licenses.gpl2;
+    platforms = platforms.all;
+    sourceProvenance = with sourceTypes; [ binaryBytecode ];
+    maintainers = [ ];
+  };
+})
