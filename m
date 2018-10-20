From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] python3.pkgs.siphashc: init at 1.2
Date: Sat, 20 Oct 2018 00:10:50 +0000
Message-ID: <48726.patch.ca9fc7cb541a@nixpkgs.nixlore.dev>
In-Reply-To: <48726@nixpkgs.nixlore.dev>
References: <48726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48726/commits/ca9fc7cb541ae3347e25c47c2e041cbbf2655ab9
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/siphashc/default.nix       | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/siphashc/default.nix

diff --git a/pkgs/development/python-modules/siphashc/default.nix b/pkgs/development/python-modules/siphashc/default.nix
new file mode 100644
index 000000000000..66de1e69ef10
--- /dev/null
+++ b/pkgs/development/python-modules/siphashc/default.nix
@@ -0,0 +1,21 @@
+{ stdenv
+, fetchPypi
+, buildPythonPackage
+}:
+
+buildPythonPackage rec {
+  pname = "siphashc";
+  version = "1.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1gq9rb0fy2hiw5bpxzh4i2ha640m9hr8hf941v2mg9aslp0v23xq";
+  };
+
+  meta = with stdenv.lib; {
+    description = "Python c-module for siphash";
+    homepage = https://github.com/WeblateOrg/siphashc;
+    license = licenses.mit;
+    maintainers = with maintainers; [ jtojnar ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 14c09806db2a..b58fa7d2eb2d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -756,6 +756,8 @@ in {
 
   sip = callPackage ../development/python-modules/sip { };
 
+  siphashc = callPackage ../development/python-modules/siphashc { };
+
   sortedcontainers = callPackage ../development/python-modules/sortedcontainers { };
 
   sklearn-deap = callPackage ../development/python-modules/sklearn-deap { };
