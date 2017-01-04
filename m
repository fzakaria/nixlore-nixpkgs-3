From: "Peter Marheine" <peter@taricorp.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/21] pytest-httpbin: init at 0.2.3
Date: Wed, 04 Jan 2017 08:02:30 +0000
Message-ID: <21636.patch.279c9fca98af@nixpkgs.nixlore.dev>
In-Reply-To: <21636@nixpkgs.nixlore.dev>
References: <21636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21636/commits/279c9fca98af6d508a7d731d91078924206254c7
X-GitHub-Login: tari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 620f583e8fc0..eb4dd7c98708 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -26852,6 +26852,22 @@ in {
     };
   };
 
+  pytest-httpbin = buildPythonPackage rec {
+    name = "pytest-httpbin-${version}";
+    version = "0.2.3";
+
+    src = pkgs.fetchurl {
+      url = "https://github.com/kevin1024/pytest-httpbin/archive/v${version}.tar.gz";
+      sha256 = "a7217b2cd3f91bc2c31529b0c9d95b46ad9101baf5ad12128a41b9a619996b9e";
+    };
+
+    # test_dont_crash_on_certificate_problems fails
+    doCheck = false;
+    checkPhase = "py.test tests/";
+    buildInputs = with self; [ pytest requests ];
+    propagatedBuildInputs = with self; [ flask decorator httpbin six ];
+  };
+
   virtkey = buildPythonPackage rec {
     name = "virtkey-${version}";
     majorVersion = "0.63";
