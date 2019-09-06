From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rct: init at unstable-2019-07-21
Date: Fri, 06 Sep 2019 23:38:49 +0000
Message-ID: <68234.patch.4dfe204e5640@nixpkgs.nixlore.dev>
In-Reply-To: <68234@nixpkgs.nixlore.dev>
References: <68234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68234/commits/4dfe204e56409fe50b105ab04db493008c83a802
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/rct/default.nix | 45 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/libraries/rct/default.nix

diff --git a/pkgs/development/libraries/rct/default.nix b/pkgs/development/libraries/rct/default.nix
new file mode 100644
index 000000000000..6b7cba45ca89
--- /dev/null
+++ b/pkgs/development/libraries/rct/default.nix
@@ -0,0 +1,45 @@
+{ stdenv, fetchFromGitHub
+, cmake
+, cppunit
+, openssl
+, pkgconfig
+, zlib
+
+, withTests ? true
+}:
+
+stdenv.mkDerivation rec {
+  pname = "rct";
+  version = "unstable-2019-07-21";
+
+  src = fetchFromGitHub {
+    owner = "andersbakken";
+    repo = "rct";
+    rev = "7bd3732c232a1843990f67f41f1d86cb2c16f341";
+    sha256 = "13lb6hsgys257a1ry0ngwl0gm979947x8fbrl6idjzdjbzq8jh4n";
+  };
+
+  outputs = [ "out" "dev" ];
+
+  cmakeFlags = [ "-DRCT_WITH_TESTS=${if withTests then "ON" else "OFF"}" ];
+
+  nativeBuildInputs = [ cmake cppunit pkgconfig ];
+  buildInputs = [ openssl zlib ];
+
+  enableParallelBuilding = true;
+
+  doCheck = withTests;
+  # put librct.{so,dylib} on path
+  preCheck = ''
+    export LD_LIBRARY_PATH=$PWD:$LD_LIBRARY_PATH
+  '';
+
+  meta = with stdenv.lib; {
+    description= "A set of c++ tools that provide nicer (more Qt-like) APIs on top of stl classes with a friendly license";
+    homepage = https://github.com/Andersbakken/rct;
+    license = licenses.bsdOriginal;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ jonringer ];
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3a602d6d4bb5..b2eb58c91ccb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5808,6 +5808,8 @@ in
 
   rc = callPackage ../shells/rc { };
 
+  rct = callPackage ../development/libraries/rct { };
+
   rdma-core = callPackage ../os-specific/linux/rdma-core { };
 
   react-native-debugger = callPackage ../development/tools/react-native-debugger { };
