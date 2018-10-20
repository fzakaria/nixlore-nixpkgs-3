From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] python3.pkgs.celery-batches: init at 0.2
Date: Sat, 20 Oct 2018 00:10:48 +0000
Message-ID: <48726.patch.f089815beab9@nixpkgs.nixlore.dev>
In-Reply-To: <48726@nixpkgs.nixlore.dev>
References: <48726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48726/commits/f089815beab943dac0d116709ee261c64260cfaa
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/celery-batches/default.nix | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/celery-batches/default.nix

diff --git a/pkgs/development/python-modules/celery-batches/default.nix b/pkgs/development/python-modules/celery-batches/default.nix
new file mode 100644
index 000000000000..ee0d9f9b5471
--- /dev/null
+++ b/pkgs/development/python-modules/celery-batches/default.nix
@@ -0,0 +1,30 @@
+{ stdenv
+, buildPythonPackage
+, fetchFromGitHub
+, pytest
+, celery
+}:
+
+buildPythonPackage rec {
+  pname = "celery-batches";
+  version = "0.2";
+
+  src = fetchFromGitHub {
+    owner = "percipient";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "13j4m9k4hf23118yv86999kq80i0pkz6bar4g1gp8yr6nqgy3dhi";
+  };
+
+  checkInputs = [ pytest ];
+  propagatedBuildInputs = [ celery ];
+
+  checkPhase = "py.test";
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/percipient/celery-batches;
+    description = "Celery Batches allows processing of multiple Celery task requests together";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ jtojnar ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bdb5607fe181..352c6f46d9ea 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1253,6 +1253,8 @@ in {
 
   celery = callPackage ../development/python-modules/celery { };
 
+  celery-batches = callPackage ../development/python-modules/celery-batches { };
+
   cerberus = callPackage ../development/python-modules/cerberus { };
 
   certifi = callPackage ../development/python-modules/certifi { };
