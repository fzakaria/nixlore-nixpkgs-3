From: "Pierre" <github@dyn.matri.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] wangle: init at v2019.06.10.00
Date: Thu, 13 Jun 2019 18:36:09 +0000
Message-ID: <63097.patch.6b09af13597d@nixpkgs.nixlore.dev>
In-Reply-To: <63097@nixpkgs.nixlore.dev>
References: <63097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63097/commits/6b09af13597df6ddcc21b8c0c59dde486f7aa60e
X-GitHub-Login: pierreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/wangle/default.nix | 48 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/libraries/wangle/default.nix

diff --git a/pkgs/development/libraries/wangle/default.nix b/pkgs/development/libraries/wangle/default.nix
new file mode 100644
index 000000000000..94b78e6f4903
--- /dev/null
+++ b/pkgs/development/libraries/wangle/default.nix
@@ -0,0 +1,48 @@
+{ stdenv, fetchFromGitHub, cmake, boost, libevent, double-conversion, glog
+, google-gflags, openssl, fizz, folly, gtest }:
+
+stdenv.mkDerivation rec {
+  pname = "wangle";
+  version = "2019.06.10.00";
+
+  src = fetchFromGitHub {
+    owner = "facebook";
+    repo = "wangle";
+    rev = "v${version}";
+    sha256 = "034callgv3n09hcmd6bs2lxvfs1db6654g2ihj1zg6y03az9ijy0";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  cmakeDir = "../wangle";
+
+  cmakeFlags = stdenv.lib.optionals stdenv.isDarwin [
+    "-DBUILD_TESTS=off" # Tests fail on Darwin due to missing utimensat
+    "-DCMAKE_OSX_DEPLOYMENT_TARGET=10.13" # For aligned allocation
+  ];
+
+  buildInputs = [
+    boost
+    double-conversion
+    fizz
+    folly
+    gtest
+    glog
+    google-gflags
+    libevent
+    openssl
+  ];
+
+  meta = with stdenv.lib; {
+    description = "An open-source C++ networking library";
+    longDescription = ''
+      Wangle is a framework providing a set of common client/server
+      abstractions for building services in a consistent, modular, and
+      composable way.
+    '';
+    homepage = https://github.com/facebook/wangle;
+    license = licenses.asl20;
+    platforms = [ "x86_64-linux" "x86_64-darwin" ];
+    maintainers = with maintainers; [ pierreis ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3c661f6daf5a..abd2ee2041f0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10388,6 +10388,8 @@ in
 
   folly = callPackage ../development/libraries/folly { };
 
+  wangle = callPackage ../development/libraries/wangle { };
+
   folks = callPackage ../development/libraries/folks { };
 
   makeFontsConf = let fontconfig_ = fontconfig; in {fontconfig ? fontconfig_, fontDirectories}:
