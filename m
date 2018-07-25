From: "Duarte David" <deltaduartedavid@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] scrcpy: init at 1.2
Date: Wed, 25 Jul 2018 16:37:24 +0000
Message-ID: <44101.patch.93faf5895ca1@nixpkgs.nixlore.dev>
In-Reply-To: <44101@nixpkgs.nixlore.dev>
References: <44101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44101/commits/93faf5895ca1c714831bbe193841a668e2186989
X-GitHub-Login: DeltaEvo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/scrcpy/default.nix | 30 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/mobile/scrcpy/default.nix

diff --git a/pkgs/development/mobile/scrcpy/default.nix b/pkgs/development/mobile/scrcpy/default.nix
new file mode 100644
index 000000000000..dba2e84a11a0
--- /dev/null
+++ b/pkgs/development/mobile/scrcpy/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchFromGitHub, fetchurl, meson, ninja, pkgconfig, SDL2, libav }:
+
+stdenv.mkDerivation rec {
+  name = "scrcpy-${version}";
+  version = "1.2";
+
+  src = fetchFromGitHub {
+    owner = "Genymobile";
+    repo = "scrcpy";
+    rev = "v${version}";
+    sha256 = "01zw6h6mz2cwqfh9lwypm8pbfx9m9df91l1fq1i0f1d8v49x8wqc";
+  };
+
+  server = fetchurl {
+    url = "https://github.com/Genymobile/scrcpy/releases/download/v${version}/scrcpy-server-v${version}.jar";
+    sha256 = "cb39654ed2fda3d30ddff292806950ccc5c394375ea12b974f790c7f38f61f60";
+  };
+
+  mesonFlags = [ "-Dprebuilt_server=${server}" ];
+
+  buildInputs = [ meson ninja pkgconfig SDL2 libav ];
+
+  meta = with stdenv.lib; {
+    description = "Display and control your Android device";
+    homepage = https://github.com/Genymobile/scrcpy;
+    license = licenses.asl20;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ deltaevo ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8ce802c2fb73..58b8cf5ddc82 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8671,6 +8671,8 @@ with pkgs;
 
   xpwn = callPackage ../development/mobile/xpwn {};
 
+  scrcpy = callPackage ../development/mobile/scrcpy {};
+
   xxdiff = callPackage ../development/tools/misc/xxdiff {
     bison = bison2;
   };
