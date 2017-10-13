From: =?utf-8?q?Robert_Sch=C3=BCtz?= <robert.schuetz@stud.uni-heidelberg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stapler: init at 2016-04-24
Date: Fri, 13 Oct 2017 11:59:42 +0000
Message-ID: <30386.patch.823beea7dc2b@nixpkgs.nixlore.dev>
In-Reply-To: <30386@nixpkgs.nixlore.dev>
References: <30386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30386/commits/823beea7dc2b48af8b41e2b7b453911db55df5d3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/stapler/default.nix | 27 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  4 ++++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/tools/typesetting/stapler/default.nix

diff --git a/pkgs/tools/typesetting/stapler/default.nix b/pkgs/tools/typesetting/stapler/default.nix
new file mode 100644
index 000000000000..bf9173e54d28
--- /dev/null
+++ b/pkgs/tools/typesetting/stapler/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, buildPythonApplication, fetchFromGitHub, pypdf2, more-itertools }:
+
+buildPythonApplication rec {
+  pname = "stapler";
+  version = "2016-04-24";
+  name = "${pname}-${version}";
+
+  src = fetchFromGitHub {
+    owner = "hellerbarde";
+    repo = pname;
+    rev = "7c153e6a8f52573ff886ebf0786b64e17699443a";
+    sha256 = "1wyrsfp2zrc23k853if4lp2lp0rzscsg1g4wijks0gha1zap94wy";
+  };
+
+  propagatedBuildInputs = [ pypdf2 more-itertools ];
+
+  checkPhase = ''
+    staplelib/tests.py
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/hellerbarde/stapler;
+    description = "Manipulate PDF documents from the command line";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8582966e81dc..34bca40ebcad 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4434,6 +4434,10 @@ with pkgs;
 
   sqliteman = callPackage ../applications/misc/sqliteman { };
 
+  stapler = callPackage ../tools/typesetting/stapler {
+    inherit (python2Packages) buildPythonApplication pypdf2 more-itertools;
+  };
+
   stdman = callPackage ../data/documentation/stdman { };
 
   storebrowse = callPackage ../tools/system/storebrowse { };
