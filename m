From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python-packages py: 1.4.24 -> 1.4.30
Date: Sat, 15 Aug 2015 09:37:39 +0000
Message-ID: <9257.patch.50f18b532ec0@nixpkgs.nixlore.dev>
In-Reply-To: <9257@nixpkgs.nixlore.dev>
References: <9257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9257/commits/50f18b532ec027eb64fe4f130ea5f7f1a96d2128
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dd91cd41c38f..f39e718f109c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9586,11 +9586,18 @@ let
 
 
   py = buildPythonPackage rec {
-    name = "py-1.4.24";
+    version = "1.4.30";
+    name = "py-${version}";
 
     src = pkgs.fetchurl {
       url = "https://pypi.python.org/packages/source/p/py/${name}.tar.gz";
-      md5 = "8f32ee0cd1e01472a255fe1d28d81217";
+      sha256 = "b703e57685ed7c280b1a51c496a4984d83d89def2a930b5e9e5da5a6ca151514";
+    };
+    
+    meta = {
+      description = "Library with cross-python path, ini-parsing, io, code, log facilities";
+      homepage = http://pylib.readthedocs.org/;
+      license = licenses.mit;
     };
   };
 
