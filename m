From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] pythonPackages.setuptools: pass --no-dependencies
Date: Fri, 27 Jan 2017 17:58:50 +0000
Message-ID: <22210.patch.290f51f38249@nixpkgs.nixlore.dev>
In-Reply-To: <22210@nixpkgs.nixlore.dev>
References: <22210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22210/commits/290f51f38249d63a76f6b8d0e49fbfd2eaa6b9ef
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow pip complaints it can't find the setuptools dependencies, but
they're really there and they're working.
---
 pkgs/development/python-modules/setuptools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/setuptools/default.nix b/pkgs/development/python-modules/setuptools/default.nix
index 2ee5a14ab0d6..933d92a0c365 100644
--- a/pkgs/development/python-modules/setuptools/default.nix
+++ b/pkgs/development/python-modules/setuptools/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [ appdirs six packaging ];
-  installFlags = [ "--ignore-installed" ];
+  installFlags = [ "--ignore-installed" "--no-dependencies" ];
 
   meta = with lib; {
     description = "Utilities to facilitate the installation of Python packages";
