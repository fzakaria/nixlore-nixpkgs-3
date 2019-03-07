From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.m2crypto: swig2 as nativeBuildInput so it can be invoked
Date: Thu, 07 Mar 2019 23:40:00 +0000
Message-ID: <57055.patch.10646d5e62bf@nixpkgs.nixlore.dev>
In-Reply-To: <57055@nixpkgs.nixlore.dev>
References: <57055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57055/commits/10646d5e62bf6fa10924d07be8e4385a6658b077
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #56993.
---
 pkgs/development/python-modules/m2crypto/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/m2crypto/default.nix b/pkgs/development/python-modules/m2crypto/default.nix
index 4cab8f47250f..c0e91542d38a 100644
--- a/pkgs/development/python-modules/m2crypto/default.nix
+++ b/pkgs/development/python-modules/m2crypto/default.nix
@@ -25,6 +25,7 @@ buildPythonPackage rec {
   ];
   patchFlags = "-p0";
 
+  nativeBuildInputs = [ swig2 ];
   buildInputs = [ swig2 openssl ];
 
   propagatedBuildInputs = [ typing ];
