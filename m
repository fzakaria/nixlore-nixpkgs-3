From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/30] foreman: pin to ruby 3.4
Date: Wed, 03 Jun 2026 06:03:54 +0000
Message-ID: <527421.patch.5df3c6ec6688@nixpkgs.nixlore.dev>
In-Reply-To: <527421@nixpkgs.nixlore.dev>
References: <527421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527421/commits/5df3c6ec6688c0164ab8ea431d1c589486f04f7c
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/foreman/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/foreman/package.nix b/pkgs/by-name/fo/foreman/package.nix
index 9c61a2d048fc..257c9b6f7327 100644
--- a/pkgs/by-name/fo/foreman/package.nix
+++ b/pkgs/by-name/fo/foreman/package.nix
@@ -1,11 +1,11 @@
 {
   bundlerEnv,
   lib,
-  ruby,
+  ruby_3_4,
 }:
 
 bundlerEnv {
-  inherit ruby;
+  ruby = ruby_3_4;
   pname = "foreman";
   gemdir = ./.;
 
@@ -14,7 +14,7 @@ bundlerEnv {
     homepage = "https://github.com/ddollar/foreman";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ zimbatm ];
-    platforms = ruby.meta.platforms;
+    platforms = ruby_3_4.meta.platforms;
     mainProgram = "foreman";
   };
 }
