From: "Nathaniel Baxter" <nathaniel.baxter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pythonPackages: set guessit and babelfish as python 2.x only
Date: Wed, 08 Oct 2014 12:35:42 +0000
Message-ID: <4421.patch.6d4e6719dc74@nixpkgs.nixlore.dev>
In-Reply-To: <4421@nixpkgs.nixlore.dev>
References: <4421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4421/commits/6d4e6719dc7437f37319aef08582c44f07b0854f
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7eb5b89f09ea..2dba7e1935d6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -604,6 +604,7 @@ let
   babelfish = buildPythonPackage rec {
     version = "0.5.3";
     name = "babelfish-${version}";
+    disabled = isPy3k;
 
     src = fetchurl {
       url = "https://pypi.python.org/packages/source/b/babelfish/${name}.tar.gz";
@@ -4193,6 +4194,7 @@ let
   guessit = buildPythonPackage rec {
     version = "0.9.3";
     name = "guessit-${version}";
+    disabled = isPy3k;
 
     src = fetchurl {
       url = "http://pypi.python.org/packages/source/g/guessit/${name}.tar.gz";
