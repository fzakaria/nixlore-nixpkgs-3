From: "Sergei Dolgov" <dolgovs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drm_info: init at 2.1.0
Date: Sat, 22 Jun 2019 23:56:01 +0000
Message-ID: <63676.patch.3dfe7c860cc3@nixpkgs.nixlore.dev>
In-Reply-To: <63676@nixpkgs.nixlore.dev>
References: <63676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63676/commits/3dfe7c860cc32f6ec35537d41eeab81795b00b4c
X-GitHub-Login: mebubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/drm_info/default.nix | 31 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/tools/graphics/drm_info/default.nix

diff --git a/pkgs/tools/graphics/drm_info/default.nix b/pkgs/tools/graphics/drm_info/default.nix
new file mode 100644
index 000000000000..cf0690019139
--- /dev/null
+++ b/pkgs/tools/graphics/drm_info/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchFromGitHub, meson, ninja, pkgconfig, libdrm, json_c }:
+
+stdenv.mkDerivation rec {
+  pname = "drm_info";
+  version = "2.1.0";
+
+  src = fetchFromGitHub {
+    owner = "ascent12";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1i5bzkgqxjjw34jpj1x1gfdl3sz0sl6i7s787a6mjjslsc5g422l";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkgconfig
+  ];
+
+  buildInputs = [
+    libdrm
+    json_c
+  ];
+
+  meta = with stdenv.lib; {
+    description = "Small utility to dump info about DRM devices";
+    homepage = https://github.com/ascent12/drm_info;
+    license = licenses.mit;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d0ef5f164249..0ad5bc67f4d6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1445,6 +1445,8 @@ in
     gtk = gtk3;
   };
 
+  drm_info = callPackage ../tools/graphics/drm_info { };
+
   dtools = callPackage ../development/tools/dtools { };
 
   dtrx = callPackage ../tools/compression/dtrx { };
