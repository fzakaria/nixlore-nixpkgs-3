From: "Tim Cuthbertson" <tim@gfxmonk.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildPythonPackage: accept developmentPrefix and send output to stderr
Date: Sat, 21 Jan 2017 12:11:21 +0000
Message-ID: <22015.patch.b4b062dc1616@nixpkgs.nixlore.dev>
In-Reply-To: <22015@nixpkgs.nixlore.dev>
References: <22015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22015/commits/b4b062dc1616c94a76df8e8d1b45ae06d4e414c8
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python/build-python-package-setuptools.nix     | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/interpreters/python/build-python-package-setuptools.nix b/pkgs/development/interpreters/python/build-python-package-setuptools.nix
index f077533ecfe4..c26173e48787 100644
--- a/pkgs/development/interpreters/python/build-python-package-setuptools.nix
+++ b/pkgs/development/interpreters/python/build-python-package-setuptools.nix
@@ -13,6 +13,7 @@
 , preShellHook ? ""
 # Execute after shell hook
 , postShellHook ? ""
+, developmentPrefix ? ""
 , ... } @ attrs:
 
 let
@@ -45,11 +46,14 @@ in attrs // {
   shellHook = attrs.shellHook or ''
     ${preShellHook}
     if test -e setup.py; then
-      tmp_path=$(mktemp -d)
-      export PATH="$tmp_path/bin:$PATH"
-      export PYTHONPATH="$tmp_path/${python.sitePackages}:$PYTHONPATH"
-      mkdir -p $tmp_path/${python.sitePackages}
-      ${bootstrapped-pip}/bin/pip install -e . --prefix $tmp_path
+      developmentPrefix='${developmentPrefix}'
+      if test -z "$developmentPrefix"; then
+        developmentPrefix=$(mktemp -d)
+      fi
+      export PATH="$developmentPrefix/bin:$PATH"
+      export PYTHONPATH="$developmentPrefix/${python.sitePackages}:$PYTHONPATH"
+      mkdir -p "$developmentPrefix/${python.sitePackages}"
+      ${bootstrapped-pip}/bin/pip install -e . --prefix "$developmentPrefix" >&2
     fi
     ${postShellHook}
   '';
