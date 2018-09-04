From: "Qoli" <qoli@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Disable some tests so LibreSSL works.
Date: Tue, 04 Sep 2018 23:51:41 +0000
Message-ID: <46072.patch.284cd1d89222@nixpkgs.nixlore.dev>
In-Reply-To: <46072@nixpkgs.nixlore.dev>
References: <46072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46072/commits/284cd1d8922222bea2e9d9cb305f87c2bd53767e
X-GitHub-Login: qolii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyopenssl/default.nix          | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyopenssl/default.nix b/pkgs/development/python-modules/pyopenssl/default.nix
index 035c70f3995a..5996bbec5694 100644
--- a/pkgs/development/python-modules/pyopenssl/default.nix
+++ b/pkgs/development/python-modules/pyopenssl/default.nix
@@ -26,6 +26,19 @@ buildPythonPackage rec {
     sed -i 's/test_set_default_verify_paths/noop/' tests/test_ssl.py
     # https://github.com/pyca/pyopenssl/issues/692
     sed -i 's/test_fallback_default_verify_paths/noop/' tests/test_ssl.py
+    # https://github.com/pyca/pyopenssl/issues/791
+    sed -i 's/test_op_no_compression/noop/' tests/test_ssl.py
+    sed -i 's/test_npn_advertise_error/noop/' tests/test_ssl.py
+    sed -i 's/test_npn_select_error/noop/' tests/test_ssl.py
+    sed -i 's/test_npn_client_fail/noop/' tests/test_ssl.py
+    sed -i 's/test_npn_success/noop/' tests/test_ssl.py
+    sed -i 's/test_use_certificate_chain_file_unicode/noop/' tests/test_ssl.py
+    sed -i 's/test_use_certificate_chain_file_bytes/noop/' tests/test_ssl.py
+    sed -i 's/test_add_extra_chain_cert/noop/' tests/test_ssl.py
+    sed -i 's/test_set_session_id_fail/noop/' tests/test_ssl.py
+    sed -i 's/test_verify_with_revoked/noop/' tests/test_crypto.py
+    sed -i 's/test_set_notAfter/noop/' tests/test_crypto.py
+    sed -i 's/test_set_notBefore/noop/' tests/test_crypto.py
   '';
 
   checkPhase = ''
@@ -43,4 +56,4 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ cryptography pyasn1 idna ];
 
   checkInputs = [ pytest pretend flaky glibcLocales ];
-}
\ No newline at end of file
+}
