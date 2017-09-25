From: "Yegor Timoshenko" <yegortimoshenko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libevdevc: init at 2016-05-20
Date: Mon, 25 Sep 2017 21:41:38 +0000
Message-ID: <29788.patch.0a03b227db68@nixpkgs.nixlore.dev>
In-Reply-To: <29788@nixpkgs.nixlore.dev>
References: <29788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29788/commits/0a03b227db6877076f2224f770a55efc15df4ed9
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libevdevc/default.nix           | 21 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/libraries/libevdevc/default.nix

diff --git a/pkgs/development/libraries/libevdevc/default.nix b/pkgs/development/libraries/libevdevc/default.nix
new file mode 100644
index 000000000000..3caeda1d78e6
--- /dev/null
+++ b/pkgs/development/libraries/libevdevc/default.nix
@@ -0,0 +1,21 @@
+{ stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation {
+  name = "libevdevc-2016-05-20";
+
+  src = fetchFromGitHub {
+    owner = "GalliumOS";
+    repo = "libevdevc";
+    rev = "727ac200b6f6d7c0e7e945f5845a8d0fba2b88b8";
+    sha256 = "132k5iaddxw5p5dck1sjsk16piyv69iaf7qvg6wmdpafg3ilbq27";
+  };
+
+  preConfigure = ''
+    substituteInPlace common.mk --replace /bin/echo echo
+    substituteInPlace include/module.mk --replace /usr/include include
+  '';
+
+  installPhase = ''
+    DESTDIR=$out/ LIBDIR=lib make install
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 751aaf73216b..234206ef930c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8923,6 +8923,8 @@ with pkgs;
 
   libetpan = callPackage ../development/libraries/libetpan { };
 
+  libevdevc = callPackage ../development/libraries/libevdevc { };
+
   libfaketime = callPackage ../development/libraries/libfaketime { };
 
   libfakekey = callPackage ../development/libraries/libfakekey { };
