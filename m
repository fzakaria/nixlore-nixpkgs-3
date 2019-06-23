From: "Tobias Happ" <tobias.happ@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] pythonPackages.django-jenkins: init at 0.110.0
Date: Sun, 23 Jun 2019 15:42:55 +0000
Message-ID: <63692.patch.ba849537d01a@nixpkgs.nixlore.dev>
In-Reply-To: <63692@nixpkgs.nixlore.dev>
References: <63692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63692/commits/ba849537d01a7a7da9a0432960fbd9624f728d8c
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-jenkins/default.nix | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-jenkins/default.nix

diff --git a/pkgs/development/python-modules/django-jenkins/default.nix b/pkgs/development/python-modules/django-jenkins/default.nix
new file mode 100644
index 000000000000..a3b51975cb7e
--- /dev/null
+++ b/pkgs/development/python-modules/django-jenkins/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, buildPythonPackage, fetchPypi, django }:
+
+buildPythonPackage rec {
+  pname = "django-jenkins";
+  version = "0.110.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0mhrnki73sk705aldj4k1ssl13qw6j2fbz41wxvxr41w6a3i98d8";
+  };
+
+  propagatedBuildInputs = [ django ];
+
+  # starts selenium server which fails with:
+  # selenium.common.exceptions.SessionNotCreatedException: Message: Unable to find a matching set of capabilities
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "Plug and play continuous integration with django and jenkins";
+    homepage = https://github.com/kmmbvnr/django-jenkins;
+    license = licenses.lgpl3;
+    maintainers = with maintainers; [ gerschtli ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6d1060c6e784..6c2ff7d835cf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2922,6 +2922,8 @@ in {
 
   django-ipware = callPackage ../development/python-modules/django-ipware { };
 
+  django-jenkins = callPackage ../development/python-modules/django-jenkins { };
+
   django-jinja = callPackage ../development/python-modules/django-jinja2 { };
 
   django-logentry-admin = callPackage ../development/python-modules/django-logentry-admin { };
