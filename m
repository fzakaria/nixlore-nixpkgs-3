From: "Michiel Leenaars" <ml.software@leenaa.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] pythonPackages.piexif: init -> 1.0.10
Date: Wed, 25 Jan 2017 21:58:13 +0000
Message-ID: <22147.patch.e85f608f1af0@nixpkgs.nixlore.dev>
In-Reply-To: <22147@nixpkgs.nixlore.dev>
References: <22147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22147/commits/e85f608f1af028fc65cb1f41b6dc5eabb3c257de
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 21d70c57656c..9dbf0719005d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15373,6 +15373,25 @@ in {
     };
   };
 
+  piexif = self.buildPythonPackage rec {
+    pname = "piexif";
+    version = "1.0.10";
+    name = "${pname}-${version}";
+
+    doCheck = false;
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/p/${pname}/${name}.zip";
+      sha256 = "1j20kl3655k4qx0ydc38fmr242qjvwpk5dyfm2f1chgjg26y23s6";
+    };
+
+    meta = {
+      description = "Simplify exif manipulations with python";
+      homepage = "https://github.com/hMatoba/Piexif";
+      license = licenses.mit;
+    };
+  };
+
   pint = buildPythonPackage rec {
     name = "pint-${version}";
     version = "0.7.2";
