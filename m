From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elasticsearch-curator: move out of python-packages
Date: Mon, 18 Nov 2019 21:51:44 +0000
Message-ID: <73717.patch.6b124bcc748e@nixpkgs.nixlore.dev>
In-Reply-To: <73717@nixpkgs.nixlore.dev>
References: <73717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73717/commits/6b124bcc748e19ae51a0ae629a4c265fcc6f0d2a
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream froze click to <7, which means it will only
work with overrides, which means it can't compose
with other python modules.
---
 .../elasticsearch-curator/default.nix         | 73 -----------------
 .../admin/elasticsearch-curator/default.nix   | 81 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               | 15 +---
 pkgs/top-level/python-packages.nix            |  2 -
 4 files changed, 84 insertions(+), 87 deletions(-)
 delete mode 100644 pkgs/development/python-modules/elasticsearch-curator/default.nix
 create mode 100644 pkgs/tools/admin/elasticsearch-curator/default.nix

diff --git a/pkgs/development/python-modules/elasticsearch-curator/default.nix b/pkgs/development/python-modules/elasticsearch-curator/default.nix
deleted file mode 100644
index 5c5329656a90..000000000000
--- a/pkgs/development/python-modules/elasticsearch-curator/default.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{ stdenv
-, buildPythonPackage
-, fetchPypi
-, boto3
-, click
-, certifi
-, requests-aws4auth
-, voluptuous
-, pyyaml
-, elasticsearch
-, nosexcover
-, coverage
-, nose
-, mock
-, funcsigs
-} :
-
-buildPythonPackage rec {
-  pname   = "elasticsearch-curator";
-  version = "5.8.1";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "f0eec9ad043a30bc2e2232637111960139a1bda38232241bdd2f0c253a3584df";
-  };
-
-  # The test hangs so we disable it.
-  doCheck = false;
-
-  propagatedBuildInputs = [
-    click
-    certifi
-    requests-aws4auth
-    voluptuous
-    pyyaml
-    elasticsearch
-    boto3
-  ];
-
-  checkInputs = [
-    nosexcover
-    coverage
-    nose
-    mock
-    funcsigs
-  ];
-
-  postPatch = ''
-    sed -i s/pyyaml==3.12/pyyaml==${pyyaml.version}/ setup.cfg setup.py
-  '';
-
-  meta = with stdenv.lib; {
-    homepage = https://github.com/elastic/curator;
-    description = "Curate, or manage, your Elasticsearch indices and snapshots";
-    license = licenses.asl20;
-    longDescription = ''
-      Elasticsearch Curator helps you curate, or manage, your Elasticsearch
-      indices and snapshots by:
-
-      * Obtaining the full list of indices (or snapshots) from the cluster, as the
-        actionable list
-
-      * Iterate through a list of user-defined filters to progressively remove
-        indices (or snapshots) from this actionable list as needed.
-
-      * Perform various actions on the items which remain in the actionable list.
-    '';
-    maintainers = with maintainers; [ basvandijk ];
-
-    # https://github.com/elastic/curator/pull/1280
-    broken = versionAtLeast click.version "7.0";
-  };
-}
diff --git a/pkgs/tools/admin/elasticsearch-curator/default.nix b/pkgs/tools/admin/elasticsearch-curator/default.nix
new file mode 100644
index 000000000000..8d8f90704999
--- /dev/null
+++ b/pkgs/tools/admin/elasticsearch-curator/default.nix
@@ -0,0 +1,81 @@
+{ lib, fetchFromGitHub, python }:
+
+let
+py = python.override {
+  packageOverrides = self: super: {
+    click = super.click.overridePythonAttrs (oldAttrs: rec {
+      version = "6.7";
+      src = oldAttrs.src.override {
+        inherit version;
+        sha256 = "f15516df478d5a56180fbf80e68f206010e6d160fc39fa508b65e035fd75130b";
+      };
+    });
+  };
+};
+in
+
+with py.pkgs;
+buildPythonApplication rec {
+  pname   = "elasticsearch-curator";
+  version = "5.8.1";
+
+  src = fetchFromGitHub {
+    owner = "elastic";
+    repo = "curator";
+    rev = "v${version}";
+    sha256 = "1shr9jslirjnbvma3p19djsnamxl7f3m9c8zrlclk57zv8rnwpkr";
+  };
+
+  # The test hangs so we disable it.
+  doCheck = false;
+
+  propagatedBuildInputs = [
+    click
+    certifi
+    requests-aws4auth
+    pyopenssl
+    voluptuous
+    pyyaml
+    elasticsearch
+    boto3
+  ];
+
+  checkInputs = [
+    nosexcover
+    coverage
+    nose
+    mock
+    funcsigs
+  ];
+
+  postPatch = ''
+    sed -i s/pyyaml==3.13/pyyaml/g setup.cfg setup.py
+    sed -i s/pyyaml==3.12/pyyaml/g setup.cfg setup.py
+    substituteInPlace setup.py \
+      --replace "urllib3>=1.24.2,<1.25" "urllib3"
+    substituteInPlace setup.cfg \
+      --replace "urllib3>=1.24.2,<1.25" "urllib3"
+  '';
+
+  meta = with lib; {
+    homepage = https://github.com/elastic/curator;
+    description = "Curate, or manage, your Elasticsearch indices and snapshots";
+    license = licenses.asl20;
+    longDescription = ''
+      Elasticsearch Curator helps you curate, or manage, your Elasticsearch
+      indices and snapshots by:
+
+      * Obtaining the full list of indices (or snapshots) from the cluster, as the
+        actionable list
+
+      * Iterate through a list of user-defined filters to progressively remove
+        indices (or snapshots) from this actionable list as needed.
+
+      * Perform various actions on the items which remain in the actionable list.
+    '';
+    maintainers = with maintainers; [ basvandijk ];
+
+    # https://github.com/elastic/curator/pull/1280
+    #broken = versionAtLeast click.version "7.0";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 79b78ab3ad8b..290b5170b9f9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3014,18 +3014,9 @@ in
     elasticsearch = elasticsearch7-oss;
   };
 
-  elasticsearch-curator = with (python3.override {
-    packageOverrides = self: super: {
-      click = super.click.overridePythonAttrs (oldAttrs: rec {
-        version = "6.7";
-        src = oldAttrs.src.override {
-          inherit version;
-          sha256 = "f15516df478d5a56180fbf80e68f206010e6d160fc39fa508b65e035fd75130b";
-        };
-      });
-      pyyaml = super.pyyaml_3;
-    };
-  }).pkgs; toPythonApplication elasticsearch-curator;
+  elasticsearch-curator = callPackage ../tools/admin/elasticsearch-curator {
+    python = python3;
+  };
 
   embree2 = callPackage ../development/libraries/embree/2.x.nix { };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e542ed77bbc2..d783f544954b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2354,8 +2354,6 @@ in {
   # alias
   elasticsearchdsl = self.elasticsearch-dsl;
 
-  elasticsearch-curator = callPackage ../development/python-modules/elasticsearch-curator { };
-
   elementpath = callPackage ../development/python-modules/elementpath { };
 
   entrypoints = callPackage ../development/python-modules/entrypoints { };
