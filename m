From: "Ben Sima" <ben@bsima.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/20] pythonPackages.py-gfm: Add meta
Date: Tue, 13 Nov 2018 21:44:53 +0000
Message-ID: <50328.patch.f0bd0fc0949c@nixpkgs.nixlore.dev>
In-Reply-To: <50328@nixpkgs.nixlore.dev>
References: <50328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50328/commits/f0bd0fc0949c9b86e52178ae394e581d713cafe0
X-GitHub-Login: bsima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py-gfm/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/py-gfm/default.nix b/pkgs/development/python-modules/py-gfm/default.nix
index 4fe5e5bfc39d..1a706458b3d4 100644
--- a/pkgs/development/python-modules/py-gfm/default.nix
+++ b/pkgs/development/python-modules/py-gfm/default.nix
@@ -18,6 +18,12 @@ buildPythonPackage rec {
   meta = with lib; {
     homepage = https://github.com/zopieux/py-gfm;
     description = "GitHub-Flavored Markdown as an extension to the Python Markdown library.";
+    longDescription = ''
+      This is an implementation of GitHub-Flavored Markdown written as an
+      extension to the Python Markdown library. It aims for maximal
+      compatibility with GitHub's rendering.
+    '';
     license = licenses.bsd3;
+    maintainers = [ maintainers.bsima ];
   };
 }
