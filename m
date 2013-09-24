From: "Jason \"Don\" O'Conal" <lovek323@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pytest: fix missing py dependency
Date: Tue, 24 Sep 2013 07:01:29 +0000
Message-ID: <1005.patch.63f06c6c0280@nixpkgs.nixlore.dev>
In-Reply-To: <1005@nixpkgs.nixlore.dev>
References: <1005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1005/commits/63f06c6c0280cec0f6f84be26fc949fe7b57799b
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ed0c38bc3b31..567efeb26914 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1074,7 +1074,7 @@ pythonPackages = modules // import ./python-packages-generated.nix {
       md5 = "18f150e7be96b5fe3c388b0e817b8087";
     };
 
-    buildInputs = [ py ];
+    propagatedBuildInputs = [ pythonPackages.py ];
 
     meta = {
       maintainers = [ stdenv.lib.maintainers.iElectric ];
