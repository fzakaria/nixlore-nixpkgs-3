From: "elseym" <elseym@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] zigpy-deconz: init at 0.7.0
Date: Fri, 06 Dec 2019 18:29:03 +0000
Message-ID: <75111.patch.f85c237fa24d@nixpkgs.nixlore.dev>
In-Reply-To: <75111@nixpkgs.nixlore.dev>
References: <75111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75111/commits/f85c237fa24d2a4aedceacbe805e2299e6fef71a
X-GitHub-Login: elseym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zigpy-deconz/default.nix   | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/zigpy-deconz/default.nix

diff --git a/pkgs/development/python-modules/zigpy-deconz/default.nix b/pkgs/development/python-modules/zigpy-deconz/default.nix
new file mode 100644
index 000000000000..8adcb6c86dc9
--- /dev/null
+++ b/pkgs/development/python-modules/zigpy-deconz/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, buildPythonPackage, fetchPypi
+, pyserial-asyncio, zigpy
+, pytest }:
+
+buildPythonPackage rec {
+  pname = "zigpy-deconz";
+  version = "0.7.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "049k6lvgf6yjkinbbzm7gqrzqljk2ky9kfw8n53x8kjyfmfp71i2";
+  };
+
+  buildInputs = [ pytest ];
+
+  propagatedBuildInputs = [ pyserial-asyncio zigpy ];
+
+  meta = with stdenv.lib; {
+    description = "A library which communicates with Deconz radios for zigpy";
+    homepage = http://github.com/zigpy/zigpy-deconz;
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ elseym ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4b6b7f42132d..3ee2bc5b82d0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6597,6 +6597,8 @@ in {
 
   crccheck = callPackage ../development/python-modules/crccheck { };
 
+  zigpy-deconz = callPackage ../development/python-modules/zigpy-deconz { };
+
 });
 
 in fix' (extends overrides packages)
