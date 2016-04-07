From: "Joe Hermaszewski" <git@monoid.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.cefpython3: init at 31.2
Date: Thu, 07 Apr 2016 11:56:33 +0000
Message-ID: <14514.patch.9cd38e8e929e@nixpkgs.nixlore.dev>
In-Reply-To: <14514@nixpkgs.nixlore.dev>
References: <14514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14514/commits/9cd38e8e929e4a9f82a1c2234f8551fb2dee2b99
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cefpython3/no-post-install.patch          | 12 +++++
 pkgs/top-level/python-packages.nix            | 52 +++++++++++++++++++
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/python-modules/cefpython3/no-post-install.patch

diff --git a/pkgs/development/python-modules/cefpython3/no-post-install.patch b/pkgs/development/python-modules/cefpython3/no-post-install.patch
new file mode 100644
index 000000000000..d2ea490d01d0
--- /dev/null
+++ b/pkgs/development/python-modules/cefpython3/no-post-install.patch
@@ -0,0 +1,12 @@
+diff --git a/setup.py b/setup.py
+index 2f7a36b..a6f7541 100644
+--- a/setup.py
++++ b/setup.py
+@@ -69,7 +69,6 @@ def post_install():
+ class install(_install):
+     def run(self):
+         _install.run(self)
+-        post_install()
+         
+ class BinaryDistribution(Distribution):
+     def is_pure(self):
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5608f75b15c4..190772d295e0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2872,6 +2872,58 @@ in modules // {
     };
   };
 
+  cefpython3 = buildPythonPackage rec {
+    name = "cefpython3-${version}";
+    version = "31.2";
+
+    disabled = !isPy27;
+
+    src = pkgs.fetchurl {
+      url = "https://github.com/cztomczak/cefpython/releases/download/v${version}/cefpython3-${version}-linux64-setup.zip";
+      sha256 = "0275va62wyml2624wfd7yv0pcrsmdsmynpk78zzny408bx9fask1";
+    };
+
+    patches = [ ../development/python-modules/cefpython3/no-post-install.patch ];
+
+    postInstall = with pkgs; ''
+      cd $out
+      patchelf --set-rpath \
+${alsaLib}/lib:\
+${atk}/lib:\
+${cairo}/lib:\
+${cups}/lib:\
+${dbus}/lib:\
+${expat}/lib:\
+${fontconfig}/lib:\
+${freetype}/lib:\
+${gdk_pixbuf}/lib:\
+${glib}/lib:\
+${gnome.GConf}/lib:\
+${gnome.gtk}/lib:\
+${gnome.pango}/lib:\
+${libgcrypt_1_5}/lib:\
+${nspr}/lib:\
+${nss}/lib:\
+${stdenv.cc.cc}/lib:\
+${udev182}/lib:\
+${xorg.libX11}/lib:\
+${xorg.libXcomposite}/lib:\
+${xorg.libXdamage}/lib:\
+${xorg.libXext}/lib:\
+${xorg.libXfixes}/lib:\
+${xorg.libXi}/lib:\
+${xorg.libXrender}/lib:\
+${xorg.libXtst}/lib \
+        lib/python2.7/site-packages/cefpython3/libcef.so
+      cd -
+    '';
+
+    meta = {
+      homepage = "https://github.com/cztomczak/cefpython";
+      description = "Python bindings for the Chromium Embedded Framework";
+      license = licenses.bsd3;
+    };
+  };
 
   celery = buildPythonPackage rec {
     name = "celery-${version}";
