From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pythonPackages.jupyter_core: 4.4.0 -> 4.5.0
Date: Sat, 03 Aug 2019 00:44:49 +0000
Message-ID: <65824.patch.2aafa2ee82a2@nixpkgs.nixlore.dev>
In-Reply-To: <65824@nixpkgs.nixlore.dev>
References: <65824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65824/commits/2aafa2ee82a235d1ff4ad2dbdd8073fefa551efe
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jupyter_core/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/jupyter_core/default.nix b/pkgs/development/python-modules/jupyter_core/default.nix
index 88679197be1c..f682e11bfed1 100644
--- a/pkgs/development/python-modules/jupyter_core/default.nix
+++ b/pkgs/development/python-modules/jupyter_core/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "2c6e7c1e9f2ac45b5c2ceea5730bc9008d92fe59d0725eac57b04c0edfba24f7";
+    sha256 = "1xr4pbghwk5hayn5wwnhb7z95380r45p79gf5if5pi1akwg7qvic";
   };
 
   checkInputs = [ pytest mock glibcLocales ];
@@ -23,8 +23,7 @@ buildPythonPackage rec {
   patches = [ ./tests_respect_pythonpath.patch ];
 
   checkPhase = ''
-    mkdir tmp
-    HOME=tmp TMPDIR=tmp LC_ALL=en_US.utf8 py.test
+    HOME=$TMPDIR LC_ALL=en_US.utf8 py.test
   '';
 
   meta = with lib; {
