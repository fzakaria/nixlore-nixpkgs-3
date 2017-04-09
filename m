From: "ndowens" <ndowens04@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] brackets: Fixed Indentation
Date: Sun, 09 Apr 2017 18:08:53 +0000
Message-ID: <24775.patch.49434ba01db2@nixpkgs.nixlore.dev>
In-Reply-To: <24775@nixpkgs.nixlore.dev>
References: <24775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24775/commits/49434ba01db23d9f39c191233a3fce3847f9bce7
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/editors/brackets/default.nix | 68 +++++++++----------
 1 file changed, 34 insertions(+), 34 deletions(-)

diff --git a/pkgs/applications/editors/brackets/default.nix b/pkgs/applications/editors/brackets/default.nix
index 52ed3c48e21c..b1347ca4ee27 100644
--- a/pkgs/applications/editors/brackets/default.nix
+++ b/pkgs/applications/editors/brackets/default.nix
@@ -11,56 +11,56 @@ let
     ];
   };
 in
-stdenv.mkDerivation rec {
-  name = "brackets-${version}";
-  version = "1.9";
+  stdenv.mkDerivation rec {
+    name = "brackets-${version}";
+    version = "1.9";
 
-  src = fetchurl {
-    url = "https://github.com/adobe/brackets/releases/download/release-${version}/Brackets.Release.${version}.64-bit.deb";
-    sha256 = "0c4l2rr0853xd21kw8hhxlmrx8mqwb7iqa2k24zvwyjp4nnwkgbp";
-    name = "${name}.deb";
-  };
+    src = fetchurl {
+      url = "https://github.com/adobe/brackets/releases/download/release-${version}/Brackets.Release.${version}.64-bit.deb";
+      sha256 = "0c4l2rr0853xd21kw8hhxlmrx8mqwb7iqa2k24zvwyjp4nnwkgbp";
+      name = "${name}.deb";
+    };
 
-  phases = [ "installPhase" "fixupPhase" ];
+    phases = [ "installPhase" "fixupPhase" ];
 
-  nativeBuildInputs = [ makeWrapper ];
+    nativeBuildInputs = [ makeWrapper ];
 
-  installPhase = ''
-    mkdir -p $out
-    ar p $src data.tar.xz | tar -C $out -xJ
+    installPhase = ''
+      mkdir -p $out
+      ar p $src data.tar.xz | tar -C $out -xJ
 
-    mv $out/usr/* $out/
-    rmdir $out/usr
-    ln -sf $out/opt/brackets/brackets $out/bin/brackets
+      mv $out/usr/* $out/
+      rmdir $out/usr
+      ln -sf $out/opt/brackets/brackets $out/bin/brackets
 
-    ln -s ${systemd.lib}/lib/libudev.so.1 $out/opt/brackets/lib/libudev.so.0
+      ln -s ${systemd.lib}/lib/libudev.so.1 $out/opt/brackets/lib/libudev.so.0
 
-    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
       --set-rpath "${bracketsEnv}/lib:${bracketsEnv}/lib64" \
       $out/opt/brackets/Brackets
 
-    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
       $out/opt/brackets/Brackets-node
 
-    patchelf \
+      patchelf \
       --set-rpath "${bracketsEnv}/lib:${bracketsEnv}/lib64" \
       $out/opt/brackets/lib/libcef.so
 
-    wrapProgram $out/opt/brackets/brackets \
+      wrapProgram $out/opt/brackets/brackets \
       --prefix LD_LIBRARY_PATH : "${bracketsEnv}/lib:${bracketsEnv}/lib64" \
       --prefix LD_LIBRARY_PATH : "${makeLibraryPath [ cups ]}/libcups.so.2"
-      
-   substituteInPlace $out/opt/brackets/brackets.desktop \
+
+      substituteInPlace $out/opt/brackets/brackets.desktop \
       --replace "Exec=/opt/brackets/brackets" "Exec=brackets"
-    mkdir -p $out/share/applications
-    ln -s $out/opt/brackets/brackets.desktop $out/share/applications/
-  '';
+      mkdir -p $out/share/applications
+      ln -s $out/opt/brackets/brackets.desktop $out/share/applications/
+    '';
 
-  meta = {
-    description = "An open source code editor for the web, written in JavaScript, HTML and CSS";
-    homepage = http://brackets.io/;
-    license = licenses.mit;
-    maintainers = [ maintainers.matejc ];
-    platforms = [ "x86_64-linux" ];
-  };
-}
+    meta = {
+      description = "An open source code editor for the web, written in JavaScript, HTML and CSS";
+      homepage = http://brackets.io/;
+      license = licenses.mit;
+      maintainers = [ maintainers.matejc ];
+      platforms = [ "x86_64-linux" ];
+    };
+  }
