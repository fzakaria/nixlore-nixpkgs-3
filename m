From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.chart-studio: init at 1.0.0
Date: Fri, 13 Sep 2019 16:09:53 +0000
Message-ID: <68679.patch.36d830258436@nixpkgs.nixlore.dev>
In-Reply-To: <68679@nixpkgs.nixlore.dev>
References: <68679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68679/commits/36d83025843660516076bcf48a233eead860f366
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/chart-studio/default.nix   | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/chart-studio/default.nix

diff --git a/pkgs/development/python-modules/chart-studio/default.nix b/pkgs/development/python-modules/chart-studio/default.nix
new file mode 100644
index 000000000000..2ee3172d2d36
--- /dev/null
+++ b/pkgs/development/python-modules/chart-studio/default.nix
@@ -0,0 +1,25 @@
+{ lib, buildPythonPackage, fetchPypi
+, plotly
+}:
+
+buildPythonPackage rec {
+  version = "1.0.0";
+  pname = "chart-studio";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1qv5xsa1rplbmn5c02nbp01l2ydhydq3vhqqz4zvnlm5adjpg4qj";
+  };
+
+  propagatedBuildInputs = [ plotly ];
+
+  # Packaged from the plotly repo, no good way to retrieve only chart-studio tests
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Utilities for interfacing with plotly's Chart Studio";
+    homepage = https://plot.ly/python/;
+    license = licenses.mit;
+    maintainers = with maintainers; [ jonringer ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 96885a83ebb4..41872443e060 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1784,6 +1784,8 @@ in {
 
   characteristic = callPackage ../development/python-modules/characteristic { };
 
+  chart-studio = callPackage ../development/python-modules/chart-studio { };
+
   cheetah = callPackage ../development/python-modules/cheetah { };
 
   cherrypy = if isPy3k then
