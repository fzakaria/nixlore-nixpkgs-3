From: "Dima" <dgoldin+github@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.ws4py: disabling for python2
Date: Thu, 28 Nov 2019 08:00:11 +0000
Message-ID: <74444.patch.4b5478722f31@nixpkgs.nixlore.dev>
In-Reply-To: <74444@nixpkgs.nixlore.dev>
References: <74444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74444/commits/4b5478722f312da8b8c918bf010eba7e867ab82a
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to a planned removal of cherrypy 17, disabling this for
python 2 going forward.
---
 pkgs/development/python-modules/ws4py/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ws4py/default.nix b/pkgs/development/python-modules/ws4py/default.nix
index 141b499453ed..9d6ea82c5199 100644
--- a/pkgs/development/python-modules/ws4py/default.nix
+++ b/pkgs/development/python-modules/ws4py/default.nix
@@ -1,10 +1,12 @@
-{ stdenv, buildPythonPackage, fetchPypi, pytest, mock, git
-, cherrypy, gevent, tornado }:
+{ stdenv, buildPythonPackage, fetchPypi, isPy3k, pytest, mock
+, git, cherrypy, gevent, tornado }:
 
 buildPythonPackage rec {
   pname = "ws4py";
   version = "0.5.1";
 
+  disabled = !isPy3k;
+
   src = fetchPypi {
     inherit pname version;
     sha256 = "29d073d7f2e006373e6a848b1d00951a1107eb81f3742952be905429dc5a5483";
