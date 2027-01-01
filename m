From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] python3Packages.fastai: fix plum-dispatch compat
Date: Fri, 01 Jan 2027 23:23:55 +0000
Message-ID: <610352.patch.279c5850a662@nixpkgs.nixlore.dev>
In-Reply-To: <610352@nixpkgs.nixlore.dev>
References: <610352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610352/commits/279c5850a66224c292188d98a80afd7edcc222d8
X-GitHub-Login: init0-lux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/fastai/default.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/development/python-modules/fastai/default.nix b/pkgs/development/python-modules/fastai/default.nix
index 7309fb241438..e0758d77a923 100644
--- a/pkgs/development/python-modules/fastai/default.nix
+++ b/pkgs/development/python-modules/fastai/default.nix
@@ -38,10 +38,25 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-VTyBBU3yCW08VxJbKASo0vwTudj/g81FwiOVqplaqqw=";
   };
 
+  # Plum 2.11 removed this private resolver:
+  # https://github.com/beartype/plum/pull/303
+  postPatch = ''
+    substituteInPlace fastai/data/core.py \
+      --replace-fail \
+        'show_batch._resolve_method_with_cache((x_typ, y_typ, samples_typ))[0]' \
+        'show_batch.invoke(x_typ, y_typ, samples_typ)'
+  '';
+
   build-system = [
     setuptools
   ];
 
+  pythonRelaxDeps = [
+    # The upper bound was added for a compiled-wheel regression fixed in 2.10.1:
+    # https://github.com/fastai/fastai/pull/4166
+    # https://github.com/beartype/plum/pull/319
+    "plum-dispatch"
+  ];
   dependencies = [
     cloudpickle
     fastcore
