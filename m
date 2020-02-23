From: "Matt McHenry" <github@matt.mchenryfamily.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chefdk: broken on aarch64
Date: Sun, 23 Feb 2020 02:39:09 +0000
Message-ID: <80858.patch.3a0e58d8f71c@nixpkgs.nixlore.dev>
In-Reply-To: <80858@nixpkgs.nixlore.dev>
References: <80858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80858/commits/3a0e58d8f71c6136c9f07915fe13498ba6bce283
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/chefdk/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/chefdk/default.nix b/pkgs/development/tools/chefdk/default.nix
index 6ad4b378d8c5..7f52dec229a2 100644
--- a/pkgs/development/tools/chefdk/default.nix
+++ b/pkgs/development/tools/chefdk/default.nix
@@ -16,5 +16,6 @@ bundlerEnv {
     license     = licenses.asl20;
     maintainers = with maintainers; [ offline nicknovitski ];
     platforms   = platforms.unix;
+    badPlatforms = [ "aarch64-linux" ];
   };
 }
