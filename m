From: "Marc Weber" <marco-oweber@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix sort in lists.nix
Date: Tue, 20 Nov 2012 12:58:12 +0000
Message-ID: <190.patch.1a948d97a213@nixpkgs.nixlore.dev>
In-Reply-To: <190@nixpkgs.nixlore.dev>
References: <190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190/commits/1a948d97a213f46502e5a4210ed8f24d3a389d25
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/lib/lists.nix | 2 +-
 pkgs/lib/tests.nix | 5 +++++
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/lib/lists.nix b/pkgs/lib/lists.nix
index b9eba9ab4785..ede7018fb236 100644
--- a/pkgs/lib/lists.nix
+++ b/pkgs/lib/lists.nix
@@ -190,7 +190,7 @@ rec {
         else let
           part = partition (strictLess (head l)) (tail l);
         in
-          qs part.wrong ([(head l)] ++ qs part.right []);
+          qs part.wrong ([(head l)] ++ qs part.right concat);
     in
       qs list [];
 
diff --git a/pkgs/lib/tests.nix b/pkgs/lib/tests.nix
index 04acb7632eab..298bdffc3790 100644
--- a/pkgs/lib/tests.nix
+++ b/pkgs/lib/tests.nix
@@ -104,5 +104,10 @@ runTests {
         ];
     expected = true;
   };
+
+  testSort = {
+    expr = sort builtins.lessThan [ 40 2 30 42 ];
+    expected = [2 30 40 42];
+  };
   
 }
