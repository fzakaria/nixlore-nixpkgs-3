From: "Massimo Redaelli" <massimo@typish.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] pythonPackages.betterreads: init at 0.4.2
Date: Thu, 02 May 2019 16:23:57 +0000
Message-ID: <60775.patch.3786c8d2bb09@nixpkgs.nixlore.dev>
In-Reply-To: <60775@nixpkgs.nixlore.dev>
References: <60775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60775/commits/3786c8d2bb096616817299d50ea5e5c8774ad82b
X-GitHub-Login: mredaelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/betterreads/default.nix    | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/betterreads/default.nix

diff --git a/pkgs/development/python-modules/betterreads/default.nix b/pkgs/development/python-modules/betterreads/default.nix
new file mode 100644
index 000000000000..11a2ac016c12
--- /dev/null
+++ b/pkgs/development/python-modules/betterreads/default.nix
@@ -0,0 +1,37 @@
+{ buildPythonPackage, fetchFromGitHub, lib
+, backports-datetime-fromisoformat
+, rauth, requests, xmltodict
+, pytest
+}:
+
+buildPythonPackage rec {
+  pname = "betterreads";
+  version = "0.4.2";
+
+  # No tests in Pypi distribution
+  src = fetchFromGitHub {
+    owner = "thejessleigh";
+    repo = "betterreads";
+    rev = version;
+    sha256 = "1z8pzbail4zazw1g07s0lyqp4pa3cma03fl6y7c6734g06fn4b2w";
+  };
+
+  propagatedBuildInputs = [
+    backports-datetime-fromisoformat
+    rauth
+    requests
+    xmltodict
+  ];
+
+  checkInputs = [ pytest ];
+  # Exclude network-based tests
+  checkPhase = "pytest --deselect tests/integration";
+
+  meta = with lib; {
+    description = "A Python interface for the Goodreads API";
+    license = licenses.mit;
+    homepage = https://github.com/thejessleigh/betterreads;
+    maintainers = with maintainers; [ mredaelli ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index efad74594941..7c68d34ec940 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1152,6 +1152,8 @@ in {
 
   betamax-serializers = callPackage ../development/python-modules/betamax-serializers { };
 
+  betterreads = callPackage ../development/python-modules/betterreads { };
+
   bibtexparser = callPackage ../development/python-modules/bibtexparser { };
 
   bidict = callPackage ../development/python-modules/bidict { };
