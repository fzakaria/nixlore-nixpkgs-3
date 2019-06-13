From: "Pierre" <github@dyn.matri.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] fizz: init at v2019.06.10.00
Date: Thu, 13 Jun 2019 18:36:08 +0000
Message-ID: <63097.patch.3c83ba9e1352@nixpkgs.nixlore.dev>
In-Reply-To: <63097@nixpkgs.nixlore.dev>
References: <63097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63097/commits/3c83ba9e13529137148bc3f5be44158b648e789a
X-GitHub-Login: pierreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fizz/default.nix | 41 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/libraries/fizz/default.nix

diff --git a/pkgs/development/libraries/fizz/default.nix b/pkgs/development/libraries/fizz/default.nix
new file mode 100644
index 000000000000..ae0c6463cef8
--- /dev/null
+++ b/pkgs/development/libraries/fizz/default.nix
@@ -0,0 +1,41 @@
+{ stdenv, fetchFromGitHub, cmake, boost, libevent, double-conversion, glog
+, google-gflags, libiberty, openssl, folly, libsodium, gtest, zlib }:
+
+stdenv.mkDerivation rec {
+  pname = "fizz";
+  version = "2019.06.10.00";
+
+  src = fetchFromGitHub {
+    owner = "facebookincubator";
+    repo = "fizz";
+    rev = "v${version}";
+    sha256 = "1v7ry6yl6xnpr01ix25v4m19n69finkl7412594sbvssdfvvg2lb";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  cmakeDir = "../fizz";
+  NIX_LDFLAGS = "-lz";
+
+  buildInputs = [
+    boost
+    double-conversion
+    folly
+    glog
+    google-gflags
+    gtest
+    libevent
+    libiberty
+    libsodium
+    openssl
+    zlib
+  ];
+
+  meta = with stdenv.lib; {
+    description = "C++14 implementation of the TLS-1.3 standard";
+    homepage = https://github.com/facebookincubator/fizz;
+    license = licenses.bsd3;
+    platforms = [ "x86_64-linux" "x86_64-darwin" ];
+    maintainers = with maintainers; [ pierreis ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7c61d49eb74b..3c661f6daf5a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10384,6 +10384,8 @@ in
 
   fontconfig-ultimate = callPackage ../development/libraries/fontconfig-ultimate {};
 
+  fizz = callPackage ../development/libraries/fizz { };
+
   folly = callPackage ../development/libraries/folly { };
 
   folks = callPackage ../development/libraries/folks { };
