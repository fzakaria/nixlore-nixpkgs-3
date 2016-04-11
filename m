From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] switch from pkgs.blas to numpy.blas
Date: Mon, 11 Apr 2016 19:02:25 +0000
Message-ID: <14605.patch.a4ad51f0c1e6@nixpkgs.nixlore.dev>
In-Reply-To: <14605@nixpkgs.nixlore.dev>
References: <14605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14605/commits/a4ad51f0c1e676975b87d28e3dfc50be319c72b5
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d10a64c588d7..3bc71adfb6c4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20105,7 +20105,7 @@ in modules // {
     # the fix for which hasn't been merged yet.
 
     # keep Nose around since running the tests by hand is possible from Python or bash
-    propagatedBuildInputs = [ stdenv pkgs.blas ] ++ (with self; [ nose numpy pydot_ng scipy six ]);
+    propagatedBuildInputs = [ stdenv ] ++ (with self; [ nose numpy numpy.blas pydot_ng scipy six ]);
 
     meta = {
       homepage = http://deeplearning.net/software/theano/;
