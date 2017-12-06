From: "Maik Figura" <maik@maikfigura.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/36] Update meta and remove unused options
Date: Wed, 06 Dec 2017 20:05:59 +0000
Message-ID: <32391.patch.e419c531238e@nixpkgs.nixlore.dev>
In-Reply-To: <32391@nixpkgs.nixlore.dev>
References: <32391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32391/commits/e419c531238e0f46bae5639cc4ef24ad3eb50604
X-GitHub-Login: maiksensi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pluggy/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pluggy/default.nix b/pkgs/development/python-modules/pluggy/default.nix
index 1754200da88d..91300aecb883 100644
--- a/pkgs/development/python-modules/pluggy/default.nix
+++ b/pkgs/development/python-modules/pluggy/default.nix
@@ -9,19 +9,15 @@ buildPythonPackage rec {
     sha256 = "7f8ae7f5bdf75671a718d2daf0a64b7885f74510bcd98b1a0bb420eb9a9d0cff";
   };
 
-  # Circular dependency on pytest
-  #inherit doCheck;
-
   checkInputs = stdenv.lib.optionals doCheck [ pytest ];
 
   checkPhase = ''
-    rm tox.ini
     pytest testing/
   '';
 
   meta = with stdenv.lib; {
-    description = "Plugin and hook calling mechanisms for Python";
-    homepage = "https://pypi.python.org/pypi/pluggy";
+    description = "A minimalist production ready plugin system";
+    homepage = "https://pluggy.readthedocs.io/en/latest/";
     license = licenses.mit;
     maintainers = with maintainers; [ jgeerds ];
   };
