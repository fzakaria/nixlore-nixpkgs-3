From: "Josef Kemetmueller" <josef.kemetmueller@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] pythonPackages.cligq: init at 0.4.0
Date: Sun, 03 Sep 2017 21:11:02 +0000
Message-ID: <28953.patch.4d70d536183c@nixpkgs.nixlore.dev>
In-Reply-To: <28953@nixpkgs.nixlore.dev>
References: <28953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28953/commits/4d70d536183c01a54b083db0309157ce522ea86a
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cligj/default.nix          | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/cligj/default.nix

diff --git a/pkgs/development/python-modules/cligj/default.nix b/pkgs/development/python-modules/cligj/default.nix
new file mode 100644
index 000000000000..12b597f36984
--- /dev/null
+++ b/pkgs/development/python-modules/cligj/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, buildPythonPackage, fetchPypi,
+  click
+}:
+
+buildPythonPackage rec {
+  pname = "cligj";
+  version = "0.4.0";
+  name = "${pname}-${version}";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0m1zic66nay2rymfa9krd3jfpyajxjnbmzw7c2q764aw9ychgb8j";
+  };
+
+  propagatedBuildInputs = [
+    click
+  ];
+
+  meta = with stdenv.lib; {
+    description = "Click params for commmand line interfaces to GeoJSON";
+    homepage = https://github.com/mapbox/cligj;
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ knedlsepp ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f9599beddc25..eaad744c8bf2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3071,6 +3071,8 @@ in {
     };
   };
 
+  cligj = callPackage ../development/python-modules/cligj { };
+
   clepy = buildPythonPackage rec {
     name = "clepy-0.3.20";
 
