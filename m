From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] django_compat: init at 1.0.8
Date: Thu, 04 Feb 2016 15:47:38 +0000
Message-ID: <12820.patch.f34d7b9cf717@nixpkgs.nixlore.dev>
In-Reply-To: <12820@nixpkgs.nixlore.dev>
References: <12820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12820/commits/f34d7b9cf717c5b37be18a9143ecd7a909b795b5
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9f2ef5d9a925..ab1fe54412d7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7833,8 +7833,27 @@ in modules // {
     };
   };
 
+  django_compat = makeOverridable ({ django ? self.django }: buildPythonPackage rec {
+    name = "django-compat-${version}";
+    version = "1.0.8";
+
+    src = pkgs.fetchurl {
+      url = "http://pypi.python.org/packages/source/d/django-compat/${name}.tar.gz";
+      sha256 = "195dgr55vzpw1fbjvbw2h35k9bfhvm5zchh2p7nzbq57xmwb3sra";
+    };
+
+    buildInputs = [ (self.django_nose.override { inherit django; }) ];
+    propagatedBuildInputs = [ django self.six ];
+
+    meta = {
+      description = "Forward and backwards compatibility layer for Django 1.4, 1.7, 1.8, and 1.9";
+      homepage = https://github.com/arteria/django-compat;
+    };
+  }) {};
+
   django_evolution = buildPythonPackage rec {
     name = "django_evolution-0.7.5";
+    
     disabled = isPy3k;
 
     src = pkgs.fetchurl {
