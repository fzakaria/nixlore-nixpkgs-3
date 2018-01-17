From: "Luke Adams" <luke.adams@belljar.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] anbox: build kmod-binder
Date: Wed, 17 Jan 2018 06:13:29 +0000
Message-ID: <33970.patch.af9156fc7c2e@nixpkgs.nixlore.dev>
In-Reply-To: <33970@nixpkgs.nixlore.dev>
References: <33970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33970/commits/af9156fc7c2ea23911604c48c7bfb273bcfb8879
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/anbox/kmod-binder.nix      | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/applications/virtualization/anbox/kmod-binder.nix

diff --git a/pkgs/applications/virtualization/anbox/kmod-binder.nix b/pkgs/applications/virtualization/anbox/kmod-binder.nix
new file mode 100644
index 000000000000..b1cf168f456b
--- /dev/null
+++ b/pkgs/applications/virtualization/anbox/kmod-binder.nix
@@ -0,0 +1,37 @@
+{ stdenv, lib, fetchFromGitHub, fetchurl
+
+, linuxPackages
+}:
+let
+  version = "2018-01-06";
+in
+stdenv.mkDerivation {
+  name = "anbox-kmod-binder-${version}";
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
+  sourceRoot = "source/kernel/binder";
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
index c7a6f09edb02..e4b7fe00bed6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -460,6 +460,7 @@ with pkgs;
     boost = boost15x;
   };
 
+  anbox-binder = callPackage ../applications/virtualization/anbox/kmod-binder.nix { };
   ansifilter = callPackage ../tools/text/ansifilter {};
 
   apktool = callPackage ../development/tools/apktool {
