From: "Andreas Brenk" <mail@andreasbrenk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.timew-report: init at 1.0.2
Date: Wed, 03 Jul 2019 09:54:42 +0000
Message-ID: <64240.patch.e93cd4ee152e@nixpkgs.nixlore.dev>
In-Reply-To: <64240@nixpkgs.nixlore.dev>
References: <64240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64240/commits/e93cd4ee152e4ae25c750df68302c2ae57b86696
X-GitHub-Login: abrenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/timew-report/default.nix   | 19 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/development/python-modules/timew-report/default.nix

diff --git a/pkgs/development/python-modules/timew-report/default.nix b/pkgs/development/python-modules/timew-report/default.nix
new file mode 100644
index 000000000000..30e8f53fe843
--- /dev/null
+++ b/pkgs/development/python-modules/timew-report/default.nix
@@ -0,0 +1,19 @@
+{ lib, buildPythonPackage, fetchPypi, dateutil }:
+
+buildPythonPackage rec {
+  pname = "timew-report";
+  version = "1.0.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1z94wsq6xnrff2wlywp95p1gpjicply1mxjr8xyjr1n7vkw0fgfc";
+  };
+
+  propagatedBuildInputs = [ dateutil ];
+
+  meta = {
+    description = "An interface for TimeWarrior report data";
+    homepage = https://github.com/lauft/timew-report;
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 65cc544a37f9..142195bd6e43 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4789,6 +4789,8 @@ in {
 
   timeout-decorator = callPackage ../development/python-modules/timeout-decorator { };
 
+  timew-report = callPackage ../development/python-modules/timew-report { };
+
   pid = callPackage ../development/python-modules/pid { };
 
   pip2nix = callPackage ../development/python-modules/pip2nix { };
