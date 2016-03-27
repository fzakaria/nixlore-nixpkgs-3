From: "Chris Martin" <ch.martin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.google-app-engine-sdk: init at 1.9.35
Date: Sun, 27 Mar 2016 01:05:15 +0000
Message-ID: <14237.patch.02eca485f26f@nixpkgs.nixlore.dev>
In-Reply-To: <14237@nixpkgs.nixlore.dev>
References: <14237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14237/commits/02eca485f26f7c9742e633bf6bf612a2f567ae8f
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 42 ++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dd109462dd55..515f9ea8c247 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5865,6 +5865,48 @@ in modules // {
     };
   };
 
+  /* This uses mkDerivation instead of buildPythonPackage because the
+     App Engine SDK isn't packaged for `distutils/setuptools` and doesn't
+     have a setup.py file. */
+  google-app-engine-sdk =
+    if !isPy27
+    then throw "google-app-engine-sdk requires Python 2.7; it is not supported for interpreter ${python.executable}"
+    else pkgs.stdenv.mkDerivation rec {
+      name = "google-app-engine-sdk-${version}";
+      version = "1.9.35";
+      buildInputs = [ pkgs.unzip pkgs.makeWrapper ];
+
+      src = pkgs.fetchurl {
+        url = "https://storage.googleapis.com/appengine-sdks/featured/google_appengine_${version}.zip";
+        sha256 = "19qxkxvb7nxs64mdjlxdhzbg16n5qwp8v229lvkpw9w0i8hghpj0";
+      };
+
+      unpackPhase = "unzip $src";
+
+      installPhase = ''
+
+        mkdir -p $out/lib/${python.libPrefix}
+        mv google_appengine $out/lib/${python.libPrefix}/site-packages
+
+        mkdir -p $out/bin
+
+        # Create a wrapper script for each of the python scripts that
+        # the SDK  provides. For example, `dev_appserver.py` becomes
+        # `google-app-engine-python-dev-appserver`.
+        for f in $(find $out/lib/${python.libPrefix}/site-packages -maxdepth 1 -type f -regex ".*/[a-z][^/]*.py"); do
+          makeWrapper $f \
+            $out/bin/google-app-engine-python-$(basename $f | sed s/_/-/ | sed s/\.py//) \
+            --prefix PATH : ${pkgs.python27Full}/bin
+        done
+      '';
+
+      meta = {
+        description = "A sandbox that emulates Google App Engine services";
+        homepage = "https://cloud.google.com/appengine/docs/python/";
+        license = licenses.asl20;
+      };
+    };
+
   googlecl = buildPythonPackage rec {
     version = "0.9.14";
     name    = "googlecl-${version}";
