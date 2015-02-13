From: "Marc Weber" <marco-oweber@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apcu - like apc but without php code cache because opcache is shipping with PHP since 5.5
Date: Fri, 13 Feb 2015 22:06:02 +0000
Message-ID: <6334.patch.b1b30893a6b8@nixpkgs.nixlore.dev>
In-Reply-To: <6334@nixpkgs.nixlore.dev>
References: <6334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6334/commits/b1b30893a6b8b6547c0bbe552a3cf6ff7e3e0732
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/php-packages.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 600768536cab..6bf7405a6f76 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -1,4 +1,4 @@
-{ pkgs, php }:
+{ pkgs, php, fetchgit }:
 
 let self = with self; {
   buildPecl = import ../build-support/build-pecl.nix {
@@ -39,6 +39,16 @@ let self = with self; {
     sha256 = "1gcsh9iar5qa1yzpjki9bb5rivcb6yjp45lmjmp98wlyf83vmy2y";
   };
 
+  apcu = buildPecl {
+    name = "apcu-git";
+
+    src = fetchgit {
+      url = https://github.com/krakjoe/apcu.git;
+      rev = "db5d3db91470fdf07f6d873cba3f75326079869f";
+      sha256 = "be868fec46f76693ab52ecbbb5c2abfe5ba634afdb238b80a0d18a7ba56080c7";
+    };
+  };
+
   zendopcache = buildPecl {
     name = "zendopcache-7.0.3";
 
