From: "Bin Li" <binli@ubuntu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314: fix documentation build after update to 3.14.11
Date: Fri, 25 Dec 2026 14:12:32 +0000
Message-ID: <607232.patch.4ecb9fe9a6f1@nixpkgs.nixlore.dev>
In-Reply-To: <607232@nixpkgs.nixlore.dev>
References: <607232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607232/commits/4ecb9fe9a6f19f8050be26ba9bb2c28017d33c7b
X-GitHub-Login: binli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225141232.JVDEMfmZZwh1NLLeToUuUBwtqPuGKqGWGTiOAMH2feQ@z>

Python 3.14.11 introduces html_search_scorer with a relative
path that Sphinx resolves from the working directory.
Run Sphinx from Doc to avoid FileNotFoundError.
---
 pkgs/development/interpreters/python/cpython/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 3ddd9f6c484c..b91a1916b0ae 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -830,7 +830,11 @@ stdenv.mkDerivation (finalAttrs: {
 
       dontBuild = true;
 
-      sphinxRoot = "Doc";
+      # Sphinx resolves html_search_scorer relative to the working directory.
+      preBuildSphinx = ''
+        cd Doc
+      '';
+      sphinxRoot = ".";
 
       postInstallSphinx = ''
         mv $out/share/doc/* $out/share/doc/python${pythonVersion}-${version}
