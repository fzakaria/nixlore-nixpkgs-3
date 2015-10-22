From: "Florent Becker" <florent.becker@ens-lyon.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python-joblib: init at 0.9.0b4
Date: Thu, 22 Oct 2015 17:44:46 +0000
Message-ID: <10544.patch.09cdafcb5b27@nixpkgs.nixlore.dev>
In-Reply-To: <10544@nixpkgs.nixlore.dev>
References: <10544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10544/commits/09cdafcb5b27497b14114b343c14474841db050d
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8d2b85b5ad67..010a1706d1a4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4912,6 +4912,21 @@ let
   };
 
 
+  joblib = buildPythonPackage rec {
+    name = "joblib-${version}";
+    version = "0.9.0b4";
+    src = pkgs.fetchurl {
+      url = https://pypi.python.org/packages/source/j/joblib/joblib-0.9.0b4.tar.gz;
+      md5 = "e0d79a085d4773c7a61cd38b4fb6dad5";
+    };
+
+    buildInputs = with self; with pkgs;  [ ];
+
+    propagatedBuildInputs = with self; [ ];
+
+  };
+
+
   hypatia = buildPythonPackage rec {
     name = "hypatia-0.3";
 
