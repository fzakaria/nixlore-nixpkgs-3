From: "Vladyslav Burzakovskyy" <vladislav.burzakovskij@satoshilabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] django: Init at 2.0.2
Date: Tue, 09 Jul 2019 12:52:07 +0000
Message-ID: <64518.patch.b01a7cc4e862@nixpkgs.nixlore.dev>
In-Reply-To: <64518@nixpkgs.nixlore.dev>
References: <64518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64518/commits/b01a7cc4e862c88484284221de2210faac4a4d40
X-GitHub-Login: MrMebelMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django/2_0_2.nix           | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/django/2_0_2.nix

diff --git a/pkgs/development/python-modules/django/2_0_2.nix b/pkgs/development/python-modules/django/2_0_2.nix
new file mode 100644
index 000000000000..324db5ced0db
--- /dev/null
+++ b/pkgs/development/python-modules/django/2_0_2.nix
@@ -0,0 +1,38 @@
+{ stdenv, buildPythonPackage, fetchPypi, substituteAll,
+  isPy3k,
+  geos, gdal, pytz, sqlparse,
+  withGdal ? false
+}:
+
+buildPythonPackage rec {
+  pname = "Django";
+  version = "2.0.2";
+
+  disabled = !isPy3k;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1w257da9lcvck7jhix59mq1m6r8g91fh4qlcc9jfvg7iak862fyw";
+  };
+
+  patches = stdenv.lib.optional withGdal
+    (substituteAll {
+      src = ./1.10-gis-libs.template.patch;
+      geos = geos;
+      gdal = gdal;
+      extension = stdenv.hostPlatform.extensions.sharedLibrary;
+    })
+  ;
+
+  propagatedBuildInputs = [ pytz sqlparse ];
+
+  # too complicated to setup
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "A high-level Python Web framework";
+    homepage = https://www.djangoproject.com/;
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ mrmebelman georgewhewell lsix ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index eaee38ceaeb4..21509659f425 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2541,6 +2541,8 @@ in {
     gdal = self.gdal;
   };
 
+  django_2_0_2 = callPackage ../development/python-modules/django/2_0_2.nix { };
+
   django_2_2 = callPackage ../development/python-modules/django/2_2.nix { };
 
   django_1_8 = callPackage ../development/python-modules/django/1_8.nix { };
