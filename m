From: "Mitch Tishmack" <mitch.tishmack@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pythonPackages.nose-parameterized: init at 0.5.0
Date: Sun, 22 Nov 2015 21:00:35 +0000
Message-ID: <11216.patch.77fc934dd6e5@nixpkgs.nixlore.dev>
In-Reply-To: <11216@nixpkgs.nixlore.dev>
References: <11216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11216/commits/77fc934dd6e582b8d598e73217f37839c5fa6364
X-GitHub-Login: mitchty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 025e278b2e71..b9101caa5a31 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3305,6 +3305,24 @@ let
     };
   });
 
+  nose-parameterized = buildPythonPackage (rec {
+    name = "nose-parameterized-${version}";
+    version = "0.5.0";
+
+    src = pkgs.fetchurl {
+      url = "http://pypi.python.org/packages/source/n/nose-parameterized/${name}.tar.gz";
+      sha256 = "a11c41b0cf8218e7cdc19ab7a1bdf5c141d161cd2350daee819473cc63cd0685";
+    };
+
+    propagatedBuildInputs = with self; [ self.six ];
+
+    meta = {
+      description = "Parameterized testing with any Python test framework";
+      homepage = http://pypi.python.org/pypi/nose-parameterized;
+      license = licenses.bsd3;
+    };
+  });
+
   dateutil = buildPythonPackage (rec {
     name = "dateutil-${version}";
     version = "2.4.2";
