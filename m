From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/23] Add buildAzureMgmtPythonPackage function
Date: Fri, 21 Jun 2019 11:38:19 +0000
Message-ID: <63612.patch.a48f20b770be@nixpkgs.nixlore.dev>
In-Reply-To: <63612@nixpkgs.nixlore.dev>
References: <63612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63612/commits/a48f20b770befdc1a52f3cdc8dceb65b54fed2cd
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3b62273844d3..a464af680a48 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -251,6 +251,24 @@ in {
     in
       attrs: buildPythonPackage (attrs // { inherit postPatch postInstall; });
 
+  buildAzureMgmtPythonPackage =
+    let
+      # remove python2 vs python3 namespace workarounds
+      # use GNU+BSD safe sed replacement
+      postPatch = ''
+        sed '/azure-namespace-package/d' setup.cfg > setup.cfg
+        rm -f azure_bdist_wheel.py
+      '';
+      postInstall = (if isPy3k then ''
+        rm -f "$out/${python.sitePackages}"/azure{,/mgmt}/__init__.py
+      '' else ''
+        echo "__path__ = __import__('pkgutil').extend_path(__path__, __name__)" \
+            | tee "$out/${python.sitePackages}"/azure/__init__.py \
+             > "$out/${python.sitePackages}"/azure/mgmt/__init__.py
+      '');
+    in
+      attrs: buildPythonPackage (attrs // { inherit postPatch postInstall; });
+
   azure = callPackage ../development/python-modules/azure { };
 
   azure-nspkg = callPackage ../development/python-modules/azure-nspkg { };
