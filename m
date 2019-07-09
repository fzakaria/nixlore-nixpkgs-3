From: "Vladyslav Burzakovskyy" <vladislav.burzakovskij@satoshilabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.django-ranged-response: init at 0.2.0
Date: Tue, 09 Jul 2019 13:25:16 +0000
Message-ID: <64523.patch.f35088faf9d4@nixpkgs.nixlore.dev>
In-Reply-To: <64523@nixpkgs.nixlore.dev>
References: <64523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64523/commits/f35088faf9d4324b403fcdbd2622035b8241bd24
X-GitHub-Login: MrMebelMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-ranged-response/default.nix        | 23 +++++++++++++++++++
 .../django-simple-captcha/default.nix         | 10 ++++----
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 31 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/python-modules/django-ranged-response/default.nix

diff --git a/pkgs/development/python-modules/django-ranged-response/default.nix b/pkgs/development/python-modules/django-ranged-response/default.nix
new file mode 100644
index 000000000000..29b2baf89cdc
--- /dev/null
+++ b/pkgs/development/python-modules/django-ranged-response/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, fetchurl, fetchPypi, buildPythonPackage, django }:
+
+buildPythonPackage rec {
+  pname = "django-ranged-response";
+  version = "0.2.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "11gr3jpmb5rvg3scv026kjwwkmnxwivgq5ypxadnnc9p58szy7zp";
+  };
+
+  # tests not included in PyPi package, github source is not up to date with 0.2.0
+  doCheck = false;
+
+  propagatedBuildInputs = [ django ];
+
+  meta = with stdenv.lib; {
+    description = "A modified FileResponse that returns `Content-Range` headers with the HTTP response, so browsers (read Safari 9+) that request the file, can stream the response properly";
+    homepage = "https://github.com/wearespindle/django-ranged-fileresponse";
+    license = licenses.mit;
+    maintainers = with maintainers; [ mrmebelman ];
+  };
+}
diff --git a/pkgs/development/python-modules/django-simple-captcha/default.nix b/pkgs/development/python-modules/django-simple-captcha/default.nix
index ba6cfc9bc4f1..e90673f38f8e 100644
--- a/pkgs/development/python-modules/django-simple-captcha/default.nix
+++ b/pkgs/development/python-modules/django-simple-captcha/default.nix
@@ -1,13 +1,15 @@
-{ stdenv, fetchurl, python, buildPythonPackage, six, testfixtures,
+{ stdenv, buildPythonPackage, fetchFromGitHub, python, six, testfixtures,
 django, django-ranged-response, pillow }:
 
 buildPythonPackage rec {
   pname = "django-simple-captcha";
   version = "0.5.11";
 
-  src = fetchurl {
-    url = "https://files.pythonhosted.org/packages/86/d4/5baf10bfc9eb7844872c256898a405e81f22f7213e008ec90875689f913d/django-simple-captcha-0.5.11.zip";
-    sha256 = "0zws9my33ayrxpprxw4k68mimpj8ganff28343xxzqvv415mqkp1";
+  src = fetchFromGitHub {
+    owner = "mbi";
+    repo = "django-simple-captcha";
+    rev = "v${version}";
+    sha256 = "0wdfhag3ybvsmxyklly0fi0p5zbi6bf46z9si64glgk3nq3ipg7z";
   };
 
   checkInputs = [ testfixtures ];
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d113e4e5b1dc..4a21f75d4b0b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2585,6 +2585,8 @@ in {
 
   django_polymorphic = callPackage ../development/python-modules/django-polymorphic { };
 
+  django-ranged-response = callPackage ../development/python-modules/django-ranged-response { };
+
   django-rest-auth = callPackage ../development/python-modules/django-rest-auth { };
 
   django-sampledatahelper = callPackage ../development/python-modules/django-sampledatahelper { };
