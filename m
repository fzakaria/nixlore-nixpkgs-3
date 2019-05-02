From: "Massimo Redaelli" <massimo@typish.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] pythonPackages.scrapinghub: init at 2.1.1
Date: Thu, 02 May 2019 16:23:51 +0000
Message-ID: <60775.patch.0605ba1acbf7@nixpkgs.nixlore.dev>
In-Reply-To: <60775@nixpkgs.nixlore.dev>
References: <60775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60775/commits/0605ba1acbf7d14f7c4573042c056dcb31002958
X-GitHub-Login: mredaelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/scrapinghub/default.nix    | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/scrapinghub/default.nix

diff --git a/pkgs/development/python-modules/scrapinghub/default.nix b/pkgs/development/python-modules/scrapinghub/default.nix
new file mode 100644
index 000000000000..5961c6e72119
--- /dev/null
+++ b/pkgs/development/python-modules/scrapinghub/default.nix
@@ -0,0 +1,30 @@
+{ buildPythonPackage, fetchFromGitHub, lib
+, requests, retrying, six
+, pytest, mock, vcrpy, responses, pytest-catchlog
+}:
+
+buildPythonPackage rec {
+  pname = "scrapinghub";
+  version = "2.1.1";
+
+  # No tests in PyPi
+  src = fetchFromGitHub {
+    repo = "python-scrapinghub";
+    owner = "scrapinghub";
+    rev = version;
+    sha256 = "0w5bg6326vya7b3nh8cfhp1v26n415r8k81qm57m9a1n936k327y";
+  };
+
+  propagatedBuildInputs = [ requests retrying six ];
+
+  checkInputs = [ pytest mock vcrpy responses pytest-catchlog ];
+  # Some tests seem to hit the network
+  checkPhase = "py.test -k 'not items and not job and not logs and not samples and not spiders and not project and not retry and not requests'";
+
+  meta = with lib; {
+    description = "The scrapinghub is a Python library for communicating with the Scrapinghub API";
+    license = licenses.bsd3;
+    homepage = https://github.com/scrapinghub/python-scrapinghub;
+    maintainers = with maintainers; [ mredaelli ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2f83b517b01a..54437f58a5b0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4520,6 +4520,8 @@ in {
 
   xattr = callPackage ../development/python-modules/xattr { };
 
+  scrapinghub = callPackage ../development/python-modules/scrapinghub { };
+
   scripttest = callPackage ../development/python-modules/scripttest { };
 
   setuptoolsDarcs = callPackage ../development/python-modules/setuptoolsdarcs { };
