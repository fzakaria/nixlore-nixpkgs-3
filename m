From: "Drew Risinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] xcfun: init at 1.0.0
Date: Thu, 30 Jan 2020 16:03:44 +0000
Message-ID: <78872.patch.7863033662b5@nixpkgs.nixlore.dev>
In-Reply-To: <78872@nixpkgs.nixlore.dev>
References: <78872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78872/commits/7863033662b564f4234ae667360c1e17c991c835
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Exchange-correlation functionals with arbitrary order derivatives.

Library dependency of pythonPackages.pyscf.
---
 pkgs/development/libraries/xcfun/default.nix | 44 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/libraries/xcfun/default.nix

diff --git a/pkgs/development/libraries/xcfun/default.nix b/pkgs/development/libraries/xcfun/default.nix
new file mode 100644
index 000000000000..b44950b77a68
--- /dev/null
+++ b/pkgs/development/libraries/xcfun/default.nix
@@ -0,0 +1,44 @@
+{ stdenv
+, fetchFromGitHub
+, cmake
+, perl
+, bzip2
+}:
+
+stdenv.mkDerivation rec {
+  pname = "xcfun";
+  version = "1.0.X";
+
+  src = fetchFromGitHub {
+    owner = "dftlibs";
+    repo = pname;
+    rev = "4436c86f905119628a5155c27b347f31d576f5af"; # tip of stable-1.X
+    sha256 = "0b53f11pr0xydiz6hqn0crymahkhrhh5yi96xr8gglj0j8rk7p1v";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    perl
+    bzip2
+  ];
+
+  cmakeFlags = [
+    "-DBUILD_TESTING=ON"
+  ];
+
+  doCheck = true;
+  checkPhase = ''
+    ctest --progress
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Exchange-correlation functionals with arbitrary order derivatives";
+    homepage = "https://xcfun.readthedocs.io/en/latest/";
+    downloadPage = "https://github.com/dftlibs/xcfun/releases";
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ drewrisinger ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6b18b36b4633..bab70989962c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14717,6 +14717,8 @@ in
 
   xcbutilxrm = callPackage ../servers/x11/xorg/xcb-util-xrm.nix { };
 
+  xcfun = callPackage ../development/libraries/xcfun { };
+
   xdo = callPackage ../tools/misc/xdo { };
 
   xineLib = callPackage ../development/libraries/xine-lib { };
