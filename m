From: "Mathnerd314" <mathnerd314.gph+hs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eureqa: init at 1_22_0
Date: Wed, 16 Sep 2015 23:22:35 +0000
Message-ID: <9896.patch.2dde073b0f97@nixpkgs.nixlore.dev>
In-Reply-To: <9896@nixpkgs.nixlore.dev>
References: <9896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9896/commits/2dde073b0f97a1a938b65aa9d42fcfdc41742de4
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/eureqa/default.nix           | 68 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/applications/science/math/eureqa/default.nix

diff --git a/pkgs/applications/science/math/eureqa/default.nix b/pkgs/applications/science/math/eureqa/default.nix
new file mode 100644
index 000000000000..fb2f780befe5
--- /dev/null
+++ b/pkgs/applications/science/math/eureqa/default.nix
@@ -0,0 +1,68 @@
+{ stdenv
+, patchelf
+, fetchurl
+, fontconfig
+, freetype
+, gcc
+, glib
+, libX11, libXext, libSM, libICE, libXrender
+}:
+
+let
+  config = {
+    "i686-linux" = { type = "X11_i386"; hash = "07v59c3jaapb81fzbbmf5liqc3f3g5szr2xlj91nh75sbp8kl2v9"; };
+    "x86_64-linux" = { type = "X11_x86-64"; hash = "1jc9ir2y46zcyh2fr5ikwqccxnsxivdvwmfmxry6r2s1dvg50xds"; };
+  }.${stdenv.system};
+in
+stdenv.mkDerivation rec {
+  version = "1_22_0";
+
+  name = "eureqa-${version}";
+
+  src = fetchurl {
+    url = "http://download.nutonian.com/${version}/eureqa_${version}_${config.type}.tar.gz";
+    sha256 = config.hash;
+  };
+
+  buildInputs = [
+    glib
+    gcc.libc
+    fontconfig
+    freetype
+    libX11
+    libXext
+    libSM
+    libICE
+    libXrender
+    patchelf
+  ];
+
+  ldpath = stdenv.lib.makeLibraryPath buildInputs
+    + stdenv.lib.optionalString (stdenv.system == "x86_64-linux")
+      (":" + stdenv.lib.makeSearchPath "lib64" buildInputs);
+
+  phases = "unpackPhase installPhase fixupPhase";
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp * $out
+    ln -s $out/eureqa $out/bin/eureqa
+  '';
+
+  preFixup = ''
+    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" --set-rpath "${ldpath}" $out/eureqa
+    patchelf --shrink-rpath $out/eureqa
+  '';
+
+  # all binaries are already stripped
+  dontStrip = true;
+
+  # we did this in prefixup already
+  dontPatchELF = true;
+
+  meta = {
+    description = "Mathematical software to automatically discover analytical models via sophisticated evolutionary algorithms";
+    homepage = "http://www.nutonian.com/products/eureqa/";
+    license = stdenv.lib.licenses.unfree;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1e806bb1bd14..a8820fe02b16 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14118,6 +14118,8 @@ let
 
   content = builderDefsPackage (callPackage ../applications/science/math/content) {};
 
+  eureqa = callPackage ../applications/science/math/eureqa { };
+
   jags = callPackage ../applications/science/math/jags { };
 
 
