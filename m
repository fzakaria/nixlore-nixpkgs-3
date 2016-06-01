From: "Tom Hunger" <tehunger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dask: Add cloudpickle dependency which is required for dask.bag
Date: Wed, 01 Jun 2016 15:18:21 +0000
Message-ID: <15901.patch.4a95f818d706@nixpkgs.nixlore.dev>
In-Reply-To: <15901@nixpkgs.nixlore.dev>
References: <15901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15901/commits/4a95f818d7065a4f358653b43e19512e22dc24fe
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c17f74e01f3f..107e5cd6db25 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4728,7 +4728,7 @@ in modules // {
     };
 
     buildInputs = with self; [ pytest ];
-    propagatedBuildInputs = with self; [ numpy toolz dill pandas ];
+    propagatedBuildInputs = with self; [ numpy toolz dill pandas cloudpickle ];
 
     checkPhase = ''
       py.test dask
