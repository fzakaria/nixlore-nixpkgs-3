From: "Maik Figura" <maik@maikfigura.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Remove name and redundant call doCheck
Date: Wed, 06 Dec 2017 20:24:16 +0000
Message-ID: <32392.patch.50001ccf8128@nixpkgs.nixlore.dev>
In-Reply-To: <32392@nixpkgs.nixlore.dev>
References: <32392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32392/commits/50001ccf8128a5179ce61641f10f1f266d81b83b
X-GitHub-Login: maiksensi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pluggy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pluggy/default.nix b/pkgs/development/python-modules/pluggy/default.nix
index 91300aecb883..bc6ac9630aa4 100644
--- a/pkgs/development/python-modules/pluggy/default.nix
+++ b/pkgs/development/python-modules/pluggy/default.nix
@@ -2,19 +2,19 @@
 buildPythonPackage rec {
   pname = "pluggy";
   version = "0.6.0";
-  name = "${pname}-${version}";
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "7f8ae7f5bdf75671a718d2daf0a64b7885f74510bcd98b1a0bb420eb9a9d0cff";
   };
 
-  checkInputs = stdenv.lib.optionals doCheck [ pytest ];
+  checkInputs = [ pytest ];
 
   checkPhase = ''
     pytest testing/
   '';
 
+
   meta = with stdenv.lib; {
     description = "A minimalist production ready plugin system";
     homepage = "https://pluggy.readthedocs.io/en/latest/";
