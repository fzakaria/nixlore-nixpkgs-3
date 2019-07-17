From: "Wael M. Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] pythonPackages.geographiclib: init at 1.49
Date: Wed, 17 Jul 2019 01:39:31 +0000
Message-ID: <64962.patch.7529e224a6d6@nixpkgs.nixlore.dev>
In-Reply-To: <64962@nixpkgs.nixlore.dev>
References: <64962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64962/commits/7529e224a6d6bad3bb2b2e279e8391218687ad90
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/geographiclib/default.nix  | 20 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/python-modules/geographiclib/default.nix

diff --git a/pkgs/development/python-modules/geographiclib/default.nix b/pkgs/development/python-modules/geographiclib/default.nix
new file mode 100644
index 000000000000..e6cc0ad5bf0d
--- /dev/null
+++ b/pkgs/development/python-modules/geographiclib/default.nix
@@ -0,0 +1,20 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+}:
+
+buildPythonPackage rec {
+  pname = "geographiclib";
+  version = "1.49";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0cv514gcafbxpa3p6prz5aqxxxxc7l85v1r83fw5f2p8zi4acpb3";
+  };
+
+  meta = {
+    description = "The geodesic routines from GeographicLib";
+    homepage = "https://geographiclib.sourceforge.io/1.49/python";
+    license = with lib.licenses; [ mit ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 810a55706142..a3c602ea1532 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -589,6 +589,8 @@ in {
 
   genanki = callPackage ../development/python-modules/genanki { };
 
+  geographiclib = callPackage ../development/python-modules/geographiclib { };
+
   geoip2 = callPackage ../development/python-modules/geoip2 { };
 
   gidgethub = callPackage ../development/python-modules/gidgethub { };
