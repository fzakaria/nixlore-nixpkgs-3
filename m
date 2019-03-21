From: "Johan Thomsen" <jth@dbc.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.elasticsearch-curator: pass click version 6.7, since it is incompatible with version 7.0
Date: Thu, 21 Mar 2019 09:14:55 +0000
Message-ID: <58023.patch.b76db47245a0@nixpkgs.nixlore.dev>
In-Reply-To: <58023@nixpkgs.nixlore.dev>
References: <58023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58023/commits/b76db47245a0d875651d5c668b855f2e4e8f7689
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/elasticsearch-curator/default.nix       | 7 -------
 pkgs/top-level/python-packages.nix                         | 4 +++-
 2 files changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/elasticsearch-curator/default.nix b/pkgs/development/python-modules/elasticsearch-curator/default.nix
index 42fb8dee4886..66c124d65a78 100644
--- a/pkgs/development/python-modules/elasticsearch-curator/default.nix
+++ b/pkgs/development/python-modules/elasticsearch-curator/default.nix
@@ -45,13 +45,6 @@ buildPythonPackage rec {
     funcsigs
   ];
 
-  postPatch = ''
-    substituteInPlace setup.cfg \
-      --replace 'click>=6.7,<7.0' 'click'
-    substituteInPlace setup.py \
-      --replace 'click>=6.7,<7.0' 'click'
-  '';
-
   meta = with stdenv.lib; {
     homepage = https://github.com/elastic/curator;
     description = "Curate, or manage, your Elasticsearch indices and snapshots";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index df0b374689c0..2ce47b3be949 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1809,7 +1809,9 @@ in {
   # alias
   elasticsearchdsl = self.elasticsearch-dsl;
 
-  elasticsearch-curator = callPackage ../development/python-modules/elasticsearch-curator { };
+  elasticsearch-curator = callPackage ../development/python-modules/elasticsearch-curator {
+    click = callPackage ../development/python-modules/click { version = "6.7"; };
+  };
 
   entrypoints = callPackage ../development/python-modules/entrypoints { };
 
