From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] haxor-news: build with python3
Date: Wed, 21 Feb 2018 14:00:15 +0000
Message-ID: <35274.patch.db9e1b0d94ea@nixpkgs.nixlore.dev>
In-Reply-To: <35274@nixpkgs.nixlore.dev>
References: <35274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35274/commits/db9e1b0d94ea24324a920560e2faca9ba97d7e7c
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 435d728179fe..baccaf4ba700 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9139,7 +9139,9 @@ with pkgs;
 
   hawknl = callPackage ../development/libraries/hawknl { };
 
-  haxor-news = callPackage ../applications/misc/haxor-news { };
+  haxor-news = callPackage ../applications/misc/haxor-news {
+    python = python3;
+  };
 
   herqq = libsForQt5.callPackage ../development/libraries/herqq { };
 
