From: "Assassinkin" <iuns@outlook.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pythonPackages.pykdtree fix build on darwin
Date: Fri, 01 Jun 2018 12:24:08 +0000
Message-ID: <41355.patch.6dee8060b76d@nixpkgs.nixlore.dev>
In-Reply-To: <41355@nixpkgs.nixlore.dev>
References: <41355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41355/commits/6dee8060b76da678753f4b5567cedd5285e741fa
X-GitHub-Login: PsyanticY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pykdtree/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pykdtree/default.nix b/pkgs/development/python-modules/pykdtree/default.nix
index 5bc0e65f0ef5..6d41e84fb396 100644
--- a/pkgs/development/python-modules/pykdtree/default.nix
+++ b/pkgs/development/python-modules/pykdtree/default.nix
@@ -9,6 +9,8 @@ buildPythonPackage rec {
     sha256 = "79351b79087f473f83fb27a5cd552bd1056f2dfa7acec5d4a68f35a7cbea6776";
   };
 
+  preInstall = ''export USE_OMP=0'';
+
   propagatedBuildInputs = [ numpy ];
 
   checkInputs = [ nose ];
