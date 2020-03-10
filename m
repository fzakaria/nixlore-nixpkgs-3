From: "caadar" <v88m@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simple-viewer-gl: init at 3.1.7
Date: Tue, 10 Mar 2020 19:21:09 +0000
Message-ID: <82273.patch.81972fc701a4@nixpkgs.nixlore.dev>
In-Reply-To: <82273@nixpkgs.nixlore.dev>
References: <82273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82273/commits/81972fc701a4857e648471b1653057801f95d3d2
X-GitHub-Login: caadar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/simple-viewer-gl/default.nix     | 77 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 79 insertions(+)
 create mode 100644 pkgs/applications/graphics/simple-viewer-gl/default.nix

diff --git a/pkgs/applications/graphics/simple-viewer-gl/default.nix b/pkgs/applications/graphics/simple-viewer-gl/default.nix
new file mode 100644
index 000000000000..7e04318fd6f7
--- /dev/null
+++ b/pkgs/applications/graphics/simple-viewer-gl/default.nix
@@ -0,0 +1,77 @@
+{ stdenv
+, fetchFromBitbucket
+, pkg-config
+, cmake
+, glfw3
+, libjpeg
+, libpng
+, lcms2
+, zlib
+, libexif
+, libXrandr
+, libXcursor
+, giflib
+, libtiff
+, libwebp
+, ilmbase
+, openexr
+, openjpeg
+, imlib2
+, curl
+}:
+
+stdenv.mkDerivation rec {
+  pname = "simple-viewer-gl";
+  version = "3.1.7";
+
+  src = fetchFromBitbucket {
+    owner = "andreyu";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "0kqv1lcv32r7y9507gdb4frnm9l24qchpxygccdgahsd5lgri1ab";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    curl
+    giflib
+    glfw3
+    ilmbase
+    imlib2
+    lcms2
+    libXcursor
+    libXrandr
+    libexif
+    libjpeg
+    libpng
+    libtiff
+    libwebp
+    openexr
+    openjpeg
+    zlib
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -D -m0755 -t $out/bin sviewgl
+    pushd .. >/dev/null
+    install -D -m0644 -t $out/share/doc/ config.example README.md Copying.txt
+    install -D -m0644 -t $out/share/applications/ sviewgl.desktop
+    install -D -m0644 -t $out/share/icons/ res/Icon-1024.png
+    popd >/dev/null
+    runHook postInstall
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Tiny image viewer based on OpenGL";
+    homepage = "https://www.ugolnik.info/simple-viewer-gl";
+    license = licenses.gpl2;
+    platforms = platforms.linux ++ platforms.darwin;
+    maintainers = with maintainers; [ caadar ];
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6d380d480e3a..6a69949608bb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22082,6 +22082,8 @@ in
 
   simple-scan = gnome3.simple-scan;
 
+  simple-viewer-gl = callPackage ../applications/graphics/simple-viewer-gl { };
+
   siproxd = callPackage ../applications/networking/siproxd { };
 
   skypeforlinux = callPackage ../applications/networking/instant-messengers/skypeforlinux { };
