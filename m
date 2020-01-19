From: "Artur Cygan" <arczicygan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mitmproxy: 4.0.4 -> 5.0.1
Date: Sun, 19 Jan 2020 22:05:24 +0000
Message-ID: <78052.patch.b936feec6a31@nixpkgs.nixlore.dev>
In-Reply-To: <78052@nixpkgs.nixlore.dev>
References: <78052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78052/commits/b936feec6a31e057234ce1a4c97f39b6d7f9fc41
X-GitHub-Login: arcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/mitmproxy/default.nix   | 51 ++++---------------
 .../networking/mitmproxy/publicsuffix2.nix    | 13 +++++
 pkgs/tools/networking/mitmproxy/pytest5.patch | 31 -----------
 pkgs/tools/networking/mitmproxy/zstandard.nix | 13 +++++
 4 files changed, 36 insertions(+), 72 deletions(-)
 create mode 100644 pkgs/tools/networking/mitmproxy/publicsuffix2.nix
 delete mode 100644 pkgs/tools/networking/mitmproxy/pytest5.patch
 create mode 100644 pkgs/tools/networking/mitmproxy/zstandard.nix

diff --git a/pkgs/tools/networking/mitmproxy/default.nix b/pkgs/tools/networking/mitmproxy/default.nix
index 7a623ab69a68..f2f2e185a55b 100644
--- a/pkgs/tools/networking/mitmproxy/default.nix
+++ b/pkgs/tools/networking/mitmproxy/default.nix
@@ -1,71 +1,40 @@
-{ stdenv, fetchFromGitHub, python3Packages, glibcLocales, fetchpatch }:
+{ stdenv, fetchFromGitHub, python3Packages, glibcLocales }:
 
 with python3Packages;
 
+let publicsuffix2 = python3Packages.callPackage ./publicsuffix2.nix {};
+    zstandard = python3Packages.callPackage ./zstandard.nix {};
+in
 buildPythonPackage rec {
   pname = "mitmproxy";
-  version = "4.0.4";
+  version = "5.0.1";
 
   src = fetchFromGitHub {
     owner  = pname;
     repo   = pname;
     rev    = "v${version}";
-    sha256 = "14i9dkafvyl15rq2qa8xldscn5lmkk2g52kbi2hl63nzx9yibx6r";
+    sha256 = "1ywmp1pjh5acwfiqqh4zxgdnhv2a6ca008m0p31vw8czylj5slim";
   };
 
-  patches = [
-    (fetchpatch {
-      # Tests failed due to expired test certificates,
-      # https://github.com/mitmproxy/mitmproxy/issues/3316
-      # TODO: remove on next update
-      name = "test-certificates.patch";
-      url = "https://github.com/mitmproxy/mitmproxy/commit/1b6a8d6acd3d70f9b9627ad4ae9def08103f8250.patch";
-      sha256 = "03y79c25yir7d8xj79czdc81y3irqq1i3ks9ca0mv1az8b7xsvfv";
-    })
-    (fetchpatch {
-      # 0.13 <= wsproto < 0.14 patch
-      # https://github.com/mitmproxy/mitmproxy/issues/3459
-      # TODO: remove on next update
-      name = "wsproto-0.13.patch";
-      url = "https://github.com/mitmproxy/mitmproxy/commit/70777a1b6ed64af9cafcdef223a8a260ecc96864.patch";
-      sha256 = "1ddxdr7js510kzyq3gyks4k5k1n8zb1i9amxw7wzmi1dcg8kqw9a";
-      # We strip these bounds anyway
-      excludes = [ "setup.py" ];
-    })
-    (fetchpatch {
-      # Fix for newer pytest disallowing calling fixtures
-      # https://github.com/mitmproxy/mitmproxy/issues/3403
-      # TODO: remove on next update
-      name = "dont-call-fixtures.patch";
-      url = "https://github.com/mitmproxy/mitmproxy/commit/ce28721458c8cc71de86513a5110676e9763041b.patch";
-      sha256 = "05pljr28lx7l1xgswqr9sz8dnhvc7npzh8xg2p9hignf159kd54d";
-      # Irrelevant in nixpkgs
-      excludes = [ "setup.py" "setup.cfg" "release/docker/*" ];
-    })
-    ./pytest5.patch
-  ];
-
   postPatch = ''
     # remove dependency constraints
     sed 's/>=\([0-9]\.\?\)\+\( \?, \?<\([0-9]\.\?\)\+\)\?//' -i setup.py
+    sed 's/==\([0-9]\.\?\)\+\( \?, \?<\([0-9]\.\?\)\+\)\?//' -i setup.py
   '';
 
-  doCheck = (!stdenv.isDarwin);
-
-  # examples.complex.xss_scanner doesn't import correctly with pytest5
   checkPhase = ''
     export HOME=$(mktemp -d)
     export LC_CTYPE=en_US.UTF-8
-    pytest --ignore test/examples \
-      -k 'not test_find_unclaimed_URLs and not test_tcp'
+    pytest -k 'not test_find_unclaimed_URLs and not test_tcp'
   '';
 
   propagatedBuildInputs = [
     blinker click certifi cryptography
     h2 hyperframe kaitaistruct passlib
     pyasn1 pyopenssl pyparsing pyperclip
-    ruamel_yaml tornado urwid brotlipy
+    ruamel_yaml tornado urwid brotli
     sortedcontainers ldap3 wsproto setuptools
+    publicsuffix2 zstandard flask protobuf
   ];
 
   checkInputs = [
diff --git a/pkgs/tools/networking/mitmproxy/publicsuffix2.nix b/pkgs/tools/networking/mitmproxy/publicsuffix2.nix
new file mode 100644
index 000000000000..392630fae108
--- /dev/null
+++ b/pkgs/tools/networking/mitmproxy/publicsuffix2.nix
@@ -0,0 +1,13 @@
+{ stdenv, buildPythonPackage, fetchPypi, python3Packages }:
+
+buildPythonPackage rec {
+  pname = "publicsuffix2";
+  version = "2.20191221";
+
+  checkInputs = [ python3Packages.requests ];
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0yzysvfj1najr1mb4pcqrbmjir3xpb69rlffln95a3cdm8qwry00";
+  };
+}
diff --git a/pkgs/tools/networking/mitmproxy/pytest5.patch b/pkgs/tools/networking/mitmproxy/pytest5.patch
deleted file mode 100644
index bfbf7253b9c4..000000000000
--- a/pkgs/tools/networking/mitmproxy/pytest5.patch
+++ /dev/null
@@ -1,31 +0,0 @@
-diff --git a/test/mitmproxy/net/test_tls.py b/test/mitmproxy/net/test_tls.py
-index 489bf89f..c78472e3 100644
---- a/test/mitmproxy/net/test_tls.py
-+++ b/test/mitmproxy/net/test_tls.py
-@@ -87,14 +87,16 @@ def test_get_client_hello():
-     rfile = io.BufferedReader(io.BytesIO(
-         FULL_CLIENT_HELLO_NO_EXTENSIONS[:30]
-     ))
--    with pytest.raises(exceptions.TlsProtocolException, message="Unexpected EOF"):
-+    with pytest.raises(exceptions.TlsProtocolException):
-         tls.get_client_hello(rfile)
-+        pytest.fail("Unexpected EOF")
- 
-     rfile = io.BufferedReader(io.BytesIO(
-         b"GET /"
-     ))
--    with pytest.raises(exceptions.TlsProtocolException, message="Expected TLS record"):
-+    with pytest.raises(exceptions.TlsProtocolException):
-         tls.get_client_hello(rfile)
-+        pytest.fail("Expected TLS record")
- 
- 
- class TestClientHello:
-@@ -153,5 +155,6 @@ class TestClientHello:
-             b"\x01\x00\x00\x03" +  # handshake header
-             b"foo"
-         ))
--        with pytest.raises(exceptions.TlsProtocolException, message='Cannot parse Client Hello'):
-+        with pytest.raises(exceptions.TlsProtocolException):
-             tls.ClientHello.from_file(rfile)
-+            pytest.fail('Cannot parse Client Hello')
diff --git a/pkgs/tools/networking/mitmproxy/zstandard.nix b/pkgs/tools/networking/mitmproxy/zstandard.nix
new file mode 100644
index 000000000000..8f9e78a1ac7b
--- /dev/null
+++ b/pkgs/tools/networking/mitmproxy/zstandard.nix
@@ -0,0 +1,13 @@
+{ stdenv, buildPythonPackage, fetchPypi, python3Packages }:
+
+buildPythonPackage rec {
+  pname = "zstandard";
+  version = "0.13.0";
+
+  checkInputs = [ python3Packages.hypothesis ];
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0q9msi00s93iqm8vzd839r7yc51gz54z90h5bckqyjdxa6vxijz5";
+  };
+}
