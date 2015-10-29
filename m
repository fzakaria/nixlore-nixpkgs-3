From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python llmvlite: enum34 also for python 3.5
Date: Thu, 29 Oct 2015 08:07:20 +0000
Message-ID: <10690.patch.71fa5fb5543d@nixpkgs.nixlore.dev>
In-Reply-To: <10690@nixpkgs.nixlore.dev>
References: <10690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10690/commits/71fa5fb5543df25d2054b0e25774fd831c78c4fe
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7ff5b7e2e70f..99651a87d2dd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8294,7 +8294,7 @@ let
 
     llvm = pkgs.llvm;
 
-    propagatedBuildInputs = with self; [ llvm ] ++ optional (!isPy34) enum34;
+    propagatedBuildInputs = with self; [ llvm ] ++ optional (pythonOlder "3.4") enum34;
 
     # Disable static linking
     # https://github.com/numba/llvmlite/issues/93
