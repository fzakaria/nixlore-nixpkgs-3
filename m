From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/23] Add python azure convience function
Date: Fri, 21 Jun 2019 11:38:13 +0000
Message-ID: <63612.patch.5c83e61240b1@nixpkgs.nixlore.dev>
In-Reply-To: <63612@nixpkgs.nixlore.dev>
References: <63612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63612/commits/5c83e61240b1e1a7987966b90da80f9058b3e351
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 68718fe9f6bc..3b62273844d3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -234,6 +234,23 @@ in {
     withPython = true;
   });
 
+  buildAzurePythonPackage =
+    let
+      # remove python2 vs python3 namespace workarounds
+      # use GNU+BSD safe sed replacement
+      postPatch = ''
+        sed '/azure-namespace-package/d' setup.cfg > setup.cfg
+        rm -f azure_bdist_wheel.py
+      '';
+      postInstall = (if isPy3k then ''
+        rm -f "$out/${python.sitePackages}"/azure/__init__.py
+      '' else ''
+        echo "__path__ = __import__('pkgutil').extend_path(__path__, __name__)" \
+             > "$out/${python.sitePackages}"/azure/__init__.py
+      '');
+    in
+      attrs: buildPythonPackage (attrs // { inherit postPatch postInstall; });
+
   azure = callPackage ../development/python-modules/azure { };
 
   azure-nspkg = callPackage ../development/python-modules/azure-nspkg { };
