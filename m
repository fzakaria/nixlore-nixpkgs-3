From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] django_hijack: init at 2.0.3
Date: Thu, 04 Feb 2016 15:47:39 +0000
Message-ID: <12820.patch.2c446da0df26@nixpkgs.nixlore.dev>
In-Reply-To: <12820@nixpkgs.nixlore.dev>
References: <12820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12820/commits/2c446da0df262218a18ff73a5f2c1ccd1b81cf56
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ab1fe54412d7..28b2f9a39b7a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7950,6 +7950,23 @@ in modules // {
     };
   };
 
+  django_hijack = ({ django ? self.django }: buildPythonPackage rec {
+    name = "django-hijack-${version}";
+    version = "2.0.3";
+
+    src = pkgs.fetchurl {
+      url = "http://pypi.python.org/packages/source/d/django-hijack/${name}.tar.gz";
+      sha256 = "1s2pnm2ynbs03m5m2asg06szkw634c56mcnp0jq29vgma49jdlyd";
+    };
+
+    propagatedBuildInputs = [ django (self.django_compat.override { inherit django; }) ];
+
+    meta = {
+      description = "Allows superusers to hijack (=login as) and work on behalf of another user";
+      homepage = https://github.com/arteria/django-hijack;
+    };
+  }) {};
+
   django_nose = makeOverridable ({ django ? self.django }: buildPythonPackage rec {
     name = "django-nose-${version}";
     version = "1.4.3";
