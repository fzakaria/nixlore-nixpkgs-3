From: "Daniel Vianna" <dmlvianna@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] infix: init at 1.2
Date: Wed, 12 Jun 2019 02:20:15 +0000
Message-ID: <63010.patch.db8029726242@nixpkgs.nixlore.dev>
In-Reply-To: <63010@nixpkgs.nixlore.dev>
References: <63010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63010/commits/db80297262428c4bbad82234a5b1815ee015f61d
X-GitHub-Login: pasunboneleve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/infix/default.nix          | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/infix/default.nix

diff --git a/pkgs/development/python-modules/infix/default.nix b/pkgs/development/python-modules/infix/default.nix
new file mode 100644
index 000000000000..3e7307e32518
--- /dev/null
+++ b/pkgs/development/python-modules/infix/default.nix
@@ -0,0 +1,24 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+}:
+
+buildPythonPackage rec {
+  pname = "infix";
+  version = "1.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "a1bfdcf875bc072f41e426d0673f2e3017750743bb90cc725fffb292eb09648c";
+  };
+
+  doCheck = true;
+
+  meta = with lib; {
+    homepage = "https://github.com/borntyping/python-infix";
+    description = "A decorator that allows functions to be used as infix functions";
+    license = licenses.mit;
+    maintainers = with maintainers; [ dmvianna ];
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 34d1c05c0803..9834bf44d29e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1624,6 +1624,8 @@ in {
 
   idna = callPackage ../development/python-modules/idna { };
 
+  infix = callPackage ../development/python-modules/infix { };
+
   mahotas = callPackage ../development/python-modules/mahotas { };
 
   MDP = callPackage ../development/python-modules/mdp {};
