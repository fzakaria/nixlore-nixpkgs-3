From: "Ben Sima" <ben@bsima.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/20] pythonPackages.py-gfm: add meta
Date: Tue, 13 Nov 2018 21:44:42 +0000
Message-ID: <50328.patch.615677774ce7@nixpkgs.nixlore.dev>
In-Reply-To: <50328@nixpkgs.nixlore.dev>
References: <50328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50328/commits/615677774ce7c0d5c0fd6f2faf91d5f595c64edd
X-GitHub-Login: bsima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py-gfm/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/py-gfm/default.nix b/pkgs/development/python-modules/py-gfm/default.nix
index 920872469b21..ecdbae69411c 100644
--- a/pkgs/development/python-modules/py-gfm/default.nix
+++ b/pkgs/development/python-modules/py-gfm/default.nix
@@ -14,4 +14,10 @@ buildPythonPackage rec {
   };
 
   buildInputs = [ markdown ];
+
+  meta = with lib; {
+    homepage = https://github.com/zopieux/py-gfm;
+    description = "This is an implementation of GitHub-Flavored Markdown written as an extension to the Python Markdown library. It aims for maximal compatibility with GitHub's rendering.";
+    license = licenses.bsd3;
+  };
 }
