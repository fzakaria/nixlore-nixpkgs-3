From: "Dhruv Dang" <hi@dhruv.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add Stencyl package to development/tools and include it in all-packages.nix
Date: Thu, 13 Apr 2017 18:07:51 +0000
Message-ID: <24881.patch.6e2795a172a8@nixpkgs.nixlore.dev>
In-Reply-To: <24881@nixpkgs.nixlore.dev>
References: <24881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24881/commits/6e2795a172a83391c352cefe366f52b1313e929d
X-GitHub-Login: dhruvio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/stencyl/default.nix | 103 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |   3 +
 2 files changed, 106 insertions(+)
 create mode 100644 pkgs/development/tools/stencyl/default.nix

diff --git a/pkgs/development/tools/stencyl/default.nix b/pkgs/development/tools/stencyl/default.nix
new file mode 100644
index 000000000000..9e92e72a8b3b
--- /dev/null
+++ b/pkgs/development/tools/stencyl/default.nix
@@ -0,0 +1,103 @@
+{ pkgs ? import <nixpkgs> {} }:
+
+with pkgs;
+
+let
+  version = "1.2.0";
+  dependencies = [
+    boehmgc
+    xorg.libXext
+    xorg.libXtst
+    xorg.libXi
+    xorg.libXt
+    xorg.libXpm
+    xorg.libXp
+    xorg.libXmu
+    xorg.libICE
+    xorg.libSM
+    xorg.libX11
+    xorg.libXau
+    xorg.libXcursor
+    xorg.libXdmcp
+    xorg.libXfixes
+    xorg.libXinerama
+    xorg.libXrandr
+    xorg.libXrender
+    ncurses
+    gtk2-x11
+    atk
+    cairo
+    expat
+    fontconfig
+    fontconfig-ultimate
+    freetype
+    glib
+    gnome2.pango
+    libpng
+    zlib
+    nss
+    nspr
+    curl
+    alsaLib
+    jdk
+  ];
+  libPath = stdenv.lib.makeLibraryPath dependencies;
+in
+  stdenv.mkDerivation {
+
+  name = "stencyl-${version}";
+
+  src = fetchurl {
+    url = "http://www.stencyl.com/download/get/lin64/";
+    name = "Stencyl-64-full.tar.gz";
+    sha256 = "0adgsisk95hp0kiwzj49nb6w2d8g6hi0snkqbp1l7x5mhgf00zf2";
+  };
+
+  buildInputs = [
+    file
+    makeWrapper
+  ];
+
+  unpackCmd = ''
+    tar -xf $curSrc --one-top-level=stencyl
+  '';
+
+  buildPhase = ''
+
+    # patch executables
+    find -executable -type f -exec file {} \; | \
+    grep 'ELF.*executable.*interpreter' | \
+    awk '{print $1}' | \
+    tr -d ':' | \
+    while read elf_executable; do
+      echo "Patching ELF interpreter for executable: $elf_executable"
+      patchelf \
+        --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+        "$elf_executable"  
+    done
+
+    # patch shared object files
+    find -iname '*\.so*' | \
+    while read so; do
+      file_info="$(file "$so")"
+      if [[ "$file_info" =~ "64-bit" ]]; then
+        echo "Patching shared object file: $so"
+        patchelf --set-rpath "${libPath}" "$so"
+      fi
+    done
+
+  '';
+
+  installPhase = let
+    binPath = stdenv.lib.makeBinPath [ psmisc ];
+  in ''
+    mkdir -p $out/bin $out/share/stencyl
+    mv * $out/share/stencyl
+    makeWrapper "$out/share/stencyl/Stencyl" "$out/bin/stencyl" \
+      --prefix LD_LIBRARY_PATH : "${libPath}" \
+      --prefix PATH : "${binPath}"
+  '';
+
+  dontPatchELF = true;
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f2fbf71de803..a6e30ec06c19 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18096,4 +18096,7 @@ with pkgs;
   hy = callPackage ../development/interpreters/hy {};
 
   ghc-standalone-archive = callPackage ../os-specific/darwin/ghc-standalone-archive { inherit (darwin) cctools; };
+
+  stencyl = callPackage ../development/tools/stencyl { };
+
 }
