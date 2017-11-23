From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.psutil: 4.3.0 -> 4.4.2
Date: Thu, 23 Nov 2017 15:36:30 +0000
Message-ID: <31976.patch.4f2c973eac2b@nixpkgs.nixlore.dev>
In-Reply-To: <31976@nixpkgs.nixlore.dev>
References: <31976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31976/commits/4f2c973eac2b7aca17816e212a022be3aa38a003
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the last 4.x release before 5.x
---
 pkgs/top-level/python-packages.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ad1d50324f60..a4d5c2c6031c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14851,12 +14851,13 @@ in {
   psd-tools = callPackage ../development/python-modules/psd-tools { };
 
   psutil = buildPythonPackage rec {
-    name = "psutil-${version}";
-    version = "4.3.0";
+    pname = "psutil";
+    version = "4.4.2";
+    name = "${pname}-${version}";
 
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/p/psutil/${name}.tar.gz";
-      sha256 = "1w4r09fvn6kd80m5mx4ws1wz100brkaq6hzzpwrns8cgjzjpl6c6";
+    src = fetchPypi {
+      inherit pname version;
+      sha256 = "01vbk72amnbzhccpjg0kk2xk7fcvdnc4k4kzc3maxqvzix1fcdqw";
     };
 
     # Certain tests fail due to being in a chroot.
