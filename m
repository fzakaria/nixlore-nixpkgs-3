From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pythonPackages.elasticsearch_6: remove test inputs from expression
Date: Tue, 29 May 2018 11:30:17 +0000
Message-ID: <41201.patch.57f9c546767c@nixpkgs.nixlore.dev>
In-Reply-To: <41201@nixpkgs.nixlore.dev>
References: <41201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41201/commits/57f9c546767c162d08afcf3ba0d852026e3379b0
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They would belong into checkInputs anyhow. As we disable tests, because
they wipe out local data, strip them completely.
---
 pkgs/development/python-modules/elasticsearch/6.x.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/elasticsearch/6.x.nix b/pkgs/development/python-modules/elasticsearch/6.x.nix
index 502da4b1b604..b7f6030e9470 100644
--- a/pkgs/development/python-modules/elasticsearch/6.x.nix
+++ b/pkgs/development/python-modules/elasticsearch/6.x.nix
@@ -1,7 +1,6 @@
 { buildPythonPackage
 , fetchPypi
 , urllib3, requests
-, nosexcover, mock
 , stdenv
 }:
 
@@ -13,12 +12,11 @@ buildPythonPackage (rec {
     inherit pname version;
     sha256 = "b106fa3e01750376a42f8a9882bd84d630fda58c7aba38b4fec797d11c0bd0a2";
   };
+  propagatedBuildInputs = [ urllib3 requests ];
 
   # Check is disabled because running them destroy the content of the local cluster!
   # https://github.com/elasticsearch/elasticsearch-py/tree/master/test_elasticsearch
   doCheck = false;
-  propagatedBuildInputs = [ urllib3 requests ];
-  buildInputs = [ nosexcover mock ];
 
   meta = with stdenv.lib; {
     description = "Official low-level client for Elasticsearch";
