From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] elasticsearch-curator: include missing boto3 dependency
Date: Thu, 02 Aug 2018 08:28:45 +0000
Message-ID: <44340.patch.16ce3c8f74c7@nixpkgs.nixlore.dev>
In-Reply-To: <44340@nixpkgs.nixlore.dev>
References: <44340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44340/commits/16ce3c8f74c753633d320a59a6cc95f361eee101
X-GitHub-Login: shmish111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TODO: we're still missing the requests-aws4auth>=0.9 dependency
---
 .../python-modules/elasticsearch-curator/default.nix            | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/elasticsearch-curator/default.nix b/pkgs/development/python-modules/elasticsearch-curator/default.nix
index 4b0aba45cd7a..c3e6df2da475 100644
--- a/pkgs/development/python-modules/elasticsearch-curator/default.nix
+++ b/pkgs/development/python-modules/elasticsearch-curator/default.nix
@@ -1,6 +1,7 @@
 { stdenv
 , buildPythonPackage
 , fetchPypi
+, boto3
 , click
 , certifi
 , voluptuous
@@ -33,6 +34,7 @@ buildPythonPackage rec {
     voluptuous
     pyyaml
     elasticsearch
+    boto3
   ];
 
   checkInputs = [
