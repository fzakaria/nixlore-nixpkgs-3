From: "elseym" <elseym@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] zha-quirks: init at 0.0.28
Date: Fri, 06 Dec 2019 18:29:04 +0000
Message-ID: <75111.patch.4f8a7a2b52f2@nixpkgs.nixlore.dev>
In-Reply-To: <75111@nixpkgs.nixlore.dev>
References: <75111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75111/commits/4f8a7a2b52f2859c7fddeb5143033ca204668196
X-GitHub-Login: elseym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zha-quirks/default.nix     | 22 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/python-modules/zha-quirks/default.nix

diff --git a/pkgs/development/python-modules/zha-quirks/default.nix b/pkgs/development/python-modules/zha-quirks/default.nix
new file mode 100644
index 000000000000..03ed76c80b8f
--- /dev/null
+++ b/pkgs/development/python-modules/zha-quirks/default.nix
@@ -0,0 +1,22 @@
+{ stdenv, buildPythonPackage, fetchPypi, zigpy, pytest }:
+
+buildPythonPackage rec {
+  pname = "zha-quirks";
+  version = "0.0.28";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "021z5f5dm74amxkqnz4s1690ydprciqg23jz3n4mpjlxyxbdfj73";
+  };
+
+  buildInputs = [ pytest ];
+
+  propagatedBuildInputs = [ zigpy ];
+
+  meta = with stdenv.lib; {
+    description = "Library implementing Zigpy quirks for ZHA in Home Assistant";
+    homepage = https://github.com/dmulcahey/zha-device-handlers;
+    license = licenses.asl20;
+    maintainers = with maintainers; [ elseym ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3ee2bc5b82d0..99ba3ce1672b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6597,6 +6597,8 @@ in {
 
   crccheck = callPackage ../development/python-modules/crccheck { };
 
+  zha-quirks = callPackage ../development/python-modules/zha-quirks { };
+
   zigpy-deconz = callPackage ../development/python-modules/zigpy-deconz { };
 
 });
