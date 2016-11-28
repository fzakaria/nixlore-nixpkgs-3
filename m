From: "Sebastian Hagen" <sh_c_git@memespace.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rogue: Add alternative source archive URLs.
Date: Mon, 28 Nov 2016 04:39:57 +0000
Message-ID: <20761.patch.6034390c75e0@nixpkgs.nixlore.dev>
In-Reply-To: <20761@nixpkgs.nixlore.dev>
References: <20761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20761/commits/6034390c75e0c332f80a5c14ef5279385078d7f1
X-GitHub-Login: sh01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of right now, rogue.rogueforge.net has been down for at least several hours
(likely more).
We add two mirrors here which are likely to be more reliable. We keep the
original download location as a fallback, in case that estimate turns out to be
incorrect.

(cherry picked from commit aad48be62bbea40d29e2a6507af38687990ec7de)
---
 pkgs/games/rogue/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/rogue/default.nix b/pkgs/games/rogue/default.nix
index 6be9b06e9074..b246a94715e4 100644
--- a/pkgs/games/rogue/default.nix
+++ b/pkgs/games/rogue/default.nix
@@ -4,7 +4,11 @@ stdenv.mkDerivation {
   name = "rogue-5.4.4";
 
   src = fetchurl {
-    url = http://rogue.rogueforge.net/files/rogue5.4/rogue5.4.4-src.tar.gz;
+    urls = [
+      "http://pkgs.fedoraproject.org/repo/pkgs/rogue/rogue5.4.4-src.tar.gz/033288f46444b06814c81ea69d96e075/rogue5.4.4-src.tar.gz"
+      "http://ftp.vim.org/ftp/pub/ftp/os/Linux/distr/slitaz/sources/packages-cooking/r/rogue5.4.4-src.tar.gz"
+      "http://rogue.rogueforge.net/files/rogue5.4/rogue5.4.4-src.tar.gz"
+    ];
     sha256 = "18g81274d0f7sr04p7h7irz0d53j6kd9j1y3zbka1gcqq0gscdvx";
   };
 
