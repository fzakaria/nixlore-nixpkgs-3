From: "Lancelot SIX" <lsix@lancelotsix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.django_accept_header: init at 0.3.2
Date: Sun, 25 Sep 2016 19:54:13 +0000
Message-ID: <18960.patch.81562f0d57a7@nixpkgs.nixlore.dev>
In-Reply-To: <18960@nixpkgs.nixlore.dev>
References: <18960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18960/commits/81562f0d57a7c1f4b9e1efa92945915d8bbaf2c7
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 56540965a078..1c7f2ed7161e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9480,6 +9480,25 @@ in modules // {
     };
   };
 
+  django_accept_header = buildPythonPackage rec {
+    name = "django-accept-header-${version}";
+    version = "0.3.2";
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/d/django-accept-header/${name}.tar.gz";
+      sha256 = "1a8jwxx2y0vylpwhfp3j1zhdzx3d8y0pgc3566xg81md6091ngrl";
+    };
+
+    buildInputs =  with self; [ pytest ];
+    propagatedBuildInputs = with self; [ django ];
+
+    meta = {
+      descriotion = "A Django middleware that inspects the HTTP Accept headers sent by browsers";
+      homepage = https://github.com/fladi/django-accept-header;
+      license = licenses.free; # ISC License (ISCL), MIT like
+    };
+  };
+
   django_appconf = buildPythonPackage rec {
     name = "django-appconf-${version}";
     version = "1.0.1";
