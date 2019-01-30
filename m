From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.just-start: init at 2019-03-30
Date: Wed, 30 Jan 2019 00:12:14 +0000
Message-ID: <54907.patch.0a3adf79329c@nixpkgs.nixlore.dev>
In-Reply-To: <54907@nixpkgs.nixlore.dev>
References: <54907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54907/commits/0a3adf79329c37d16ea4cd7d82ad6da20b3dc3c7
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* updated for review feedback, thanks!
* update to latest, since been while since submitted :)
* now using poetry/pyproject (TIL about those)
---
 pkgs/applications/misc/just-start/default.nix | 44 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/applications/misc/just-start/default.nix

diff --git a/pkgs/applications/misc/just-start/default.nix b/pkgs/applications/misc/just-start/default.nix
new file mode 100644
index 000000000000..426ce49fec2f
--- /dev/null
+++ b/pkgs/applications/misc/just-start/default.nix
@@ -0,0 +1,44 @@
+{ stdenv, lib, buildPythonApplication, fetchFromGitHub, isPy3k, pexpect, urwid, toml, pydantic, poetry
+, pytest, pytest-mock, coverage
+ }:
+
+buildPythonApplication rec {
+  pname = "just-start";
+  version = "2019-03-30";
+
+  src = fetchFromGitHub {
+    owner = "AliGhahraei";
+    repo = pname;
+    rev = "3c4a6102f304d1e58b8f0e116b607a1355c6544a";
+    sha256 = "0wg0nc7xglj1dw6c95nw08hvnxgqzdr4rc8cgv94yyx3ibfnscz6";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace 'pydantic = "^0.21.0"' \
+                'pydantic = ">=0.21.0"'
+  '';
+
+  format = "pyproject";
+
+  buildInputs = [ poetry ];
+  propagatedBuildInputs = [ pexpect urwid toml pydantic ];
+
+  LC_ALL = "C.UTF-8";
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  checkInputs = [ pytest pytest-mock coverage ];
+  doCheck = false; # check phase?
+
+  disabled = !isPy3k;
+
+  meta = with lib; {
+    description = "An app to defeat procrastination (terminal pomodoro w/taskwarrior)";
+    license = licenses.gpl3;
+    homepage = https://github.com/AliGhahraei/just-start;
+    maintainers = with maintainers; [ dtzWill ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5d86322a3508..ddf700200e1c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3737,6 +3737,8 @@ in
   jupyter = callPackage ../applications/editors/jupyter { };
 
   jupyter-kernel = callPackage ../applications/editors/jupyter/kernel.nix { };
+  
+  just-start = python3Packages.callPackage ../applications/misc/just-start { };
 
   jwhois = callPackage ../tools/networking/jwhois { };
 
