From: "Pierre" <github@dyn.matri.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] rsocket-cpp: init at 2019-06-13
Date: Thu, 13 Jun 2019 18:36:10 +0000
Message-ID: <63097.patch.eb5699449dfe@nixpkgs.nixlore.dev>
In-Reply-To: <63097@nixpkgs.nixlore.dev>
References: <63097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63097/commits/eb5699449dfe4a7f8651c5bd032684fd1bebac48
X-GitHub-Login: pierreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/rsocket-cpp/default.nix         | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/libraries/rsocket-cpp/default.nix

diff --git a/pkgs/development/libraries/rsocket-cpp/default.nix b/pkgs/development/libraries/rsocket-cpp/default.nix
new file mode 100644
index 000000000000..a23e283b4a59
--- /dev/null
+++ b/pkgs/development/libraries/rsocket-cpp/default.nix
@@ -0,0 +1,37 @@
+{ stdenv, fetchFromGitHub, cmake, boost, libevent, double-conversion, glog
+, google-gflags, openssl, folly }:
+
+stdenv.mkDerivation rec {
+  pname = "rsocket-cpp";
+  version = "2019-06-13";
+
+  src = fetchFromGitHub {
+    owner = "rsocket";
+    repo = "rsocket-cpp";
+    rev = "14106e93e9e78d86247778bdb1b8ce41f42cd101";
+    sha256 = "0wlpvpfdysa80y0iw87zx3a74mqy11g570gfj26b3l1j55rbw7nk";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  cmakeFlags = [
+    "-DBUILD_EXAMPLES=off"
+    "-DBUILD_TESTS=off"
+  ];
+
+  buildInputs = [
+    double-conversion
+    folly
+    glog
+    google-gflags
+    openssl
+  ];
+
+  meta = with stdenv.lib; {
+    description = "C++ implementation of RSocket";
+    homepage = https://github.com/rsocket/rsocket-cpp;
+    license = licenses.bsd3;
+    platforms = [ "x86_64-linux" "x86_64-darwin" ];
+    maintainers = with maintainers; [ pierreis ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index abd2ee2041f0..cd4f6f32faa7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10388,6 +10388,8 @@ in
 
   folly = callPackage ../development/libraries/folly { };
 
+  rsocket-cpp = callPackage ../development/libraries/rsocket-cpp { };
+
   wangle = callPackage ../development/libraries/wangle { };
 
   folks = callPackage ../development/libraries/folks { };
