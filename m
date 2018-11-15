From: "Masayuki Takeda" <mtakeda.enigsol@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waifu2x-converter-cpp: init at 5.2.1
Date: Thu, 15 Nov 2018 13:07:33 +0000
Message-ID: <50398.patch.e26b138632fb@nixpkgs.nixlore.dev>
In-Reply-To: <50398@nixpkgs.nixlore.dev>
References: <50398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50398/commits/e26b138632fbe410c20f0aa4a850c2a8e1582f37
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../waifu2x-converter-cpp/default.nix         | 32 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/tools/graphics/waifu2x-converter-cpp/default.nix

diff --git a/pkgs/tools/graphics/waifu2x-converter-cpp/default.nix b/pkgs/tools/graphics/waifu2x-converter-cpp/default.nix
new file mode 100644
index 000000000000..786b6f141546
--- /dev/null
+++ b/pkgs/tools/graphics/waifu2x-converter-cpp/default.nix
@@ -0,0 +1,32 @@
+{ stdenv, fetchFromGitHub, cmake, pkgconfig, opencv3, opencl-headers,
+  cudaSupport ? false , cudatoolkit ? null }:
+stdenv.mkDerivation rec {
+  name = "${pname}-${version}";
+  pname = "waifu2x-converter-cpp";
+  version = "5.2.1";
+
+  src = fetchFromGitHub {
+    owner = "DeadSix27";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1cfab4239zidql7wgn0gprnz0zp6sy2dknxr5pa8vx7c6g6vgh20";
+  };
+
+  preConfigure = ''
+    mkdir -p $out
+    cp -r models_rgb $out/
+    substituteInPlace src/main.cpp --replace "models_rgb" "$out/models_rgb"
+  '';
+
+  buildInputs =
+    [ opencv3 opencl-headers ] ++ stdenv.lib.optional cudaSupport cudatoolkit;
+  nativeBuildInputs = [ cmake pkgconfig ];
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/DeadSix27/waifu2x-converter-cpp;
+    description = "Improved fork of Waifu2X C++ using OpenCL and OpenCV";
+    platforms = platforms.linux;
+    license = licenses.mit;
+    maintainers = with stdenv.lib.maintainers; [ mt-caret ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e323b4643558..a66996d3eae3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5991,6 +5991,8 @@ with pkgs;
 
   vtun = callPackage ../tools/networking/vtun { };
 
+  waifu2x-converter-cpp = callPackage ../tools/graphics/waifu2x-converter-cpp { };
+
   wakatime = pythonPackages.callPackage ../tools/misc/wakatime { };
 
   weather = callPackage ../applications/misc/weather { };
