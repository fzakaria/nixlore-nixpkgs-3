From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/39] tenacity: init at 4.7.1
Date: Tue, 12 Dec 2017 15:18:12 +0000
Message-ID: <32602.patch.211116112cde@nixpkgs.nixlore.dev>
In-Reply-To: <32602@nixpkgs.nixlore.dev>
References: <32602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32602/commits/211116112cdec8f7079d69d9a310e8faffeb7871
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tenacity/default.nix       | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/tenacity/default.nix

diff --git a/pkgs/development/python-modules/tenacity/default.nix b/pkgs/development/python-modules/tenacity/default.nix
new file mode 100644
index 000000000000..cea5b121550c
--- /dev/null
+++ b/pkgs/development/python-modules/tenacity/default.nix
@@ -0,0 +1,41 @@
+{ lib, fetchPypi, buildPythonPackage, isPy3k
+# buildInputs
+, pbr
+, futures
+, six
+, monotonic
+# checkInputs
+, tornado
+}:
+
+# tenacity = callPackage ../development/python-modules/tenacity {};
+buildPythonPackage rec {
+  pname = "tenacity";
+  version = "4.7.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1nslcna0vy75mk5rc1s9kjzvwys5zk79fq4lmk23vn5g4r7gdqk7";
+  };
+
+  propagatedBuildInputs = [
+    pbr
+    futures
+    six
+    monotonic
+  ];
+
+  checkInputs = [
+    tornado
+  ];
+
+  # async is unsupported by py2
+  preCheck = lib.optionalString (!isPy3k) "rm  tenacity/tests/test_async.py";
+
+  meta = with lib; {
+    description = "Retry code until it succeeeds";
+    homepage = "https://github.com/jd/tenacity";
+    license = licenses.asl20;
+    maintainers = with maintainers; [  ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index da0b751a8a20..81e7801712e9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12892,6 +12892,8 @@ in {
    };
   };
 
+  tenacity = callPackage ../development/python-modules/tenacity {};
+
   oslo-reports = callPackage ../development/python-modules/oslo-reports { };
 
   cinderclient = buildPythonPackage rec {
