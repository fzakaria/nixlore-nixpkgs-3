From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.applicationinsights: init at 0.11.9
Date: Tue, 21 May 2019 01:53:17 +0000
Message-ID: <61778.patch.d8f4a31a3dc2@nixpkgs.nixlore.dev>
In-Reply-To: <61778@nixpkgs.nixlore.dev>
References: <61778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61778/commits/d8f4a31a3dc2fec160a30b96d6aac57c9646dd84
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applicationinsights/default.nix           | 20 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/python-modules/applicationinsights/default.nix

diff --git a/pkgs/development/python-modules/applicationinsights/default.nix b/pkgs/development/python-modules/applicationinsights/default.nix
new file mode 100644
index 000000000000..33d1734e54fb
--- /dev/null
+++ b/pkgs/development/python-modules/applicationinsights/default.nix
@@ -0,0 +1,20 @@
+{ lib, buildPythonPackage, fetchPypi }:
+
+buildPythonPackage rec {
+   pname = "applicationinsights";
+   version = "0.11.9";
+
+   src = fetchPypi {
+     inherit pname version;
+     sha256 = "1hyjdv6xnswgqvip8y164piwfach9hjkbp7vc2qzhd7amjpim89h";
+   };
+
+  meta = with lib; {
+    homepage = https://github.com/microsoft/ApplicationInsights-Python;
+    description = "This project extends the Application Insights API surface to support Python";
+    platforms = platforms.all;
+    license = licenses.mit;
+    maintainers = with maintainers; [ jonringer ];
+  };
+
+ }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fe2fc7eff36e..d6beb404ef30 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -187,6 +187,8 @@ in {
 
   aplpy = callPackage ../development/python-modules/aplpy { };
 
+  applicationinsights = callPackage ../development/python-modules/applicationinsights { };
+
   argon2_cffi = callPackage ../development/python-modules/argon2_cffi { };
 
   asana = callPackage ../development/python-modules/asana { };
