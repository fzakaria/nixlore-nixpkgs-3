From: "Marius Bakke" <m.bakke@warwick.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python-traceback2: init at 1.4.0
Date: Sun, 30 Aug 2015 09:47:23 +0000
Message-ID: <9549.patch.7e35d848e45c@nixpkgs.nixlore.dev>
In-Reply-To: <9549@nixpkgs.nixlore.dev>
References: <9549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9549/commits/7e35d848e45c7af1ebe186fb98f8bfa97ac63813
X-GitHub-Login: mbakke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d6e21e0c2824..b82dc2fcfd4e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14258,6 +14258,19 @@ let
     };
   };
 
+  traceback2 = buildPythonPackage rec {
+    name = "traceback2-1.4.0";
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/t/traceback2/${name}.tar.gz";
+      md5 = "9e9723f4d70bfc6308fa992dd193c400";
+    };
+    buildInputs = with pythonPackages; [ pbr pip ];
+    meta = {
+      description = "Backports of the traceback module";
+      homepage = https://github.com/testing-cabal/traceback2;
+    };
+  };
+
   traits = buildPythonPackage rec {
     name = "traits-${version}";
     version = "4.5.0";
