From: "Carlos Morera de la Chica" <carlos@codurance.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beancount: fix build
Date: Tue, 30 Oct 2018 19:41:19 +0000
Message-ID: <49484.patch.bf38d209580b@nixpkgs.nixlore.dev>
In-Reply-To: <49484@nixpkgs.nixlore.dev>
References: <49484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49484/commits/bf38d209580bf0a8ef8ff21536ecfa406354acaf
X-GitHub-Login: CarlosMChica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/beancount/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/beancount/default.nix b/pkgs/development/python-modules/beancount/default.nix
index 1a005d9e42d7..c1dfca30cb18 100644
--- a/pkgs/development/python-modules/beancount/default.nix
+++ b/pkgs/development/python-modules/beancount/default.nix
@@ -1,7 +1,7 @@
 { stdenv, buildPythonPackage, fetchPypi, isPy3k
 , beautifulsoup4, bottle, chardet, dateutil
 , google_api_python_client, lxml, ply, python_magic
-, nose, requests }:
+, nose, requests, pytest }:
 
 buildPythonPackage rec {
   version = "2.1.3";
@@ -32,6 +32,7 @@ buildPythonPackage rec {
     ply
     python_magic
     requests
+    pytest
   ];
 
   meta = {
