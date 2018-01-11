From: "Nadrieril" <nadrieril@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pythonPackages.weboob: move to python-modules
Date: Thu, 11 Jan 2018 22:36:37 +0000
Message-ID: <33757.patch.8443904985e3@nixpkgs.nixlore.dev>
In-Reply-To: <33757@nixpkgs.nixlore.dev>
References: <33757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33757/commits/8443904985e37ea456c26bed12af1075ea8134bb
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/weboob/default.nix         | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 30 +----------------
 2 files changed, 34 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/development/python-modules/weboob/default.nix

diff --git a/pkgs/development/python-modules/weboob/default.nix b/pkgs/development/python-modules/weboob/default.nix
new file mode 100644
index 000000000000..b458a946d8b2
--- /dev/null
+++ b/pkgs/development/python-modules/weboob/default.nix
@@ -0,0 +1,33 @@
+{ buildPythonPackage, fetchurl, stdenv, pythonPackages, isPy27, gnupg, libyaml
+}:
+
+buildPythonPackage rec {
+  name = "weboob-1.3";
+  disabled = ! isPy27;
+
+  src = fetchurl {
+    url = "https://symlink.me/attachments/download/356/weboob-1.3.tar.gz";
+    sha256 = "0m5yh49lplvb57dfilczh65ky35fshp3g7ni31pwfxwqi1f7i4f9";
+  };
+
+  setupPyBuildFlags = ["--qt" "--xdg"];
+
+  buildInputs = with pythonPackages; [ nose ];
+
+  propagatedBuildInputs = with pythonPackages; [ pillow prettytable pyyaml dateutil
+    gdata requests mechanize feedparser lxml gnupg pyqt5 libyaml
+    simplejson cssselect futures pdfminer termcolor google_api_python_client
+    html2text ];
+
+  checkPhase = ''
+    nosetests
+  '';
+
+  meta = {
+    homepage = http://weboob.org;
+    description = "Collection of applications and APIs to interact with websites without requiring the user to open a browser";
+    license = stdenv.lib.licenses.agpl3;
+    maintainers = with stdenv.lib.maintainers; [ ];
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 61c4a4f9bc9f..df5e64e95d7d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20759,35 +20759,7 @@ EOF
     };
   };
 
-  weboob = buildPythonPackage rec {
-    name = "weboob-1.3";
-    disabled = ! isPy27;
-
-    src = pkgs.fetchurl {
-      url = "https://symlink.me/attachments/download/356/weboob-1.3.tar.gz";
-      sha256 = "0m5yh49lplvb57dfilczh65ky35fshp3g7ni31pwfxwqi1f7i4f9";
-    };
-
-    setupPyBuildFlags = ["--qt" "--xdg"];
-
-    buildInputs = with self; [ nose ];
-
-    propagatedBuildInputs = with self; [ pillow prettytable pyyaml dateutil
-      gdata requests mechanize feedparser lxml pkgs.gnupg pyqt5 pkgs.libyaml
-      simplejson cssselect futures pdfminer termcolor google_api_python_client
-      html2text ];
-
-    checkPhase = ''
-      nosetests
-    '';
-
-    meta = {
-      homepage = http://weboob.org;
-      description = "Collection of applications and APIs to interact with websites without requiring the user to open a browser";
-      license = licenses.agpl3;
-      maintainers = with maintainers; [ ];
-    };
-  };
+  weboob = callPackage ../development/python-modules/weboob { };
 
   datadiff = buildPythonPackage rec {
     name = "datadiff-1.1.6";
