From: "Joel Moberg" <joel.moberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpy2: disable pypy
Date: Thu, 21 May 2015 12:00:08 +0000
Message-ID: <7923.patch.a0d3e234ecab@nixpkgs.nixlore.dev>
In-Reply-To: <7923@nixpkgs.nixlore.dev>
References: <7923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7923/commits/a0d3e234ecab15f463291fb7fc337eacb6c924ff
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 20436811c494..2a3b9a012557 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10957,6 +10957,7 @@ let
 
   rpy2 = buildPythonPackage rec {
     name = "rpy2-2.5.6";
+    disabled = isPyPy;
     src = pkgs.fetchurl {
       url = "https://pypi.python.org/packages/source/r/rpy2/${name}.tar.gz";
       md5 = "a36e758b633ce6aec6a5f450bfee980f";
