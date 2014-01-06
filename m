From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] bash doesn't allow comments between multiline statements
Date: Mon, 06 Jan 2014 22:49:30 +0000
Message-ID: <1467.patch.567e67f05fb7@nixpkgs.nixlore.dev>
In-Reply-To: <1467@nixpkgs.nixlore.dev>
References: <1467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1467/commits/567e67f05fb7ddcaa8d788661b81de5a678644ee
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/generic/default.nix         | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/generic/default.nix b/pkgs/development/python-modules/generic/default.nix
index f95278b5e997..2b901db7643a 100644
--- a/pkgs/development/python-modules/generic/default.nix
+++ b/pkgs/development/python-modules/generic/default.nix
@@ -94,17 +94,21 @@ python.stdenv.mkDerivation (attrs // {
     export PYTHONPATH="$out/lib/${python.libPrefix}/site-packages:$PYTHONPATH"
 
     ${python}/bin/${python.executable} setup.py install \
-      # sometimes packages specify where files should be installed outside the usual
-      # python lib prefix, we override that back so all infrastructure (setup hooks)
-      # work as expected
       --install-lib=$out/lib/${python.libPrefix}/site-packages \
-      # instruct setuptools not to use eggs but fallback to plan package install
-      # this also reduces one .pth file in the chain, but the main reason is to
-      # force install process to install only scripts for the package we are
-      # installing (otherwise it will install scripts also for dependencies)
       --old-and-unmanageable \
       --prefix="$out" ${lib.concatStringsSep " " setupPyInstallFlags}
 
+    # --install-lib:
+    # sometimes packages specify where files should be installed outside the usual
+    # python lib prefix, we override that back so all infrastructure (setup hooks)
+    # work as expected
+
+    # --old-and-unmanagable:
+    # instruct setuptools not to use eggs but fallback to plan package install 
+    # this also reduces one .pth file in the chain, but the main reason is to
+    # force install process to install only scripts for the package we are
+    # installing (otherwise it will install scripts also for dependencies)
+
     # A pth file might have been generated to load the package from
     # within its own site-packages, rename this package not to
     # collide with others.
