From: "desiderius" <didier@devroye.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] python-packages: disables the test phase for elasticsearch-dsl
Date: Thu, 26 Feb 2015 17:10:00 +0000
Message-ID: <6573.patch.053122def0fe@nixpkgs.nixlore.dev>
In-Reply-To: <6573@nixpkgs.nixlore.dev>
References: <6573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6573/commits/053122def0fe0816d78dc8d890bd8e5ebc4b207e
X-GitHub-Login: desiderius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test fails with:
  ImportError: No module named test_elasticsearch_dsl
---
 pkgs/top-level/python-packages.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8f0ab4df11e6..91e95f41aea0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2599,7 +2599,10 @@ let
       md5 = "6cbc9ed7aefb3ef804be4e3b318b2570";
     };
 
-    buildInputs = with self; [ covCore dateutil elasticsearch mock pytest pytestcov urllib3 ];
+    buildInputs = with self; [ covCore dateutil elasticsearch mock pytest pytestcov unittest2 urllib3 ];
+
+    # ImportError: No module named test_elasticsearch_dsl
+    doCheck = false;
 
     meta = {
       description = "Python client for Elasticsearch";
