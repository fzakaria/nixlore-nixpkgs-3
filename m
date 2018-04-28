From: "Ilya Kolpakov" <ilya.kolpakov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] remove redundant doCheck in patsy
Date: Sat, 28 Apr 2018 19:12:46 +0000
Message-ID: <39660.patch.df94f31bf1e8@nixpkgs.nixlore.dev>
In-Reply-To: <39660@nixpkgs.nixlore.dev>
References: <39660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39660/commits/df94f31bf1e8e60eaeb4625b422e39adddfed127
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/patsy/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/patsy/default.nix b/pkgs/development/python-modules/patsy/default.nix
index f94fc4ca470e..9efa3126ce3b 100644
--- a/pkgs/development/python-modules/patsy/default.nix
+++ b/pkgs/development/python-modules/patsy/default.nix
@@ -17,7 +17,6 @@ buildPythonPackage rec {
     sha256 = "0fw888zd2s7f5zxm9f98ss93qhwv0sqnbdy21ipj33ccqgakhpz0";
   };
 
-  doCheck = true;
   checkInputs = [ nose parameterized ];
   checkPhase = "nosetests -v";
 
