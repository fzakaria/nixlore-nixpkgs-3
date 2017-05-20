From: "Benjamin Hipple" <benjamin.hipple@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.bitcoin-price-api: init at 0.0.4
Date: Sat, 20 May 2017 21:33:03 +0000
Message-ID: <25949.patch.d856b50bad2a@nixpkgs.nixlore.dev>
In-Reply-To: <25949@nixpkgs.nixlore.dev>
References: <25949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25949/commits/d856b50bad2a6c98218c78bac895989259c76b9f
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bitcoin-price-api/default.nix             | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/bitcoin-price-api/default.nix

diff --git a/pkgs/development/python-modules/bitcoin-price-api/default.nix b/pkgs/development/python-modules/bitcoin-price-api/default.nix
new file mode 100644
index 000000000000..3f43318f08a6
--- /dev/null
+++ b/pkgs/development/python-modules/bitcoin-price-api/default.nix
@@ -0,0 +1,25 @@
+{ lib, buildPythonPackage, fetchPypi
+, dateutil, requests }:
+
+buildPythonPackage rec {
+  pname = "bitcoin-price-api";
+  version = "0.0.4";
+  name = "${pname}-${version}";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "bc68076f9632aaa9a8009d916d67a709c1e045dd904cfc7a3e8be33960d32029";
+  };
+
+  propagatedBuildInputs = [ dateutil requests ];
+
+  # No tests in archive
+  doCheck = false;
+
+  meta = {
+    homepage = "http://github.com/dursk/bitcoin-price-api";
+    description = "Price APIs for bitcoin exchanges";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ bhipple ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 16ec795f31bd..9cd730332129 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -153,6 +153,8 @@ in {
     bap = pkgs.ocamlPackages_4_02.bap;
   };
 
+  bitcoin-price-api = callPackage ../development/python-modules/bitcoin-price-api { };
+
   blivet = callPackage ../development/python-modules/blivet { };
 
   breathe = callPackage ../development/python-modules/breathe { };
