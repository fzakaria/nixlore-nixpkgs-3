From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] Add with-packages wrapper for idris
Date: Fri, 27 Nov 2015 18:35:42 +0000
Message-ID: <11308.patch.34e8eea942e0@nixpkgs.nixlore.dev>
In-Reply-To: <11308@nixpkgs.nixlore.dev>
References: <11308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11308/commits/34e8eea942e02a5562c2391e62fd1e5cfc154dda
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../idris-modules/with-packages-wrapper.nix   | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/development/idris-modules/with-packages-wrapper.nix

diff --git a/pkgs/development/idris-modules/with-packages-wrapper.nix b/pkgs/development/idris-modules/with-packages-wrapper.nix
new file mode 100644
index 000000000000..e55fd2c3324c
--- /dev/null
+++ b/pkgs/development/idris-modules/with-packages-wrapper.nix
@@ -0,0 +1,38 @@
+{ stdenv, idris, packages }: stdenv.mkDerivation {
+  inherit (idris) name;
+
+  inherit packages;
+
+  unpackPhase = ''
+    cat >idris.c <<EOF
+    #include <stdlib.h>
+    #include <unistd.h>
+    #include <stdio.h>
+
+    int main (int argc, char ** argv) {
+      /* idris currently only supports a single library path, so respect it if the user set it */
+      setenv("IDRIS_LIBRARY_PATH", "$out/lib/${idris.name}", 0);
+      execv("${idris}/bin/idris", argv);
+      perror("executing ${idris}/bin/idris");
+      return 127;
+    }
+    EOF
+  '';
+
+  buildPhase = ''
+    gcc -O3 -o idris idris.c
+  '';
+
+  installPhase = ''
+    mkdir -p $out/lib/${idris.name}
+    for package in $packages
+    do
+      ln -sv $package/lib/${idris.name}/* $out/lib/${idris.name}
+    done
+
+    mkdir -p $out/bin
+    mv idris $out/bin
+  '';
+
+  stripAllList = [ "bin" ];
+}
