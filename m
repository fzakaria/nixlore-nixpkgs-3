From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] ragel*: use lib.*Feature for configureFlags
Date: Fri, 04 Dec 2026 18:33:22 +0000
Message-ID: <597600.patch.ac77844eaa81@nixpkgs.nixlore.dev>
In-Reply-To: <597600@nixpkgs.nixlore.dev>
References: <597600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597600/commits/ac77844eaa815472d3086841a34b8ec17590fad1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/parsing/ragel/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/parsing/ragel/default.nix b/pkgs/development/tools/parsing/ragel/default.nix
index e81da88ee405..381fe6d5dfe0 100644
--- a/pkgs/development/tools/parsing/ragel/default.nix
+++ b/pkgs/development/tools/parsing/ragel/default.nix
@@ -53,10 +53,8 @@ let
         '';
 
         configureFlags = [
-          "--with-colm=${colm}" # only handled by v7
-        ]
-        ++ lib.optionals build-manual [
-          "--enable-manual"
+          (lib.withFeatureAs true "colm" "${colm}") # only handled by v7
+          (lib.enableFeature build-manual "manual")
         ];
 
         env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isGNU "-std=gnu++98";
