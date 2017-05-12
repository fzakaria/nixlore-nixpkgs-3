From: "betaboon" <betaboon@0x80.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/27] pythonPackages.easy-thumbnails: init at 2.4.1
Date: Fri, 12 May 2017 19:03:01 +0000
Message-ID: <25744.patch.60a7bae58450@nixpkgs.nixlore.dev>
In-Reply-To: <25744@nixpkgs.nixlore.dev>
References: <25744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25744/commits/60a7bae5845048919067f58e6c2821cd263408b4
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../easy-thumbnails/default.nix               | 22 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/easy-thumbnails/default.nix

diff --git a/pkgs/development/python-modules/easy-thumbnails/default.nix b/pkgs/development/python-modules/easy-thumbnails/default.nix
new file mode 100644
index 000000000000..433e8450b909
--- /dev/null
+++ b/pkgs/development/python-modules/easy-thumbnails/default.nix
@@ -0,0 +1,22 @@
+{ stdenv, lib, buildPythonPackage, fetchPypi,
+  django, pillow
+}:
+
+buildPythonPackage rec {
+  pname = "easy-thumbnails";
+  name = "${pname}-${version}";
+  version = "2.4.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0w228b6hx8k4r15v7z62hyg99qp6xp4mdkgqs1ah64fyqxp1riaw";
+  };
+
+  propagatedBuildInputs = [ django pillow ];
+
+  meta = {
+    description = "Easy thumbnails for Django";
+    homepage = https://github.com/SmileyChris/easy-thumbnails;
+    license = lib.licenses.bsd3;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8cfdb24320ce..8a91e5020a99 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10707,6 +10707,7 @@ in {
     disabled = isPy3k;
   };
 
+  easy-thumbnails = callPackage ../development/python-modules/easy-thumbnails { };
 
   ecdsa = buildPythonPackage rec {
     name = "ecdsa-${version}";
