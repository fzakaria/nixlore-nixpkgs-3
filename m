From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.odo: fix tests
Date: Mon, 07 Oct 2019 23:43:29 +0000
Message-ID: <70684.patch.dae8a8761b4c@nixpkgs.nixlore.dev>
In-Reply-To: <70684@nixpkgs.nixlore.dev>
References: <70684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70684/commits/dae8a8761b4c06a8e5974615a9601169f145f029
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/odo/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/odo/default.nix b/pkgs/development/python-modules/odo/default.nix
index 6e82119faa57..7e5df8d22316 100644
--- a/pkgs/development/python-modules/odo/default.nix
+++ b/pkgs/development/python-modules/odo/default.nix
@@ -24,10 +24,10 @@ buildPythonPackage rec {
 
   checkInputs = [
     pytest
-    dask
   ];
 
   propagatedBuildInputs = [
+    dask
     datashape
     numpy
     pandas
@@ -41,6 +41,14 @@ buildPythonPackage rec {
       --replace "versioneer.get_version()" "'0.5.1'"
   '';
 
+  # inspect.getargspec can't handle type hints,
+  # this should be upstreamed, but the blaze community
+  # is depressingly inactive.
+  postPatch = ''
+    substituteInPlace odo/utils.py \
+      --replace "getargspec" "getfullargspec"
+  '';
+
   # disable 6/315 tests
   checkPhase = ''
     pytest odo -k "not test_insert_to_ooc \
