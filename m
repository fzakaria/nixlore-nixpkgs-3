From: "Jethro Kuan" <jethrokuan95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] change to propogatedBuildInputs
Date: Sat, 03 Nov 2018 09:26:52 +0000
Message-ID: <49676.patch.92a0ccfc5624@nixpkgs.nixlore.dev>
In-Reply-To: <49676@nixpkgs.nixlore.dev>
References: <49676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49676/commits/92a0ccfc5624445ec9152a21bf4a766e52c816e4
X-GitHub-Login: jethrokuan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gin-config/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/gin-config/default.nix b/pkgs/development/python-modules/gin-config/default.nix
index ee0113c331fc..8aec7316acee 100644
--- a/pkgs/development/python-modules/gin-config/default.nix
+++ b/pkgs/development/python-modules/gin-config/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
 
   };
 
-  buildInputs = [ six enum34 ];
+  propogatedBuildInputs = [ six enum34 ];
 
   # PyPI archive does not ship with tests
   doCheck= false;
