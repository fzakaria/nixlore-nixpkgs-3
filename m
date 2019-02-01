From: "Krishnan Rajiyah" <krishnan.rajiyah@trustedkey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.django-storages: init at 1.7.1
Date: Fri, 01 Feb 2019 04:41:57 +0000
Message-ID: <55030.patch.1f956808b1ab@nixpkgs.nixlore.dev>
In-Reply-To: <55030@nixpkgs.nixlore.dev>
References: <55030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55030/commits/1f956808b1ab130f2d61aa908e3c4ca1f2baacd2
X-GitHub-Login: peterromfeldhk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-storages/default.nix               | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-storages/default.nix

diff --git a/pkgs/development/python-modules/django-storages/default.nix b/pkgs/development/python-modules/django-storages/default.nix
new file mode 100644
index 000000000000..65ab186e2cdf
--- /dev/null
+++ b/pkgs/development/python-modules/django-storages/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, lib, buildPythonPackage, isPyPy, fetchFromGitHub
+, django }:
+
+buildPythonPackage rec {
+  pname = "django-storages";
+  version = "1.7.1";
+
+  disabled = isPyPy;
+
+  src = fetchFromGitHub {
+    owner = "jschneier";
+    repo = pname;
+    rev = version;
+    sha256 = "0jcsh311af1yh5g9p79k27594wrjypphmdrabwv6nnjmwqb4igzg";
+  };
+
+  propagatedBuildInputs = [ django ];
+
+  # django.core.exceptions.ImproperlyConfigured
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Provide a variety of Django storage backends";
+    homepage = https://github.com/jschneier/django-storages;
+    maintainers = with maintainers; [ Krajiyah ];
+    # license = with licenses; [ ??? ]; # not sure what license that is
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4db7eb9fbf71..65ca496f01e1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2276,6 +2276,8 @@ in {
 
   django-sr = callPackage ../development/python-modules/django-sr { };
 
+  django-storages = callPackage ../development/python-modules/django-storages { };
+
   django_tagging = callPackage ../development/python-modules/django_tagging { };
 
   django_tagging_0_4_3 = if
