From: "Patrick Winter" <patrick.winter@adfinis-sygroup.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] django-rq: init at 2.3.2
Date: Tue, 26 May 2020 18:49:56 +0000
Message-ID: <88962.patch.0fd0c96ba9a7@nixpkgs.nixlore.dev>
In-Reply-To: <88962@nixpkgs.nixlore.dev>
References: <88962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88962/commits/0fd0c96ba9a77a8bd63229180ab6a541639e40d9
X-GitHub-Login: winpat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-rq/default.nix      | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-rq/default.nix

diff --git a/pkgs/development/python-modules/django-rq/default.nix b/pkgs/development/python-modules/django-rq/default.nix
new file mode 100644
index 000000000000..93cc619e7cb1
--- /dev/null
+++ b/pkgs/development/python-modules/django-rq/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchPypi, buildPythonPackage, redis, rq, django }:
+
+buildPythonPackage rec {
+  pname = "django-rq";
+  version = "2.3.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0lksnjn3q3f7y72bj2yr8870w28a5b6x0vjnd9nhpq2ah6xfz6pf";
+  };
+
+  # test require a running redis rerver, which is something we can't do yet
+  doCheck = false;
+
+  propagatedBuildInputs = [ rq django redis ];
+
+  meta = with stdenv.lib; {
+    description = "A simple app that provides django integration for RQ (Redis Queue)";
+    homepage = "https://github.com/rq/django-rq";
+    maintainers = with maintainers; [ winpat ];
+    license = licenses.mit;
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9a67079b0834..63c482294b8f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1455,6 +1455,8 @@ in {
 
   rq = callPackage ../development/python-modules/rq { };
 
+  django-rq = callPackage ../development/python-modules/django-rq { };
+
   rx = callPackage ../development/python-modules/rx { };
 
   sabyenc = callPackage ../development/python-modules/sabyenc { };
