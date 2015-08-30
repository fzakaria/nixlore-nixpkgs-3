From: "Marius Bakke" <m.bakke@warwick.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python-fixtures: init at 1.3.1
Date: Sun, 30 Aug 2015 09:47:24 +0000
Message-ID: <9549.patch.faee34d86f1b@nixpkgs.nixlore.dev>
In-Reply-To: <9549@nixpkgs.nixlore.dev>
References: <9549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9549/commits/faee34d86f1bb18b88b791268823d1d1ad5e56d9
X-GitHub-Login: mbakke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b82dc2fcfd4e..cd3d383aa29d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3525,6 +3525,17 @@ let
     propagatedBuildInputs = with self; [ rpkg offtrac urlgrabber fedora_cert ];
   });
 
+  fixtures = buildPythonPackage rec {
+    name = "fixtures-1.3.1";
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/f/fixtures/${name}.tar.gz";
+      md5 = "72959be66e26b09641a1e3902f631e62";
+    };
+    doCheck = true;
+    buildInputs = with self; [ pbr ] ++
+      stdenv.lib.optional doCheck [ testtools ];
+  };
+
   fudge = buildPythonPackage rec {
     name = "fudge-0.9.6";
     src = pkgs.fetchurl {
