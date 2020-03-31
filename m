From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.wolframclient: init at 1.1.2
Date: Tue, 31 Mar 2020 19:48:27 +0000
Message-ID: <83892.patch.29cb06995d20@nixpkgs.nixlore.dev>
In-Reply-To: <83892@nixpkgs.nixlore.dev>
References: <83892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83892/commits/29cb06995d20c451e71bc6d429a9569cb493149f
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/wolframclient/default.nix  | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/wolframclient/default.nix

diff --git a/pkgs/development/python-modules/wolframclient/default.nix b/pkgs/development/python-modules/wolframclient/default.nix
new file mode 100644
index 000000000000..5718deea56b3
--- /dev/null
+++ b/pkgs/development/python-modules/wolframclient/default.nix
@@ -0,0 +1,45 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pyzmq
+, numpy
+, pytz
+, requests
+, aiohttp
+, oauthlib
+}:
+
+buildPythonPackage rec {
+  pname = "wolframclient";
+  version = "1.1.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0vhgmr9i6qa98qv8sn7ph35m2gayjyif6d2q0sjbfdgihsh0ly8f";
+  };
+
+  propagatedBuildInputs = [
+    pyzmq
+    numpy
+    pytz
+    requests
+    aiohttp
+    oauthlib
+  ];
+
+  # see https://github.com/WolframResearch/WolframClientForPython/issues/18
+  doCheck = false;
+  pythonImportsCheck = [
+    "wolframclient"
+    "wolframclient.cli"
+    "wolframclient.evaluation"
+    "wolframclient.language"
+  ];
+
+  meta = with lib; {
+    homepage = "https://reference.wolfram.com/language/WolframClientForPython/index.html";
+    description = "Call Wolfram Language functions from Python";
+    license = licenses.mit;
+    maintainers = with maintainers; [ doronbehar ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 08f9904e5483..d5a522b5ba12 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1554,6 +1554,8 @@ in {
 
   wordcloud = callPackage ../development/python-modules/wordcloud { };
 
+  wolframclient = disabledIf (!isPy3k) (callPackage ../development/python-modules/wolframclient { });
+
   wrf-python = callPackage ../development/python-modules/wrf-python { };
 
   pyunbound = callPackage ../tools/networking/unbound/python.nix { };
