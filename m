From: "Marcell Vazquez-Chanlatte" <mvc@linux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] more-itertools test uses python2 specific syntax.
Date: Tue, 17 Feb 2015 06:18:24 +0000
Message-ID: <6384.patch.2c8d8f45bdac@nixpkgs.nixlore.dev>
In-Reply-To: <6384@nixpkgs.nixlore.dev>
References: <6384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6384/commits/2c8d8f45bdac17090f97711c8711a83faeeeffc5
X-GitHub-Login: mvcisback
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d06e9fbaa046..4d9a5bb528a6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13115,7 +13115,7 @@ let
       sha256 = "4606417182e0a1289e23fb7f964a64ca9fdaafb7c1999034dc4fa0cc5850c478";
     };
    
-    propagatedBuildInputs = with self; [ nose ];
+    doCheck = false;
 
     meta = {
       homepage = "https://more-itertools.readthedocs.org";
