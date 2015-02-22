From: "Shaun Bruce" <shaun.m.bruce@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Added pymongo-2.8 python package
Date: Sun, 22 Feb 2015 15:09:16 +0000
Message-ID: <6517.patch.c2c561ad4d4c@nixpkgs.nixlore.dev>
In-Reply-To: <6517@nixpkgs.nixlore.dev>
References: <6517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6517/commits/c2c561ad4d4c8bec40ebd5991dc6e8057d11a3eb
X-GitHub-Login: sbruce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 168e2532f366..7c262470400c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8742,6 +8742,23 @@ let
     };
   };
 
+  pymongo = buildPythonPackage rec {
+    name = "pymongo-2.8";
+
+    src = pkgs.fetchurl {
+      url = "http://pypi.python.org/packages/source/p/pymongo/${name}.tar.gz";
+      sha256 = "0d9rlxghqg9dqmcmrlf1lw9ap2g6npv6q4slp5agnm7vci9zchq5";
+    };
+
+    doCheck = false;
+
+    meta = {
+      homepage = "http://github.com/mongodb/mongo-python-driver";
+      license = [ "Apache-2.0" ];
+      description = "Python driver for MongoDB ";
+    };
+  };
+
   pysphere = buildPythonPackage rec {
     name = "pysphere-0.1.8";
 
