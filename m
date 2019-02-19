From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] darwin.binutils: set low priority
Date: Tue, 19 Feb 2019 02:18:46 +0000
Message-ID: <56031.patch.a4fbfe4217bf@nixpkgs.nixlore.dev>
In-Reply-To: <56031@nixpkgs.nixlore.dev>
References: <56031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56031/commits/a4fbfe4217bfbe3b8ed1ddad606e9e559ae3d2e9
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/binutils/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/darwin/binutils/default.nix b/pkgs/os-specific/darwin/binutils/default.nix
index 5ba4371c3bba..3b5e8f1207a2 100644
--- a/pkgs/os-specific/darwin/binutils/default.nix
+++ b/pkgs/os-specific/darwin/binutils/default.nix
@@ -55,5 +55,6 @@ stdenv.mkDerivation {
 
   meta = {
     maintainers = with stdenv.lib.maintainers; [ matthewbauer ];
+    priority = 10;
   };
 }
