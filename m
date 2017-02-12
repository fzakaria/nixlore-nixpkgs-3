From: "Richard Larocque" <richard.larocque@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] garmin-uploader: init at version 1.0.1
Date: Sun, 12 Feb 2017 19:58:26 +0000
Message-ID: <22712.patch.efc79ef7ee7b@nixpkgs.nixlore.dev>
In-Reply-To: <22712@nixpkgs.nixlore.dev>
References: <22712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22712/commits/efc79ef7ee7bdba75610bf2cec0e64eae3785303
X-GitHub-Login: richardlarocque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 40201bc6047d..82e3b0bd92e0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7155,6 +7155,26 @@ in {
     };
   };
 
+  garmin-uploader = buildPythonApplication rec {
+    name = "garmin-uploader-${version}";
+    version = "1.0.1";
+
+    meta = {
+      homepage = "https://github.com/La0/garmin-uploader";
+      description = "A tool to upload FIT, GPX, and TCX files to the Garmin Connect web site";
+      license = licenses.gpl2;
+    };
+
+    src = pkgs.fetchurl {
+      url = "https://github.com/La0/garmin-uploader/archive/${version}.tar.gz";
+      sha256 = "1x8vqlx01m86kcj1lvr2g93qyrrgmj7227fwd8xm2d4bphrwxal6";
+    };
+
+    buildInputs = [ self.pytestrunner ];
+    propagatedBuildInputs = with self; [ requests2 six ];
+  };
+
+
   gateone = buildPythonPackage rec {
     name = "gateone-1.2-0d57c3";
     disabled = ! isPy27;
