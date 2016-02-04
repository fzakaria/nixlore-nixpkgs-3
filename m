From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] django_nose: init at 1.4.3
Date: Thu, 04 Feb 2016 15:47:37 +0000
Message-ID: <12820.patch.d8cc1ced4048@nixpkgs.nixlore.dev>
In-Reply-To: <12820@nixpkgs.nixlore.dev>
References: <12820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12820/commits/d8cc1ced4048f460de9970cce466476c32925bc7
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b6757094e896..9f2ef5d9a925 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7931,6 +7931,26 @@ in modules // {
     };
   };
 
+  django_nose = makeOverridable ({ django ? self.django }: buildPythonPackage rec {
+    name = "django-nose-${version}";
+    version = "1.4.3";
+
+    src = pkgs.fetchurl {
+      url = "http://pypi.python.org/packages/source/d/django-nose/${name}.tar.gz";
+      sha256 = "0rl9ipa98smprlw56xqlhzhps28p84wg0640qlyn0rjyrpsdmf0r";
+    };
+
+    # vast dependency list
+    doCheck = false;
+
+    propagatedBuildInputs = [ django self.nose ];
+
+    meta = {
+      description = "Provides all the goodness of nose in your Django tests";
+      homepage = https://github.com/django-nose/django-nose;
+    };
+  }) {};
+
   django_redis = makeOverridable ({ django ? self.django }: buildPythonPackage rec {
     name = "django-redis-${version}";
     version = "4.2.0";
