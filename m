From: "Dominic Steinitz" <dominic@steinitz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] Fix dependency
Date: Tue, 02 Jan 2018 16:41:35 +0000
Message-ID: <33334.patch.1d93c0901a7a@nixpkgs.nixlore.dev>
In-Reply-To: <33334@nixpkgs.nixlore.dev>
References: <33334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33334/commits/1d93c0901a7ad03022f6eb688559a56031f7a104
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/us/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/us/default.nix b/pkgs/development/python-modules/us/default.nix
index 4ed4c5c1fdac..eb001410ce5f 100644
--- a/pkgs/development/python-modules/us/default.nix
+++ b/pkgs/development/python-modules/us/default.nix
@@ -1,15 +1,14 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, stdenv
 , jellyfish
 }:
 
 buildPythonPackage rec {
   pname = "us";
   version = "1.0.0";
-  name = "${pname}-${version}";
-  doCheck = !stdenv.isDarwin;
+
+  propagatedBuildInputs = [ jellyfish ];
 
   src = fetchPypi {
     inherit pname version;
