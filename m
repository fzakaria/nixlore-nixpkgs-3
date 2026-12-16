From: =?utf-8?q?Th=C3=A9o_Barnouin?= <theo.barnouin@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] feat: add raw2ometiff
Date: Wed, 16 Dec 2026 16:29:13 +0000
Message-ID: <603259.patch.437a53b78af2@nixpkgs.nixlore.dev>
In-Reply-To: <603259@nixpkgs.nixlore.dev>
References: <603259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603259/commits/437a53b78af2cbbc0b9965bbd5e74def54f027ba
X-GitHub-Login: technics3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raw2ometiff/package.nix | 45 +++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/ra/raw2ometiff/package.nix

diff --git a/pkgs/by-name/ra/raw2ometiff/package.nix b/pkgs/by-name/ra/raw2ometiff/package.nix
new file mode 100644
index 000000000000..9998b0f31dfa
--- /dev/null
+++ b/pkgs/by-name/ra/raw2ometiff/package.nix
@@ -0,0 +1,45 @@
+{
+  stdenv,
+  lib,
+  makeWrapper,
+  fetchzip,
+  jdk11,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "raw2ometiff";
+  version = "0.10.1";
+
+  src = fetchzip {
+    url = "https://github.com/glencoesoftware/raw2ometiff/releases/download/v${finalAttrs.version}/raw2ometiff-${finalAttrs.version}.zip";
+    sha256 = "sha256-1f6rajdhvcsgclm9csj8k79mwz7njywn1z7cmdib8kp41vk252p7";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ jdk11 ];
+
+  installPhase = ''
+        mkdir -p $out/bin $out/lib
+        
+        if [ -d "raw2ometiff-${finalAttrs.version}" ]; then
+          cp -r raw2ometiff-${finalAttrs.version}/* $out/lib/
+        else
+          cp -r . $out/lib/
+        fi
+        
+        cat <<EOF > $out/bin/raw2ometiff
+    #!${stdenv.cc}/bin/sh
+    exec ${jdk11}/bin/java -jar $out/lib/raw2ometiff-${finalAttrs.version}.jar "\$@"
+    EOF
+        chmod +x $out/bin/raw2ometiff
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
