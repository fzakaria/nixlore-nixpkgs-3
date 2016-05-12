From: "Sumit Vij" <sumit.vij@lookout.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] pytest-httpbin: init at 0.2.0
Date: Thu, 12 May 2016 05:55:10 +0000
Message-ID: <15400.patch.05b8f81e7a1a@nixpkgs.nixlore.dev>
In-Reply-To: <15400@nixpkgs.nixlore.dev>
References: <15400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15400/commits/05b8f81e7a1a6c54901219372ad997b988d200a6
X-GitHub-Login: thedebugger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3413f2407244..9369018002f1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -27678,4 +27678,32 @@ in modules // {
       homepage = "https://github.com/Cairnarvon/uptime";
     };
   };
+
+  pytestHttpbin = buildPythonPackage rec {
+    name = "pytest-httpbin-${version}";
+    version = "0.2.0";
+
+    src = pkgs.fetchFromGitHub {
+      owner = "kevin1024";
+      repo = "pytest-httpbin";
+      rev = "ae314b2a18eecac2a9d3b2034bfede9805ce7907";
+      sha256 = "0j5rcqlh59sqcv6csnk0i73xi5p43h32ynnz550q8pv9q68lzqa2";
+    };
+
+    buildInputs = with self; [
+      pytest
+    ];
+
+    propagatedBuildInputs = with self; [
+      flask
+      decorator
+      httpbin
+      six
+    ];
+
+    meta = {
+      description = "Easily test your HTTP library against a local copy of httpbin.org";
+      homepage = "https://github.com/kevin1024/pytest-httpbin";
+    };
+  };
 }
