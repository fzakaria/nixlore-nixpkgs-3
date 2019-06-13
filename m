From: "Pierre" <github@dyn.matri.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] fbthrift: init at 2019.06.10.00
Date: Thu, 13 Jun 2019 18:36:12 +0000
Message-ID: <63097.patch.f622095d9d6b@nixpkgs.nixlore.dev>
In-Reply-To: <63097@nixpkgs.nixlore.dev>
References: <63097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63097/commits/f622095d9d6b24168e73dec262b8536626159c35
X-GitHub-Login: pierreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/fbthrift/default.nix            | 50 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/libraries/fbthrift/default.nix

diff --git a/pkgs/development/libraries/fbthrift/default.nix b/pkgs/development/libraries/fbthrift/default.nix
new file mode 100644
index 000000000000..129487338859
--- /dev/null
+++ b/pkgs/development/libraries/fbthrift/default.nix
@@ -0,0 +1,50 @@
+{ stdenv, fetchFromGitHub, cmake, bison, boost, libevent, double-conversion
+, fizz, flex, fmt, folly, glog, google-gflags, libiberty, openssl, rsocket-cpp
+, wangle, zlib, zstd }:
+
+stdenv.mkDerivation rec {
+  pname = "fbthrift";
+  version = "2019.06.10.00";
+
+  src = fetchFromGitHub {
+    owner = "facebook";
+    repo = "fbthrift";
+    rev = "v${version}";
+    sha256 = "1fx7awkmsqiy92nsxd78zfpkfvga8xwdhza87kml17v0zspf3b2w";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    bison
+    flex
+  ];
+
+  cmakeFlags = stdenv.lib.optionals stdenv.isDarwin [
+    "-DCMAKE_OSX_DEPLOYMENT_TARGET=10.13" # For aligned allocation
+  ];
+
+  buildInputs = [
+    boost
+    double-conversion
+    fizz
+    fmt
+    folly
+    glog
+    google-gflags
+    libevent
+    libiberty
+    openssl
+    rsocket-cpp
+    wangle
+    zlib
+    zstd
+  ];
+
+  meta = with stdenv.lib; {
+    description = "Facebook's branch of Apache Thrift";
+    homepage = https://github.com/facebook/fbthrift;
+    license = licenses.asl20;
+    platforms = [ "x86_64-linux" "x86_64-darwin" ];
+    maintainers = with maintainers; [ pierreis ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cd4f6f32faa7..749e2d57b24d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10384,6 +10384,8 @@ in
 
   fontconfig-ultimate = callPackage ../development/libraries/fontconfig-ultimate {};
 
+  fbthrift = callPackage ../development/libraries/fbthrift { };
+
   fizz = callPackage ../development/libraries/fizz { };
 
   folly = callPackage ../development/libraries/folly { };
