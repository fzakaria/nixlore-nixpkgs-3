From: "Bin Li" <binli@ubuntu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314: fix Sphinx 9.2.0 documentation build after update to 3.14.11
Date: Fri, 25 Dec 2026 14:12:32 +0000
Message-ID: <607232.patch.7d851b87be6f@nixpkgs.nixlore.dev>
In-Reply-To: <607232@nixpkgs.nixlore.dev>
References: <607232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607232/commits/7d851b87be6f8d713e5e1e4a432087a199c4eb79
X-GitHub-Login: binli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
