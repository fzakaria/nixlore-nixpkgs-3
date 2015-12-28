From: "Arda Xi" <arda@ardaxi.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] pythonPackages.service_identity: init at 14.0.0
Date: Mon, 28 Dec 2015 20:46:20 +0000
Message-ID: <12004.patch.0a4050019fd5@nixpkgs.nixlore.dev>
In-Reply-To: <12004@nixpkgs.nixlore.dev>
References: <12004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12004/commits/0a4050019fd54216de79ef9b3e723a1b250f337e
X-GitHub-Login: ArdaXi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 38144ac3f37e..f7adb6178269 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17395,6 +17395,20 @@ in modules // {
     '';
   };
 
+  service_identity = buildPythonPackage rec {
+    name = "service_identity-${version}";
+    version = "14.0.0";
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/s/service_identity/${name}.tar.gz";
+      sha256 = "0njg9bklkkp4rl2b9vsfh9aasxy3w2dmjkv9cq34jn65lwcs619i";
+    };
+
+    buildInputs = with self; [ pyasn1 pyasn1-modules pyopenssl ];
+    
+    propagatedBuildInputs = with self; [ characteristic ];
+  };
+
   setuptools_scm = buildPythonPackage rec {
     name = "setuptools_scm-${version}";
     version = "1.7.0";
