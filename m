From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] komodo-python3-dbgp: init at 11.1.1
Date: Sat, 21 Sep 2019 08:01:57 +0000
Message-ID: <69198.patch.806c8d26e9c0@nixpkgs.nixlore.dev>
In-Reply-To: <69198@nixpkgs.nixlore.dev>
References: <69198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69198/commits/806c8d26e9c06e75536221b42bd639db2ec18692
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/komodo-python3-dbgp/default.nix     | 23 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/tools/komodo-python3-dbgp/default.nix

diff --git a/pkgs/development/tools/komodo-python3-dbgp/default.nix b/pkgs/development/tools/komodo-python3-dbgp/default.nix
new file mode 100644
index 000000000000..1244f7764dce
--- /dev/null
+++ b/pkgs/development/tools/komodo-python3-dbgp/default.nix
@@ -0,0 +1,23 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  python3Packages
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "komodo-python3-dbgp";
+  version = "11.1.1";
+
+  src = python3Packages.fetchPypi {
+    inherit pname version;
+    sha256 = "11ndpihpass7bpq5v61klvkhvnydqkr8mpdl24bkw2h6k46dzlci";
+  };
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/agroszer/komodo-python3-dbgp";
+    description = "ActiveState Komodo's PyDBGp server";
+    # https://github.com/agroszer/komodo-python3-dbgp/blob/master/LICENSE.txt#L27
+    license = licenses.mit;
+    maintainers = with maintainers; [ doronbehar ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9addf12a7e7a..b1081330d549 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17730,6 +17730,8 @@ in
 
   das_watchdog = callPackage ../tools/system/das_watchdog { };
 
+  komodo-python3-dbgp = callPackage ../development/tools/komodo-python3-dbgp {};
+
   dbvisualizer = callPackage ../applications/misc/dbvisualizer {};
 
   dd-agent = callPackage ../tools/networking/dd-agent/5.nix { };
