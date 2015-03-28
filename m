From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pylibmc: init at 1.5.1, adding cyrus_sasl to libmemcached's propagatedBuildInputs while we're at it
Date: Sat, 28 Mar 2015 20:36:35 +0000
Message-ID: <7055.patch.e3631008611f@nixpkgs.nixlore.dev>
In-Reply-To: <7055@nixpkgs.nixlore.dev>
References: <7055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7055/commits/e3631008611f8b8b47536951116c7db590528c09
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libmemcached/default.nix        |  4 +++-
 pkgs/top-level/python-packages.nix            | 22 +++++++++++++++++++
 2 files changed, 25 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libmemcached/default.nix b/pkgs/development/libraries/libmemcached/default.nix
index 619aa0144976..97aa00c20928 100644
--- a/pkgs/development/libraries/libmemcached/default.nix
+++ b/pkgs/development/libraries/libmemcached/default.nix
@@ -19,7 +19,9 @@ stdenv.mkDerivation rec {
       sha256 = "1nvxwdkxj2a2g39z0g8byxjwnw4pa5xlvsmdk081q63vmfywh7zb";
     });
 
-  buildInputs = [ cyrus_sasl libevent ];
+  buildInputs = [ libevent ];
+
+  propagatedBuildInputs = [ cyrus_sasl ];
 
   meta = with stdenv.lib; {
     homepage = http://libmemcached.org;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ff991be6dd71..af6e41d8cdb4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11402,6 +11402,28 @@ in modules // {
   });
 
 
+  pylibmc = buildPythonPackage rec {
+    name = "pylibmc-${version}";
+    version = "1.5.1";
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/p/pylibmc/${name}.tar.gz";
+      sha256 = "1mnd8lng9wmcihl7mxd940hy1dzzvzsb971qclrvmqf3b4c2dfpc";
+    };
+
+    buildInputs = with self; [ pkgs.libmemcached pkgs.zlib nose ];
+
+    # requires an external memcached server running
+    doCheck = false;
+
+    meta = {
+      description = "Quick and small memcached client for Python";
+      homepage = http://sendapatch.se/projects/pylibmc/;
+      license = licenses.bsd3;
+    };
+  };
+
+
   python_magic = buildPythonPackage rec {
     name = "python-magic-0.4.10";
 
