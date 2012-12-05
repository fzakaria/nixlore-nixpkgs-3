From: "Florian Friesdorf" <flo@chaoflow.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/47] include offlineDistutils in preConfigure instead of configurePhase
Date: Wed, 05 Dec 2012 10:59:43 +0000
Message-ID: <206.patch.a4ded477764b@nixpkgs.nixlore.dev>
In-Reply-To: <206@nixpkgs.nixlore.dev>
References: <206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206/commits/a4ded477764ba35cb4e185f82af27fb43b46cc82
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/generic/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/generic/default.nix b/pkgs/development/python-modules/generic/default.nix
index a2c3627cd633..e9c51c3b87f2 100644
--- a/pkgs/development/python-modules/generic/default.nix
+++ b/pkgs/development/python-modules/generic/default.nix
@@ -22,6 +22,8 @@
       easy_install --always-unzip --prefix="$out" .
     ''
     
+, preConfigure ? "true"
+
 , buildPhase ? "true"
 
 , doCheck ? true
@@ -32,8 +34,6 @@
       python setup.py test
       runHook postCheck
     ''
-, configurePhase ? "true"
-
 , postInstall ? ""
 
 , ... } @ attrs:
@@ -48,12 +48,12 @@ python.stdenv.mkDerivation (attrs // {
 
   buildInputStrings = map toString buildInputs;
 
-  configurePhase = ''
-    export PYTHONPATH="${offlineDistutils}/lib/${python.libPrefix}:$PYTHONPATH"
-    ${configurePhase}
-  '';
+  pythonPath = [ setuptools ] ++ pythonPath;
 
-  pythonPath = [ setuptools] ++ pythonPath;
+  preConfigure = ''
+    PYTHONPATH="${offlineDistutils}/lib/${python.libPrefix}/site-packages:$PYTHONPATH"
+    ${preConfigure}
+  '';
 
   installPhase = ''
     mkdir -p "$out/lib/${python.libPrefix}/site-packages"
