From: "elseym" <elseym@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] zigpy: init at 0.11.0
Date: Fri, 06 Dec 2019 18:29:02 +0000
Message-ID: <75111.patch.517141497398@nixpkgs.nixlore.dev>
In-Reply-To: <75111@nixpkgs.nixlore.dev>
References: <75111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75111/commits/5171414973989f4c0f18dc2f24f32f277d251c8a
X-GitHub-Login: elseym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zigpy/default.nix          | 26 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/python-modules/zigpy/default.nix

diff --git a/pkgs/development/python-modules/zigpy/default.nix b/pkgs/development/python-modules/zigpy/default.nix
new file mode 100644
index 000000000000..8c7f330c3b74
--- /dev/null
+++ b/pkgs/development/python-modules/zigpy/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, buildPythonPackage, fetchFromGitHub
+, aiohttp, crccheck, pycryptodome
+, asynctest, pytest, pytest-asyncio }:
+
+buildPythonPackage rec {
+  pname = "zigpy";
+  version = "0.11.0";
+
+  src = fetchFromGitHub {
+    owner = "zigpy";
+    repo = "zigpy";
+    rev = version;
+    sha256 = "14a6hwsx9k1k775mx0g64l0nq6c6nsnqis9v157l9lx9vdqdzm4v";
+  };
+
+  buildInputs = [ asynctest pytest pytest-asyncio ];
+
+  propagatedBuildInputs = [ aiohttp crccheck pycryptodome ];
+
+  meta = with stdenv.lib; {
+    description = "Library implementing a ZigBee stack";
+    homepage = https://github.com/zigpy/zigpy;
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ elseym ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0bf466b92187..4b6b7f42132d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6593,6 +6593,8 @@ in {
 
   pony = callPackage ../development/python-modules/pony { };
 
+  zigpy = callPackage ../development/python-modules/zigpy { };
+
   crccheck = callPackage ../development/python-modules/crccheck { };
 
 });
