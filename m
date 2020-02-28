From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pythonPackages.requests-html: init at 0.10.0
Date: Fri, 28 Feb 2020 21:22:39 +0000
Message-ID: <81324.patch.e1203ca6d567@nixpkgs.nixlore.dev>
In-Reply-To: <81324@nixpkgs.nixlore.dev>
References: <81324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81324/commits/e1203ca6d567c50f7a4e59fdd0d145358547920a
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/requests-html/default.nix  | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/requests-html/default.nix

diff --git a/pkgs/development/python-modules/requests-html/default.nix b/pkgs/development/python-modules/requests-html/default.nix
new file mode 100644
index 000000000000..865db49d89da
--- /dev/null
+++ b/pkgs/development/python-modules/requests-html/default.nix
@@ -0,0 +1,40 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, requests
+, pyquery
+, fake-useragent
+, parse
+, beautifulsoup4
+, w3lib
+, pyppeteer
+, isPy27
+}:
+
+buildPythonPackage rec {
+  pname = "requests-html";
+  version = "0.10.0";
+  disabled = isPy27;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "7e929ecfed95fb1d0994bb368295d6d7c4d06b03fcb900c33d7d0b17e6003947";
+  };
+
+  propagatedBuildInputs = [
+    requests
+    pyquery
+    fake-useragent
+    parse
+    beautifulsoup4
+    w3lib
+    pyppeteer
+  ];
+
+  meta = with lib; {
+    description = "HTML Parsing for Humans";
+    homepage = https://github.com/kennethreitz/requests-html;
+    license = licenses.mit;
+    maintainers = [ maintainers.costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 677973d1a618..abc38d4aba48 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2488,6 +2488,8 @@ in {
 
   requests-file = callPackage ../development/python-modules/requests-file { };
 
+  requests-html = callPackage ../development/python-modules/requests-html { };
+
   requests-kerberos = callPackage ../development/python-modules/requests-kerberos { };
 
   requests-unixsocket = callPackage ../development/python-modules/requests-unixsocket {};
