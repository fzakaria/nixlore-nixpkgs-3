From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python.pkgs.wavio: init at 0.0.4
Date: Mon, 11 May 2020 20:19:43 +0000
Message-ID: <87621.patch.dd0b170327b8@nixpkgs.nixlore.dev>
In-Reply-To: <87621@nixpkgs.nixlore.dev>
References: <87621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87621/commits/dd0b170327b8e5e425ffa94451f94dbe402ff6a9
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/wavio/default.nix          | 26 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/python-modules/wavio/default.nix

diff --git a/pkgs/development/python-modules/wavio/default.nix b/pkgs/development/python-modules/wavio/default.nix
new file mode 100644
index 000000000000..c3f3cd834511
--- /dev/null
+++ b/pkgs/development/python-modules/wavio/default.nix
@@ -0,0 +1,26 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, numpy
+}:
+
+buildPythonPackage rec {
+  pname = "wavio";
+  version = "0.0.4";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1j2zfzlh1q3kpqpywh74fn24vgzzz6mjaz2k9lv73hz2c1gg1n36";
+  };
+
+  propagatedBuildInputs = [
+    numpy
+  ];
+
+  meta = with lib; {
+    description = "A Python module for reading and writing WAV files using numpy arrays";
+    homepage = "https://github.com/WarrenWeckesser/wavio";
+    maintainers = with maintainers; [ timokau ];
+    license = licenses.bsd2;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 83bd51caa103..e5f357e03f01 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6409,6 +6409,8 @@ in {
 
   waitress-django = callPackage ../development/python-modules/waitress-django { };
 
+  wavio = callPackage ../development/python-modules/wavio { };
+
   web = callPackage ../development/python-modules/web { };
 
   webob = callPackage ../development/python-modules/webob { };
