From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3-openid: init at 3.1.0
Date: Wed, 29 Mar 2017 23:00:26 +0000
Message-ID: <24458.patch.5cfa4b8f32db@nixpkgs.nixlore.dev>
In-Reply-To: <24458@nixpkgs.nixlore.dev>
References: <24458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24458/commits/5cfa4b8f32dbb4cfedac49f947b46acc02e305e4
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python3-openid/default.nix | 26 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/python-modules/python3-openid/default.nix

diff --git a/pkgs/development/python-modules/python3-openid/default.nix b/pkgs/development/python-modules/python3-openid/default.nix
new file mode 100644
index 000000000000..ed9cd2680318
--- /dev/null
+++ b/pkgs/development/python-modules/python3-openid/default.nix
@@ -0,0 +1,26 @@
+{ lib, fetchPypi, buildPythonPackage, defusedxml, isPy3k }:
+
+buildPythonPackage rec {
+  pname = "python3-openid";
+  version = "3.1.0";
+  name  = "${pname}-${version}";
+
+  # use python-openid instead
+  disabled = !isPy3k;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "00l5hrjh19740w00b3fnsqldnla41wbr2rics09dl4kyd1fkd3b2";
+  };
+
+  propagatedBuildInputs = [ defusedxml ];
+
+  # requires not-yet-packaged dependencies
+  doCheck = false;
+
+  meta = {
+    description = "OpenID support for modern servers and consumers";
+    homepage = "https://github.com/necaris/python3-openid";
+    license = lib.licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f3426a6c95f5..03a7a0c82af7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8558,6 +8558,8 @@ in {
 
   python-openid = callPackage ../development/python-modules/python-openid { };
 
+  python3-openid = callPackage ../development/python-modules/python3-openid { };
+
   pamela = buildPythonPackage rec {
     name = "pamela-${version}";
     version = "0.3.0";
