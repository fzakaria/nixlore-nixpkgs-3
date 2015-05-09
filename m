From: "Erik Timan" <dev@timan.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python-packages: disable older than 2.7 for azure
Date: Sat, 09 May 2015 19:38:45 +0000
Message-ID: <7782.patch.8d8c7c36007b@nixpkgs.nixlore.dev>
In-Reply-To: <7782@nixpkgs.nixlore.dev>
References: <7782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7782/commits/8d8c7c36007b2de269d99d91987980cfa4a8ff5e
X-GitHub-Login: olcai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7020b17f273c..0831412365ba 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -734,6 +734,7 @@ let
   azure = buildPythonPackage rec {
     version = "0.10.2";
     name = "azure-${version}";
+    disabled = pythonOlder "2.7";
 
     src = pkgs.fetchurl {
       url = "https://pypi.python.org/packages/source/a/azure/${name}.zip";
