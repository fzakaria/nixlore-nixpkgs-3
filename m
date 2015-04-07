From: "Erik Timan" <dev@timan.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python-packages: add missing deps to azure
Date: Tue, 07 Apr 2015 09:34:45 +0000
Message-ID: <7231.patch.e5989ee6e3bf@nixpkgs.nixlore.dev>
In-Reply-To: <7231@nixpkgs.nixlore.dev>
References: <7231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7231/commits/e5989ee6e3bff1bdc4ddb65bc22a0c67e5bd8675
X-GitHub-Login: olcai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2d23dd12cf26..56c92b878796 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -667,7 +667,7 @@ let
       md5 = "305b0036df5696d68369807835f554ae";
     };
 
-    propagatedBuildInputs = with self; [ dateutil ];
+    propagatedBuildInputs = with self; [ dateutil futures pyopenssl requests ];
 
     meta = with stdenv.lib; {
       description = "Microsoft Azure SDK for Python";
