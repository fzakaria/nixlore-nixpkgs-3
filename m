From: "Sumit Vij" <sumit.vij@lookout.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] pythonPackages.pyvmomi: init at 6.0.0
Date: Thu, 12 May 2016 05:55:12 +0000
Message-ID: <15400.patch.6d34430f23e4@nixpkgs.nixlore.dev>
In-Reply-To: <15400@nixpkgs.nixlore.dev>
References: <15400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15400/commits/6d34430f23e48bf5a88d7f2308a66f4bdc400ccc
X-GitHub-Login: thedebugger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 876c7cc152ca..ad95962219b2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -27743,4 +27743,31 @@ in modules // {
       homepage = "https://github.com/kevin1024/vcrpy";
     };
   };
+
+  pyvmomi = buildPythonPackage rec {
+    name = "pyvmomi-${version}";
+    version = "6.0.0";
+
+    src = pkgs.fetchFromGitHub {
+      owner = "vmware";
+      repo = "pyvmomi";
+      rev = "51a54c0ca3c07aa7c3d4314d962efbce2d5b81f4";
+      sha256 = "1qxrbrrfy82dl6yqg6mffwvyzv0xwxfqpp61p1mf7ngy0cxsac50";
+    };
+
+    buildInputs = with self; [
+      testtools
+      vcrpy
+    ];
+
+    propagatedBuildInputs = with self; [
+      six
+      requests2
+    ];
+
+    meta = {
+      description = "VMware vSphere API Python Bindings";
+      homepage = "https://github.com/vmware/pyvmomi";
+    };
+  };
 }
