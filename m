From: "Sumit Vij" <sumit.vij@lookout.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] pythongPackages.vcrvp: init at 1.7.4
Date: Thu, 12 May 2016 05:55:11 +0000
Message-ID: <15400.patch.2e3557fd804d@nixpkgs.nixlore.dev>
In-Reply-To: <15400@nixpkgs.nixlore.dev>
References: <15400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15400/commits/2e3557fd804de46bde31ab0a0e4904cdf6d0dd4c
X-GitHub-Login: thedebugger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 37 ++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9369018002f1..876c7cc152ca 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -27706,4 +27706,41 @@ in modules // {
       homepage = "https://github.com/kevin1024/pytest-httpbin";
     };
   };
+
+  vcrpy = buildPythonPackage rec {
+    name = "vcrpy-${version}";
+    version = "1.7.4";
+
+    src = pkgs.fetchFromGitHub {
+      owner = "kevin1024";
+      repo = "vcrpy";
+      rev = "v${version}";
+      sha256 = "1inm22xlnlb4xxcrrmrm3j73kffksb2838ypgykjbsjid8xvqdsd";
+    };
+
+    # https://github.com/kevin1024/vcrpy/commit/4e36997e1af248a96b1424b6975f5022baa9352f
+    # test_urllib2 fails with SSL_VERIFICATION_ERROR. Above commit (unreleased)
+    # sets the correct cacert path
+    doCheck = false;
+
+    buildInputs = with self; [
+      pytest
+      mock
+      pytestHttpbin
+      pytest-localserver
+    ];
+
+    propagatedBuildInputs = with self; [
+      pyyaml
+      six
+      wrapt
+      contextlib2
+      mock
+    ];
+
+    meta = {
+      description = "Automatically mock your HTTP interactions to simplify and speed up testing";
+      homepage = "https://github.com/kevin1024/vcrpy";
+    };
+  };
 }
