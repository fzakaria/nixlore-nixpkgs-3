From: "Ilya Kolpakov" <ilya.kolpakov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] explicitly strip pytest-cov via substituteInPlace
Date: Sat, 28 Apr 2018 19:12:49 +0000
Message-ID: <39660.patch.3c93a09d5338@nixpkgs.nixlore.dev>
In-Reply-To: <39660@nixpkgs.nixlore.dev>
References: <39660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39660/commits/3c93a09d5338ebb87d4fae5d1a15258c6737607c
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymc3/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pymc3/default.nix b/pkgs/development/python-modules/pymc3/default.nix
index efc5d3f7e269..78ab9df8394d 100644
--- a/pkgs/development/python-modules/pymc3/default.nix
+++ b/pkgs/development/python-modules/pymc3/default.nix
@@ -25,9 +25,7 @@ buildPythonPackage rec {
 
   # No need for coverage stats in Nix builds
   postPatch = ''
-    substituteInPlace setup.py --replace \
-      "test_reqs = ['pytest', 'pytest-cov']" \
-      "test_reqs = ['pytest']"
+    substituteInPlace setup.py --replace ", 'pytest-cov'" ""
   '';
 
   propagatedBuildInputs = [
