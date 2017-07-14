From: "wisut hantanong" <wizzup@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/23] python.pkgs.acme move to separate expression
Date: Fri, 14 Jul 2017 10:28:13 +0000
Message-ID: <27379.patch.704658373d5d@nixpkgs.nixlore.dev>
In-Reply-To: <27379@nixpkgs.nixlore.dev>
References: <27379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27379/commits/704658373d5d1d9074023b07d253173127816d58
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/acme/default.nix           | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 14 +------------
 2 files changed, 22 insertions(+), 13 deletions(-)
 create mode 100644 pkgs/development/python-modules/acme/default.nix

diff --git a/pkgs/development/python-modules/acme/default.nix b/pkgs/development/python-modules/acme/default.nix
new file mode 100644
index 000000000000..6a5602238cac
--- /dev/null
+++ b/pkgs/development/python-modules/acme/default.nix
@@ -0,0 +1,21 @@
+{
+stdenv, lib, buildPythonPackage, fetchPypi,
+certbot, nose, cryptography, pyasn1, pyopenssl, pyRFC3339, pytz,
+requests, six, werkzeug, mock, ndg-httpsclient
+}:
+
+buildPythonPackage rec {
+  inherit (certbot) src version;
+
+  pname = "acme";
+  name = "${pname}-${version}";
+
+  propagatedBuildInputs = [
+    cryptography pyasn1 pyopenssl pyRFC3339 pytz requests six werkzeug mock
+    ndg-httpsclient
+  ];
+
+  buildInputs = [ nose ];
+
+  postUnpack = "sourceRoot=\${sourceRoot}/acme";
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 20129606562e..d5c7e09a9a84 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -268,19 +268,7 @@ in {
 
   vega = callPackage ../development/python-modules/vega { };
 
-  acme = buildPythonPackage rec {
-    inherit (pkgs.certbot) src version;
-
-    name = "acme-${version}";
-
-    propagatedBuildInputs = with self; [
-      cryptography pyasn1 pyopenssl pyRFC3339 pytz requests six werkzeug mock
-      ndg-httpsclient
-    ];
-
-    buildInputs = with self; [ nose ];
-    postUnpack = "sourceRoot=\${sourceRoot}/acme";
-  };
+  acme = callPackage ../development/python-modules/acme { };
 
   acme-tiny = buildPythonPackage rec {
     name = "acme-tiny-${version}";
