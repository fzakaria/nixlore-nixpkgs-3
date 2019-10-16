From: "Melanie Sigl" <melanie.sigl@fau.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.nose-show-skipped: init at 0.1
Date: Wed, 16 Oct 2019 21:12:12 +0000
Message-ID: <71263.patch.879c198a5bbf@nixpkgs.nixlore.dev>
In-Reply-To: <71263@nixpkgs.nixlore.dev>
References: <71263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71263/commits/879c198a5bbf00f1bdcbf5389d429ab1b40a17e0
X-GitHub-Login: melsigl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nose-show-skipped/default.nix             | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/nose-show-skipped/default.nix

diff --git a/pkgs/development/python-modules/nose-show-skipped/default.nix b/pkgs/development/python-modules/nose-show-skipped/default.nix
new file mode 100644
index 000000000000..b0ca15b79834
--- /dev/null
+++ b/pkgs/development/python-modules/nose-show-skipped/default.nix
@@ -0,0 +1,24 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, nose
+}:
+
+buildPythonPackage rec {
+  pname = "nose-show-skipped";
+  version = "0.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "a202f9c4b35107e9e1d6d8438eff4a930cb31a7e17517a69b319448f136815ce";
+  };
+
+  propagatedBuildInputs = [ nose ];
+
+  meta = with lib; {
+    description = "A nose plugin to show skipped tests and their messages";
+    homepage = "https://github.com/cpcloud/nose-show-skipped";
+    maintainers = with maintainers; [ melsigl ];
+    license = licenses.bsd3;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fbca9db16bc3..7c41a631b59d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3999,6 +3999,8 @@ in {
 
   nose-randomly = callPackage ../development/python-modules/nose-randomly { };
 
+  nose-show-skipped = callPackage ../development/python-modules/nose-show-skipped { };
+
   nose2 = callPackage ../development/python-modules/nose2 { };
 
   nose-cover3 = callPackage ../development/python-modules/nose-cover3 { };
