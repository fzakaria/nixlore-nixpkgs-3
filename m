From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] lix: apply patches to fix compatibility with latest pytest + openssl
Date: Fri, 01 Jan 2027 09:53:27 +0000
Message-ID: <610097.patch.8e597bb4ba39@nixpkgs.nixlore.dev>
In-Reply-To: <610097@nixpkgs.nixlore.dev>
References: <610097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610097/commits/8e597bb4ba39f2adbcb6edca93fccf32a557d3a6
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[whispers: the pytest changes aren't needed for 26.11, but no harm]

(cherry picked from commit a04374a7396a650d11908e3350e9384701b44ca9)
---
 pkgs/tools/package-management/lix/default.nix | 19 ++++++++++
 .../lix/lix-f1-subjectaltname.patch           | 17 +++++++++
 .../lix/lix-f2-subjectaltname.patch           | 35 +++++++++++++++++++
 3 files changed, 71 insertions(+)
 create mode 100644 pkgs/tools/package-management/lix/lix-f1-subjectaltname.patch
 create mode 100644 pkgs/tools/package-management/lix/lix-f2-subjectaltname.patch

diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index d082a2463444..e03426e26c80 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -40,6 +40,12 @@ let
     hash = "sha256-V6Q9XFsdla/OPwGPvAkb8mBisdfQbkaNKqpCfL3Tk4U=";
   };
 
+  lixFunctional2Pytest92Patch = fetchpatch {
+    name = "lix-f2-fix-pytest-92.patch";
+    url = "https://git.lix.systems/lix-project/lix/commit/da597de8a20eb4f6d0030e5e3e6d684a251e4aaf.patch";
+    hash = "sha256-FAt83q8aQ7N5sO0BcvvwH9iKiJ8VlS/kzH0Nbd/rt6Y=";
+  };
+
   makeLixScope =
     {
       attrName,
@@ -185,6 +191,12 @@ lib.makeExtensible (
         patches = [
           ./lix-rs-tests-whole-archive.patch
           ./darwin-libcxx-nodiscard.patch
+          lixFunctional2Pytest92Patch
+
+          # this patch is not fetched and split into f1 and f2 parts
+          # because 2.95 does not have the f2 test
+          ./lix-f1-subjectaltname.patch
+          ./lix-f2-subjectaltname.patch
         ];
       };
     };
@@ -196,6 +208,9 @@ lib.makeExtensible (
         patches = [
           lixFunctional2TimeoutPatch
           ./darwin-libcxx-nodiscard.patch
+          lixFunctional2Pytest92Patch
+
+          ./lix-f1-subjectaltname.patch
         ];
       };
     };
@@ -207,6 +222,10 @@ lib.makeExtensible (
         patches = [
           ./lix-rs-tests-whole-archive.patch
           ./darwin-libcxx-nodiscard.patch
+          lixFunctional2Pytest92Patch
+
+          ./lix-f1-subjectaltname.patch
+          ./lix-f2-subjectaltname.patch
         ];
       };
     };
diff --git a/pkgs/tools/package-management/lix/lix-f1-subjectaltname.patch b/pkgs/tools/package-management/lix/lix-f1-subjectaltname.patch
new file mode 100644
index 000000000000..38798e1dbc8e
--- /dev/null
+++ b/pkgs/tools/package-management/lix/lix-f1-subjectaltname.patch
@@ -0,0 +1,17 @@
+diff --git a/tests/functional/mtls-substituter-ssl-client-cert.sh b/tests/functional/mtls-substituter-ssl-client-cert.sh
+index 721a3a500..d992b5e41 100755
+--- a/tests/functional/mtls-substituter-ssl-client-cert.sh
++++ b/tests/functional/mtls-substituter-ssl-client-cert.sh
+@@ -18,8 +18,10 @@ openssl req -new -x509 -days 1 -key "$TEST_ROOT/ca.key" -out "$TEST_ROOT/ca.crt"
+ # Generate server certificate with EC key
+ openssl ecparam -genkey -name prime256v1 -out "$TEST_ROOT/server.key" 2>/dev/null
+ openssl req -new -key "$TEST_ROOT/server.key" -out "$TEST_ROOT/server.csr" \
+-  -subj "/C=US/ST=Test/L=Test/O=TestServer/CN=localhost" 2>/dev/null
+-openssl x509 -req -days 1 -in "$TEST_ROOT/server.csr" -CA "$TEST_ROOT/ca.crt" -CAkey "$TEST_ROOT/ca.key" \
++  -subj "/C=US/ST=Test/L=Test/O=TestServer/CN=localhost" \
++  -addext "subjectAltName=DNS:localhost" 2>/dev/null
++openssl x509 -req -days 1 -in "$TEST_ROOT/server.csr" -copy_extensions copy \
++  -CA "$TEST_ROOT/ca.crt" -CAkey "$TEST_ROOT/ca.key" \
+   -sha256 -set_serial 01 -out "$TEST_ROOT/server.crt" 2>/dev/null
+ 
+ # Generate client certificate with EC key
diff --git a/pkgs/tools/package-management/lix/lix-f2-subjectaltname.patch b/pkgs/tools/package-management/lix/lix-f2-subjectaltname.patch
new file mode 100644
index 000000000000..dda5c8ba080b
--- /dev/null
+++ b/pkgs/tools/package-management/lix/lix-f2-subjectaltname.patch
@@ -0,0 +1,35 @@
+diff --git a/tests/functional2/store/test_fetch_credentials.py b/tests/functional2/store/test_fetch_credentials.py
+index 78d869a22..d3faa8fcc 100644
+--- a/tests/functional2/store/test_fetch_credentials.py
++++ b/tests/functional2/store/test_fetch_credentials.py
+@@ -74,6 +74,8 @@ def create_certs(files: Path):
+                 files / "server.csr",
+                 "-subj",
+                 "/CN=localhost",
++                "-addext",
++                "subjectAltName=DNS:localhost"
+             ]
+         ).returncode
+         == 0
+@@ -88,6 +90,8 @@ def create_certs(files: Path):
+                 "1",
+                 "-in",
+                 files / "server.csr",
++                "-copy_extensions",
++                "copy",
+                 "-CA",
+                 files / "ca.crt",
+                 "-CAkey",
+@@ -199,10 +203,8 @@ def test_fetch_missing_ca_option(
+
+         error = nix.nix(parameters).run().expect(1).stderr_plain
+
+-        assert (
+-            error
+-            == f"error: unable to download '{parameters[3]}': SSL certificate OpenSSL verify result: unable to get local issuer certificate (20) (curl error code=60)"
+-        )
++        assert f"error: unable to download '{parameters[3]}'" in error
++        assert "unable to get local issuer certificate" in error
+
+
+ @with_files(ssl_files)
