From: =?utf-8?q?Maxime_D=C3=A9n=C3=A8s?= <mail@maximedenes.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.sphinxcontrib-navtree: init at 0.3.0
Date: Wed, 07 Mar 2018 19:08:51 +0000
Message-ID: <36442.patch.15f953139091@nixpkgs.nixlore.dev>
In-Reply-To: <36442@nixpkgs.nixlore.dev>
References: <36442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36442/commits/15f9531390914c19284c6b5e13f0b5937c66afbc
X-GitHub-Login: maximedenes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4568d4b7ec27..cc9fc7deee1e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16324,6 +16324,17 @@ in {
     };
   });
 
+  sphinxcontrib-navtree = buildPythonPackage rec {
+    version = "0.3.0";
+    name = "sphinxcontrib-navtree-${version}";
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/s/sphinx-navtree-0.3.0.tar.gz";
+      sha256 = "1nqcsbqwr8ihk1fv534i0naag1qw04f7ibcgl2j8csvkh8q90b4p";
+    };
+
+    propagatedBuildInputs = with self; [sphinx];
+  };
+
   sphinxcontrib_newsfeed = buildPythonPackage (rec {
     name = "sphinxcontrib-newsfeed-${version}";
     version = "0.1.4";
