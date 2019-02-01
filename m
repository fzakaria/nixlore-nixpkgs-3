From: "Peter Romfeld" <peter.romfeld.hk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.django-proxy: init at 1.1.0
Date: Fri, 01 Feb 2019 05:00:02 +0000
Message-ID: <55032.patch.d5cccaf6f6d3@nixpkgs.nixlore.dev>
In-Reply-To: <55032@nixpkgs.nixlore.dev>
References: <55032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55032/commits/d5cccaf6f6d30fd85729d93effc08d8a6d48039f
X-GitHub-Login: peterromfeldhk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-proxy/default.nix   | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-proxy/default.nix

diff --git a/pkgs/development/python-modules/django-proxy/default.nix b/pkgs/development/python-modules/django-proxy/default.nix
new file mode 100644
index 000000000000..9856416509ba
--- /dev/null
+++ b/pkgs/development/python-modules/django-proxy/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, lib, buildPythonPackage, fetchPypi
+, requests }:
+
+buildPythonPackage rec {
+  pname = "django-proxy";
+  version = "1.1.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "04mvrs2q620vwz1hvcpnbw5gkiv44arb3ygwd6rlmwjawyx6nfiv";
+  };
+
+  # django.core.exceptions.ImproperlyConfigured (path issue with DJANGO_SETTINGS_MODULE?)
+  doCheck = false;
+
+  propagatedBuildInputs = [ requests ];
+
+  meta = with lib; {
+    description = "Simple HTTP proxy service as a Django app";
+    homepage = https://github.com/mjumbewu/django-proxy;
+    maintainers = with maintainers; [ peterromfeldhk ];
+    license = with licenses; [ unfree ]; # no license
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 41fc79cc9f2f..3f284afc9c8a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2276,6 +2276,8 @@ in {
 
   django_polymorphic = callPackage ../development/python-modules/django-polymorphic { };
 
+  django-proxy = callPackage ../development/python-modules/django-proxy { };
+
   django-rest-auth = callPackage ../development/python-modules/django-rest-auth { };
 
   django-sampledatahelper = callPackage ../development/python-modules/django-sampledatahelper { };
