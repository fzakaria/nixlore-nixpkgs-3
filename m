From: "Asko Soukka" <asko.soukka@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lightning-python: init at 1.2.1
Date: Sat, 31 Oct 2015 18:53:55 +0000
Message-ID: <10759.patch.86a14d9ad436@nixpkgs.nixlore.dev>
In-Reply-To: <10759@nixpkgs.nixlore.dev>
References: <10759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10759/commits/86a14d9ad436af1673876d9d3ed7c5efb7555497
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 292b758b5c0b..1c1c8cfe04a0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4453,8 +4453,34 @@ let
       homepage = http://github.com/heynemann/libthumbor;
       license = licenses.mit;
     };
+  };
+
+  lightning = buildPythonPackage rec {
+    version = "1.2.1";
+    name = "lightning-python-${version}";
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/l/lightning-python/${name}.tar.gz";
+      sha256 = "3987d7d4a634bdb6db9bcf212cf4d2f72bab5bc039f4f6cbc02c9d01c4ade792";
+    };
+
+    buildInputs = with self; [ pytest ];
+
+    propagatedBuildInputs = with self; [
+      jinja2
+      matplotlib
+      numpy
+      requests
+      six
+    ];
 
+    meta = {
+      description = "A Python client library for the Lightning data visualization server";
+      homepage = http://lightning-viz.org;
+      license = licenses.mit;
+    };
   };
+
   lti = buildPythonPackage rec {
     version = "0.4.0";
     name = "PyLTI-${version}";
