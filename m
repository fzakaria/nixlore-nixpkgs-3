From: "Lancelot SIX" <lsix@lancelotsix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] pythonPackages.django-raster: init at 0.1.7a1
Date: Fri, 18 Mar 2016 09:00:05 +0000
Message-ID: <14007.patch.484d4d338435@nixpkgs.nixlore.dev>
In-Reply-To: <14007@nixpkgs.nixlore.dev>
References: <14007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14007/commits/484d4d33843574b98dd13d3e21275c41707ef2a6
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 81dc744244a5..572bf471d711 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8176,6 +8176,29 @@ in modules // {
     };
   };
 
+  django_raster = buildPythonPackage rec {
+    name = "django-raster-${version}";
+    version = "0.1.7a1";
+
+    # Test data is missing
+    doCheck = false;
+
+    src = pkgs.fetchFromGitHub {
+      sha256 = "1ssvs3yf3wsk0yjsbzg9bla6kfr8dqv3hxbm2g4f3bfkxp4kj5gq";
+      rev = "011cd72d1308164b133db72123cdd2cd86fd9ed6";
+      repo = "django-raster";
+      owner = "geodesign";
+    };
+
+    propagatedBuildInputs = with self ; [ numpy django_colorful pillow psycopg2 pyparsing celery
+                                          django_1_9 ];
+
+    meta = {
+      description = "Basic raster data integration for Django";
+      homepage = https://github.com/geodesign/django-raster;
+      license = licenses.mit;
+    };
+  };
 
   django_tagging = buildPythonPackage rec {
     name = "django-tagging-0.3.1";
