From: "Patrick Chilton" <chpatrick@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Export haskellBuildInputs and systemBuildInputs for haskell packages.
Date: Mon, 20 Feb 2017 18:16:41 +0000
Message-ID: <23023.patch.d9fce9dc1582@nixpkgs.nixlore.dev>
In-Reply-To: <23023@nixpkgs.nixlore.dev>
References: <23023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23023/commits/d9fce9dc15821dd77136a930dd9b38bfafe17511
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/generic-builder.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index a7696dfc2e31..52e181b009f9 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -310,6 +310,8 @@ stdenv.mkDerivation ({
       '';
     };
 
+    inherit haskellBuildInputs;
+    inherit systemBuildInputs;
   };
 
   meta = { inherit homepage license platforms; }
