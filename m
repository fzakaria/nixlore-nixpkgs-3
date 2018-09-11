From: "Daniel Poelzleithner" <git@poelzi.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] annexremote: init at 1.2.0
Date: Tue, 11 Sep 2018 23:37:12 +0000
Message-ID: <46554.patch.71a5ee385cc6@nixpkgs.nixlore.dev>
In-Reply-To: <46554@nixpkgs.nixlore.dev>
References: <46554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46554/commits/71a5ee385cc6a2b6bc2a21ad9808e18bed122f8e
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/annexremote/default.nix     | 18 ++++++++++++++++++
 pkgs/top-level/python-packages.nix             |  2 ++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/development/python-modules/annexremote/default.nix

diff --git a/pkgs/development/python-modules/annexremote/default.nix b/pkgs/development/python-modules/annexremote/default.nix
new file mode 100644
index 000000000000..5d67e488df1d
--- /dev/null
+++ b/pkgs/development/python-modules/annexremote/default.nix
@@ -0,0 +1,18 @@
+{ stdenv, buildPythonPackage, fetchPypi }:
+
+buildPythonPackage rec {
+  pname = "annexremote";
+  version = "1.2.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "2be77ae9b9edd0d2818ab6dff7070a05aed2fcc1e5065638aa03eba991b67f17";
+  };
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/Lykos153/AnnexRemote;
+    description = "Helper module to easily develop special remotes for git annex";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ poelzi ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bf1cf8fe641b..ed30f3aebc8b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -176,6 +176,8 @@ in {
 
   aioamqp = callPackage ../development/python-modules/aioamqp { };
 
+  annexremote = callPackage ../development/python-modules/annexremote { };
+
   ansicolor = callPackage ../development/python-modules/ansicolor { };
 
   argon2_cffi = callPackage ../development/python-modules/argon2_cffi { };
