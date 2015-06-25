From: "Nicolas Pouillard" <nicolas.pouillard@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add python-potr (pure Python Off-The-Record encryption) version 1.0.1
Date: Thu, 25 Jun 2015 17:28:35 +0000
Message-ID: <8503.patch.b1e60e60868a@nixpkgs.nixlore.dev>
In-Reply-To: <8503@nixpkgs.nixlore.dev>
References: <8503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8503/commits/b1e60e60868a407e07eaaab2ab0b5942d8d7e444
X-GitHub-Login: np
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 910d763bac38..e4ec5d9e68f8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16154,5 +16154,26 @@ let
     };
   };
 
+  potr = buildPythonPackage rec {
+    version = "1.0.1";
+    name = "potr-${version}";
+
+    meta = {
+      description = "pure Python Off-The-Record encryption";
+      homepage    = "http://python-otr.pentabarf.de";
+      license     = licenses.lgpl3Plus;
+      platforms   = platforms.all;
+      maintainers = with maintainers; [ np ];
+    };
+
+    propagatedBuildInputs = [ self.pycrypto ];
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/p/python-potr/python-${name}.zip";
+      sha256 = "a8a23fc1aac1e9c97b02fe462097f54f2d247f7979f0aa8ce4d66f88f6927bac";
+      md5 = "cb7c7d812ca548e81175e9e0298d70ac";
+    };
+  };
+
 
 }; in pythonPackages
