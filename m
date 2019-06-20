From: "BadDecisionsAlex" <alex.ameen.tx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] pythonPackages.django-crispy-forms: init at 1.7.2
Date: Thu, 20 Jun 2019 00:17:52 +0000
Message-ID: <63545.patch.cf23e73df7b2@nixpkgs.nixlore.dev>
In-Reply-To: <63545@nixpkgs.nixlore.dev>
References: <63545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63545/commits/cf23e73df7b2536360db1f4091632432d23d2a11
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-crispy-forms/default.nix           | 26 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-crispy-forms/default.nix

diff --git a/pkgs/development/python-modules/django-crispy-forms/default.nix b/pkgs/development/python-modules/django-crispy-forms/default.nix
new file mode 100644
index 000000000000..3ee96e29a44f
--- /dev/null
+++ b/pkgs/development/python-modules/django-crispy-forms/default.nix
@@ -0,0 +1,26 @@
+{ stdenv
+, fetchPypi
+, buildPythonPackage
+}:
+buildPythonPackage rec {
+
+  pname = "django-crispy-forms";
+  version = "1.7.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "5952bab971110d0b86c278132dae0aa095beee8f723e625c3d3fa28888f1675f";
+  };
+
+  # Checks are designed to be run by module's authors not users. Requires
+  # extensive setup of django server.
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    homepage = "http://github.com/maraujop/django-crispy-forms";
+    license = licenses.mit;
+    description = "Best way to have Django DRY forms";
+    maintainers = with maintainers; [ BadDecisionsAlex ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 331f67ae9003..86311fd78f36 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2545,6 +2545,8 @@ in {
 
   django-cors-headers = callPackage ../development/python-modules/django-cors-headers { };
 
+  django-crispy-forms = callPackage ../development/python-modules/django-crispy-forms { };
+
   django-discover-runner = callPackage ../development/python-modules/django-discover-runner { };
 
   django_environ = callPackage ../development/python-modules/django_environ { };
