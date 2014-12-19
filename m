From: "Matej Cotman" <cotman.matej@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libevhtp: add new package
Date: Fri, 19 Dec 2014 13:38:39 +0000
Message-ID: <5395.patch.9aefc6ba1e7e@nixpkgs.nixlore.dev>
In-Reply-To: <5395@nixpkgs.nixlore.dev>
References: <5395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5395/commits/9aefc6ba1e7e1673e5d8863b1d60fadbbd3eec5b
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libevhtp/default.nix            | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/development/libraries/libevhtp/default.nix

diff --git a/pkgs/development/libraries/libevhtp/default.nix b/pkgs/development/libraries/libevhtp/default.nix
new file mode 100644
index 000000000000..ca4c12c6026f
--- /dev/null
+++ b/pkgs/development/libraries/libevhtp/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchurl, libevent, cmake, openssl }:
+
+stdenv.mkDerivation rec
+{
+  version = "1.2.9";
+  name = "libevhtp-${version}";
+
+  src = fetchurl
+  {
+    url = "https://github.com/ellzey/libevhtp/archive/${version}.tar.gz";
+    sha256 = "0z59qjrmz20ifb7ak03bvj2bxbpl038vd6301dgbw4ajmdfi4iba";
+  };
+
+  configurePhase = ''
+    cd build
+    cmake -DCMAKE_INSTALL_PREFIX=$out \
+      -DOPENSSL_INCLUDE_DIR=${openssl}/include \
+      -DLIBEVENT_OPENSSL_LIBRARY=${openssl}/lib ..
+  '';
+
+  buildInputs = [ libevent cmake openssl ];
+
+  meta =
+  {
+    homepage = "https://github.com/ellzey/libevhtp";
+    description = "A more flexible replacement for libevent's httpd API";
+    license = stdenv.lib.licenses.gpl3;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.matejc ];
+  };
+}
