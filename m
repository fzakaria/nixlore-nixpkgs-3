From: "Fritz Otlinghaus" <fritz.otlinghaus@stuvus.uni-stuttgart.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.x256: init at 0.0.3
Date: Thu, 13 Dec 2018 15:29:06 +0000
Message-ID: <51946.patch.b05489c34b19@nixpkgs.nixlore.dev>
In-Reply-To: <51946@nixpkgs.nixlore.dev>
References: <51946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51946/commits/b05489c34b1925c4937ece65775f129c9508d005
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/x256/default.nix           | 20 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/python-modules/x256/default.nix

diff --git a/pkgs/development/python-modules/x256/default.nix b/pkgs/development/python-modules/x256/default.nix
new file mode 100644
index 000000000000..7e973530af03
--- /dev/null
+++ b/pkgs/development/python-modules/x256/default.nix
@@ -0,0 +1,20 @@
+{ stdenv, buildPythonPackage, fetchPypi
+ }:
+
+buildPythonPackage rec {
+  pname = "x256";
+  version = "0.0.3";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "00g02b9a6jsl377xb5fmxvkjff3lalw21n430a4zalqyv76dnmgq";
+  };
+
+  meta = with stdenv.lib; {
+    description = "Return the nearest xterm 256 color code for rgb inputs.";
+    homepage = https://github.com/magarcia/python-x256;
+    license = licenses.mit;
+    maintainers = with maintainers; [ scriptkiddi ];
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6b1f1f4b2ef3..b49a3512baa8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17305,6 +17305,8 @@ EOF
 
   simpy = callPackage ../development/python-modules/simpy { };
 
+  x256 = callPackage ../development/python-modules/x256 { };
+
   z3 = (toPythonModule (pkgs.z3.override {
     inherit python;
   })).python;
