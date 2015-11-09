From: "ldesgoui" <ldesgoui@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python-packages: aiohttp-0.18.3, http client/server for asyncio
Date: Mon, 09 Nov 2015 02:52:51 +0000
Message-ID: <10911.patch.82e82150babf@nixpkgs.nixlore.dev>
In-Reply-To: <10911@nixpkgs.nixlore.dev>
References: <10911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10911/commits/82e82150babfcdc5dd4c4575e8d9685e96db56d0
X-GitHub-Login: ldesgoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                |  1 +
 pkgs/top-level/python-packages.nix | 25 +++++++++++++++++++++++++
 2 files changed, 26 insertions(+)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index a0b6031ae857..13676436ac8f 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -159,6 +159,7 @@
   ktosiek = "Tomasz Kontusz <tomasz.kontusz@gmail.com>";
   lassulus = "Lassulus <lassulus@gmail.com>";
   layus = "Guillaume Maudoux <layus.on@gmail.com>";
+  ldesgoui = "Lucas Desgouilles <ldesgoui@gmail.com>";
   lebastr = "Alexander Lebedev <lebastr@gmail.com>";
   leonardoce = "Leonardo Cecchi <leonardo.cecchi@gmail.com>";
   lethalman = "Luca Bruno <lucabru@src.gnome.org>";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 344e857090d4..ddf92ac6ae6c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -284,6 +284,31 @@ let
     };
   };
 
+
+  aiohttp = buildPythonPackage rec {
+    name = "aiohttp-${version}";
+    version = "0.18.3";
+    disabled = pythonOlder "3.3";
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/a/aiohttp/${name}.tar.gz";
+      md5 = "9b0d7df0613a9dd68b40ddc1a36c4bec";
+      sha256 = "d3a0bb94538a496aaaa49ed647f36ab2d43f1867e018049badc941b7d6f34ade";
+    };
+
+    propagateBuildInputs = [ self.chardet ];
+
+    doCheck = false;
+
+    meta = {
+      homepage = "http://github.com/KeepSafe/aiohttp";
+      license = licenses.asl20;
+      description = "http client/server for asyncio";
+      maintainers = with maintainers; [ ldesgoui ];
+    };
+  };
+
+
   alabaster = buildPythonPackage rec {
     name = "alabaster-0.7.3";
 
