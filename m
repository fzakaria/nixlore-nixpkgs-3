From: "Tad Fisher" <tadfisher@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uefitool: init at 0.25.1
Date: Sun, 02 Sep 2018 23:28:56 +0000
Message-ID: <45963.patch.2e44b3ffc90b@nixpkgs.nixlore.dev>
In-Reply-To: <45963@nixpkgs.nixlore.dev>
References: <45963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45963/commits/2e44b3ffc90b1cba80e02156f29ec4579bc76c58
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/uefitool/default.nix | 47 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/applications/misc/uefitool/default.nix

diff --git a/pkgs/applications/misc/uefitool/default.nix b/pkgs/applications/misc/uefitool/default.nix
new file mode 100644
index 000000000000..559f82a7193f
--- /dev/null
+++ b/pkgs/applications/misc/uefitool/default.nix
@@ -0,0 +1,47 @@
+{ stdenv, fetchurl, qmake, zip }:
+
+stdenv.mkDerivation rec {
+  name = "UEFITool-${version}";
+  version = "0.25.1";
+
+  src = fetchurl {
+    url = "https://github.com/LongSoft/UEFITool/archive/${version}.tar.gz";
+    sha256 = "0bgffna9sbgr1nw517jv5lj5lppg9pany415gjzmd8gj0m28fvsw";
+  };
+
+  nativeBuildInputs = [ qmake zip ];
+
+  enableParallelBuilding = true;
+
+  qmakeFlags = [
+    "QMAKE_CXXFLAGS+=-flto"
+    "QMAKE_LFLAGS+=-flto"
+    "CONFIG+=optimize_size"
+    "-recursive" "subdirs.pro"
+  ];
+
+  # Subprojects use a bespoke layout, so create a meta-project to
+  # build them all in one go.
+  preConfigure = ''
+    cat >subdirs.pro <<EOF
+    TEMPLATE = subdirs
+    SUBDIRS = uefitool uefipatch uefireplace
+    uefitool.file = uefitool.pro
+    uefipatch.file = UEFIPatch/uefipatch.pro
+    uefireplace.file = UEFIReplace/uefireplace.pro
+    EOF
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp UEFITool UEFIPatch/UEFIPatch UEFIReplace/UEFIReplace $out/bin
+  '';
+
+  meta = with stdenv.lib; {
+    description = "UEFI firmware image viewer and editor";
+    homepage = https://github.com/LongSoft/UEFITool;
+    license = licenses.bsd2;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ tadfisher ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e176844738fc..e409a803a24a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18927,6 +18927,8 @@ with pkgs;
 
   testssl = callPackage ../applications/networking/testssl { };
 
+  uefitool = libsForQt5.callPackage ../applications/misc/uefitool { };
+
   umurmur = callPackage ../applications/networking/umurmur { };
 
   udocker = pythonPackages.callPackage ../tools/virtualization/udocker { };
