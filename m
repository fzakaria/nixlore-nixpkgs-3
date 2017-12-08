From: "Asko Soukka" <asko.soukka@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.setuptools: make compatible with hasPythonModule
Date: Fri, 08 Dec 2017 02:33:09 +0000
Message-ID: <32432.patch.4759056cf129@nixpkgs.nixlore.dev>
In-Reply-To: <32432@nixpkgs.nixlore.dev>
References: <32432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32432/commits/4759056cf1290057845c7aa748c516be6a7e41d4
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/setuptools/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/setuptools/default.nix b/pkgs/development/python-modules/setuptools/default.nix
index 3c919db42f4a..fa839b134d7c 100644
--- a/pkgs/development/python-modules/setuptools/default.nix
+++ b/pkgs/development/python-modules/setuptools/default.nix
@@ -10,6 +10,7 @@ stdenv.mkDerivation rec {
   pname = "setuptools";
   version = "36.7.1";
   name = "${python.libPrefix}-${pname}-${version}";
+  pythonModule = python;
 
   src = fetchPypi {
     inherit pname version;
