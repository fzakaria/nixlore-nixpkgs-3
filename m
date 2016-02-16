From: "desiderius" <didier@devroye.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.gunicorn: 19.1.0 -> 19.4.5
Date: Tue, 16 Feb 2016 14:34:30 +0000
Message-ID: <13033.patch.2a7ba88f9405@nixpkgs.nixlore.dev>
In-Reply-To: <13033@nixpkgs.nixlore.dev>
References: <13033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13033/commits/2a7ba88f94053e53c45b15c01b3c721ce83c03b2
X-GitHub-Login: desiderius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1422ae09cc85..f8e0dddb3511 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9535,14 +9535,14 @@ in modules // {
   };
 
   gunicorn = buildPythonPackage rec {
-    name = "gunicorn-19.1.0";
+    name = "gunicorn-19.4.5";
 
     src = pkgs.fetchurl {
       url = "http://pypi.python.org/packages/source/g/gunicorn/${name}.tar.gz";
-      md5 = "3d759bec3c46a680ff010775258c4c56";
+      sha256 = "03gfl4iany6aqhcyr46jyjnj9dsl385mi37i59rrvmsafr281dak";
     };
 
-    buildInputs = with self; [ pytest ];
+    buildInputs = with self; [ pytest pytestcov ];
 
     meta = {
       homepage = http://pypi.python.org/pypi/gunicorn;
