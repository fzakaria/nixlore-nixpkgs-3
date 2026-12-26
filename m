From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bayespy: 0.6.1 -> 0.6.6
Date: Sat, 26 Dec 2026 17:03:59 +0000
Message-ID: <607699.patch.360bcabef9d3@nixpkgs.nixlore.dev>
In-Reply-To: <607699@nixpkgs.nixlore.dev>
References: <607699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607699/commits/360bcabef9d3980bdd39681902178d661352f522
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
(cherry picked from commit efdd5fd30fe6a3a2c4cf484453386b848c3aa06c)
---
 pkgs/development/python-modules/bayespy/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/bayespy/default.nix b/pkgs/development/python-modules/bayespy/default.nix
index 824fd0694a97..58a20e6148d8 100644
--- a/pkgs/development/python-modules/bayespy/default.nix
+++ b/pkgs/development/python-modules/bayespy/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "bayespy";
-  version = "0.6.1";
+  version = "0.6.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bayespy";
     repo = "bayespy";
     tag = version;
-    hash = "sha256-kx87XY4GCL1PQIeZyovEbrPyCC/EVA6Hdvt+3P/D6VI=";
+    hash = "sha256-gxvfUaRFZASZCWcwuM57J3opKKlhaBW8u3uPl08/lXw=";
   };
 
   patches = [
@@ -31,9 +31,9 @@ buildPythonPackage rec {
   ];
 
   postPatch = ''
-    substituteInPlace versioneer.py \
-      --replace-fail SafeConfigParser ConfigParser \
-      --replace-fail readfp read_file
+    sed -i setup.cfg \
+      -e '/tag_build =/d' \
+      -e '/tag_date =/d'
   '';
 
   build-system = [ setuptools ];
