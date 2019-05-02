From: "Massimo Redaelli" <massimo@typish.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] pythonPackages.rauth: init at 0.7.2
Date: Thu, 02 May 2019 16:23:56 +0000
Message-ID: <60775.patch.f3566cbe0d5d@nixpkgs.nixlore.dev>
In-Reply-To: <60775@nixpkgs.nixlore.dev>
References: <60775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60775/commits/f3566cbe0d5d0f47ceadd02eaf676a020228b0c3
X-GitHub-Login: mredaelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rauth/default.nix          | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/rauth/default.nix

diff --git a/pkgs/development/python-modules/rauth/default.nix b/pkgs/development/python-modules/rauth/default.nix
new file mode 100644
index 000000000000..45d0795ad386
--- /dev/null
+++ b/pkgs/development/python-modules/rauth/default.nix
@@ -0,0 +1,30 @@
+{ buildPythonPackage, fetchFromGitHub, lib, requests
+, nose, mock, pycrypto
+}:
+
+buildPythonPackage rec {
+  pname = "rauth";
+  version = "0.7.2";
+
+  # No tests in Pypi distribution
+  src = fetchFromGitHub {
+    owner = "litl";
+    repo = "rauth";
+    rev = version;
+    sha256 = "1bhxc2ys89k271fnq9caxw9hnzz37k4z4k5276hzh4a22rprj4n1";
+  };
+
+  propagatedBuildInputs = [ requests ];
+
+  checkInputs = [ nose mock pycrypto ];
+  # work around module 'Crypto.PublicKey.RSA' has no attribute '_RSAobj'
+  checkPhase = "nosetests -e rsasha1";
+
+  meta = with lib; {
+    description = "A Python library for OAuth 1.0/a, 2.0, and Ofly";
+    license = licenses.mit;
+    homepage = https://rauth.readthedocs.io/;
+    maintainers = with maintainers; [ mredaelli ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 392a3906ef84..efad74594941 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4064,6 +4064,8 @@ in {
 
   radicale_infcloud = callPackage ../development/python-modules/radicale_infcloud {};
 
+  rauth = callPackage ../development/python-modules/rauth {};
+
   recaptcha_client = callPackage ../development/python-modules/recaptcha_client { };
 
   rbtools = callPackage ../development/python-modules/rbtools { };
