From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] komodo-python-dbgp: init at 11.0
Date: Fri, 20 Sep 2019 11:45:28 +0000
Message-ID: <69148.patch.5e8795ecd21c@nixpkgs.nixlore.dev>
In-Reply-To: <69148@nixpkgs.nixlore.dev>
References: <69148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69148/commits/5e8795ecd21c6c94019f9a4301a81d41969d0012
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/komodo-python-dbgp/default.nix      | 23 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/tools/komodo-python-dbgp/default.nix

diff --git a/pkgs/development/tools/komodo-python-dbgp/default.nix b/pkgs/development/tools/komodo-python-dbgp/default.nix
new file mode 100644
index 000000000000..0eb47ed571c0
--- /dev/null
+++ b/pkgs/development/tools/komodo-python-dbgp/default.nix
@@ -0,0 +1,23 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  pythonPackages
+}:
+
+pythonPackages.buildPythonApplication rec {
+  pname = "komodo-python-dbgp";
+  version = "11.0";
+
+  src = pythonPackages.fetchPypi {
+    inherit pname version;
+    sha256 = "1r0b9kp66jm00y8paf0bnck3vf6wl5w0h8q4b8r8kj2cy94f7wg2";
+  };
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/agroszer/komodo-python-dbgp";
+    description = "ActiveState Komodo's PyDBGp server";
+    # https://github.com/agroszer/komodo-python-dbgp/blob/master/LICENSE.txt#L27
+    license = licenses.mit;
+    maintainers = with maintainers; [ doronbehar ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 71e114686aac..92a70199f7cd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18301,6 +18301,8 @@ in
 
   das_watchdog = callPackage ../tools/system/das_watchdog { };
 
+  komodo-python-dbgp = callPackage ../development/tools/komodo-python-dbgp {};
+
   dbvisualizer = callPackage ../applications/misc/dbvisualizer {};
 
   dd-agent = callPackage ../tools/networking/dd-agent/5.nix { };
