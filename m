From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pythonPackages.pyppeteer: init at 0.0.25
Date: Fri, 28 Feb 2020 21:22:42 +0000
Message-ID: <81324.patch.e2bfb070ab06@nixpkgs.nixlore.dev>
In-Reply-To: <81324@nixpkgs.nixlore.dev>
References: <81324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81324/commits/e2bfb070ab06d9eb55b552d124563e5975b1797e
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyppeteer/default.nix      | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyppeteer/default.nix

diff --git a/pkgs/development/python-modules/pyppeteer/default.nix b/pkgs/development/python-modules/pyppeteer/default.nix
new file mode 100644
index 000000000000..fd20710fe22f
--- /dev/null
+++ b/pkgs/development/python-modules/pyppeteer/default.nix
@@ -0,0 +1,28 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, urllib3
+, pyee
+}:
+
+buildPythonPackage rec {
+  pname = "pyppeteer";
+  version = "0.0.25";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "51fe769b722a1718043b74d12c20420f29e0dd9eeea2b66652b7f93a9ad465dd";
+  };
+
+  propagatedBuildInputs = [
+    urllib3
+    pyee
+  ];
+
+  meta = with lib; {
+    description = "Headless chrome/chromium automation library (unofficial port of puppeteer";
+    homepage = https://github.com/miyakogi/pyppeteer;
+    license = licenses.mit;
+    maintainers = [ maintainers.costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 08cd601c596c..78fda3cd9ac9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3112,6 +3112,8 @@ in {
 
   pyphen = callPackage ../development/python-modules/pyphen {};
 
+  pyppeteer = callPackage ../development/python-modules/pyppeteer {};
+
   pypoppler = callPackage ../development/python-modules/pypoppler { };
 
   pypillowfight = callPackage ../development/python-modules/pypillowfight { };
