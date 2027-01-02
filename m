From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.jupyter-cache: relax flit-core dependency
Date: Sat, 02 Jan 2027 03:40:51 +0000
Message-ID: <610416.patch.415430fa3be8@nixpkgs.nixlore.dev>
In-Reply-To: <610416@nixpkgs.nixlore.dev>
References: <610416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610416/commits/415430fa3be8f4d7af93afcb8670872b7db55895
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102034051.bjgQbfjd3XcsDcJw1hDpeaQBMMVohuqxL1hwaWz53Es@z>

See: https://github.com/NixOS/nixpkgs/issues/607761
---
 pkgs/development/python-modules/jupyter-cache/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/jupyter-cache/default.nix b/pkgs/development/python-modules/jupyter-cache/default.nix
index 0482a3368c25..cb04dca53ff7 100644
--- a/pkgs/development/python-modules/jupyter-cache/default.nix
+++ b/pkgs/development/python-modules/jupyter-cache/default.nix
@@ -38,6 +38,7 @@ buildPythonPackage rec {
   ];
 
   pythonImportsCheck = [ "jupyter_cache" ];
+  pythonRelaxBuildSystem = [ "flit-core" ];
 
   meta = {
     description = "Defined interface for working with a cache of jupyter notebooks";
