From: "Pamplemousse" <xav.maso@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.ana: init at 0.06
Date: Tue, 10 Sep 2019 15:47:54 +0000
Message-ID: <68426.patch.109aa69b3403@nixpkgs.nixlore.dev>
In-Reply-To: <68426@nixpkgs.nixlore.dev>
References: <68426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68426/commits/109aa69b340347271132036734c9c935a65440b3
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ana/default.nix            | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/ana/default.nix

diff --git a/pkgs/development/python-modules/ana/default.nix b/pkgs/development/python-modules/ana/default.nix
new file mode 100644
index 000000000000..0eb2aa924ca4
--- /dev/null
+++ b/pkgs/development/python-modules/ana/default.nix
@@ -0,0 +1,24 @@
+{ buildPythonPackage
+, fetchPypi
+, future
+, pkgs
+}:
+
+buildPythonPackage rec {
+  pname = "ana";
+  version = "0.06";
+
+  propagatedBuildInputs = [ future ];
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "5fa16e511773a0efc6ac9294f93eee583612ffb580859737eed07e703947d6f8";
+  };
+
+  meta = with pkgs.lib; {
+    description = "Easy distributed data storage for stuff";
+    homepage = "https://github.com/zardus/ana";
+    license = licenses.bsd2;
+    maintainers = [ maintainers.pamplemousse ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0e71d1de3ec8..36adccdd8f8d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -163,6 +163,8 @@ in {
 
   aioamqp = callPackage ../development/python-modules/aioamqp { };
 
+  ana = callPackage ../development/python-modules/ana { };
+
   ansicolor = callPackage ../development/python-modules/ansicolor { };
 
   anytree = callPackage ../development/python-modules/anytree {
