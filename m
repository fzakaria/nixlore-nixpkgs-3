From: "Peter Marheine" <peter@taricorp.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/21] vcrpy: init at 1.10.5
Date: Wed, 04 Jan 2017 08:02:31 +0000
Message-ID: <21636.patch.73417c95e9df@nixpkgs.nixlore.dev>
In-Reply-To: <21636@nixpkgs.nixlore.dev>
References: <21636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21636/commits/73417c95e9df4f614ce6c86bbbdc31d90906c5be
X-GitHub-Login: tari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index eb4dd7c98708..a4b02d078974 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -26868,6 +26868,33 @@ in {
     propagatedBuildInputs = with self; [ flask decorator httpbin six ];
   };
 
+  vcrpy = buildPythonPackage rec {
+    name = "vcrpy-${version}";
+    version = "1.10.5";
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/v/vcrpy/${name}.tar.gz";
+      sha256 = "c70464484e036e6e9339df433bca813174e14828e42886622d416e2fcd63768a";
+    };
+
+    # These tests try to use the network to reach external services.
+    patchPhase = ''
+      rm tests/unit/test_stubs.py tests/integration/test_wild.py
+    '';
+    checkPhase = ''
+      cat $(python -c 'import requests; print(requests.certs.where())') \
+          $(python -m pytest_httpbin.certs) > certs.pem
+      export REQUESTS_CA_BUNDLE=certs.pem
+      py.test
+    '';
+    buildInputs = with self; [ pytest pytest-httpbin mock requests2 ];
+    propagatedBuildInputs = with self; [ six wrapt pyyaml ]
+      ++ (if isPy27 then [ contextlib2 mock ] else [ yarl ]);
+    # 2.6 and older require backport_collections which isn't packaged, and
+    # 3.3 isn't supported at all.
+    disabled = (pythonOlder "2.7") || isPy33;
+  };
+
   virtkey = buildPythonPackage rec {
     name = "virtkey-${version}";
     majorVersion = "0.63";
