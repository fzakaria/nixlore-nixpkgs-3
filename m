From: "Luke Adams" <luke.adams@belljar.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] anbox: build kmod-ashmem
Date: Wed, 17 Jan 2018 06:13:30 +0000
Message-ID: <33970.patch.043884c5ec9f@nixpkgs.nixlore.dev>
In-Reply-To: <33970@nixpkgs.nixlore.dev>
References: <33970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33970/commits/043884c5ec9f6668f0ea11c803a8006371ccf8b0
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/anbox/kmod-ashmem.nix      | 36 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/applications/virtualization/anbox/kmod-ashmem.nix

diff --git a/pkgs/applications/virtualization/anbox/kmod-ashmem.nix b/pkgs/applications/virtualization/anbox/kmod-ashmem.nix
new file mode 100644
index 000000000000..ae91efeb1c36
--- /dev/null
+++ b/pkgs/applications/virtualization/anbox/kmod-ashmem.nix
@@ -0,0 +1,36 @@
+{ stdenv, lib, fetchFromGitHub
+, linuxPackages
+}:
+let
+  version = "2018-01-06";
+in
+stdenv.mkDerivation {
+  name = "anbox-kmod-ashmem-${version}";
+  src = fetchFromGitHub {
+    owner = "anbox";
+    repo = "anbox";
+    rev = "da3319106e6f568680017592aecdee34f0e407ac";
+    sha256 = "0mgc6gp1km12qnshvsr26zn8bdd9gdix2s9xab594vq06ckznysd";
+  };
+
+  nativeBuildInputs = [ ];
+  buildInputs = [
+    linuxPackages.kernel.dev
+  ];
+  patchPhase = ''
+    mkdir -p $out/kmod
+  '';
+  makeFlags = [
+    "KERNEL_SRC=${linuxPackages.kernel.dev}/lib/modules/${linuxPackages.kernel.dev.version}/build"
+    "DESTDIR=\${out}/kmod"
+  ];
+  sourceRoot = "source/kernel/ashmem";
+  hardeningDisable = [ "pic" ];
+  meta = {
+    description = "Android containerization layer";
+    homepage = "https://anbox.io/";
+    license = stdenv.lib.licenses.gpl3;
+    maintainers = with stdenv.lib.maintainers; [ lukeadams ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e4b7fe00bed6..ea933f1a3f5e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -461,6 +461,8 @@ with pkgs;
   };
 
   anbox-binder = callPackage ../applications/virtualization/anbox/kmod-binder.nix { };
+  anbox-ashmem = callPackage ../applications/virtualization/anbox/kmod-ashmem.nix { };
+
   ansifilter = callPackage ../tools/text/ansifilter {};
 
   apktool = callPackage ../development/tools/apktool {
