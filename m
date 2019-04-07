From: "Jorge Acereda" <jacereda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lobster: init
Date: Sun, 07 Apr 2019 18:12:06 +0000
Message-ID: <59128.patch.1e8d9c20e5b2@nixpkgs.nixlore.dev>
In-Reply-To: <59128@nixpkgs.nixlore.dev>
References: <59128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59128/commits/1e8d9c20e5b2c554e5a33f17ac3cf455da147f48
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/lobster/default.nix          | 47 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  5 ++
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/interpreters/lobster/default.nix

diff --git a/pkgs/development/interpreters/lobster/default.nix b/pkgs/development/interpreters/lobster/default.nix
new file mode 100644
index 000000000000..6c1550a57c5f
--- /dev/null
+++ b/pkgs/development/interpreters/lobster/default.nix
@@ -0,0 +1,47 @@
+{stdenv, fetchFromGitHub, cmake, libGL, libX11, libXext
+, cf-private, Cocoa, AudioToolbox, OpenGL, Foundation, ForceFeedback
+}:
+
+stdenv.mkDerivation rec {
+  name = "lobster-${version}";
+  version = "2019-04-07-git";
+  src = fetchFromGitHub {
+    owner = "aardappel";
+    repo = "lobster";
+    rev = "d439dac87d9173859b44575ccd8898a4219cf926";
+    sha256 = "0w9zn5xnw3y97qlfs5sakl1rbjbrwwjcjgahydp98l1a77h55ad3";
+  };
+  nativeBuildInputs = [ cmake ];
+  buildInputs = stdenv.lib.optionals (!stdenv.isDarwin) [ libGL libX11 libXext ]
+    ++ stdenv.lib.optionals stdenv.isDarwin [
+    cf-private Cocoa AudioToolbox OpenGL Foundation ForceFeedback
+    ];
+  sourceRoot = "source/dev";
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace 'CMAKE_RUNTIME_OUTPUT_DIRECTORY' 'XCMAKE_RUNTIME_OUTPUT_DIRECTORY' \
+      --replace 'install' 'xinstall'
+    substituteInPlace src/platform.cpp \
+      --replace "/usr/share/lobster/" "$out/share/lobster/" \
+      --replace "#ifdef __linux__" "#if defined __linux__ || defined __APPLE__ "
+  '';
+  cmakeFlags = [
+  "-DCMAKE_BUILD_TYPE=Release"
+  "-DVIDEO_VULKAN=OFF"
+  ];
+  installPhase = ''
+    install -d $out/bin
+    cp lobster $out/bin/
+    install -d $out/share/lobster
+    for i in data docs modules samples shaders tests
+    do
+      cp -R $src/lobster/$i $out/share/lobster
+    done
+  '';
+  enableParallelBuilding = true;
+  meta = {
+    homepage="http://strlen.com/lobster";
+    description = "The Lobster programming language";
+    license = stdenv.lib.licenses.asl20 ;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 10bb5104352f..c20c125f48ea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7945,6 +7945,11 @@ in
 
   kanif = callPackage ../applications/networking/cluster/kanif { };
 
+  lobster = callPackage ../development/interpreters/lobster {
+    inherit (darwin) cf-private;
+    inherit (darwin.apple_sdk.frameworks) Cocoa AudioToolbox OpenGL Foundation ForceFeedback;
+  };
+
   lumo = callPackage ../development/interpreters/clojurescript/lumo {
     nodejs = nodejs-10_x;
   };
