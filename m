From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] nix-scheduler-hook: mark as broken for now
Date: Wed, 30 Dec 2026 17:16:40 +0000
Message-ID: <609506.patch.e3e6c01bc1e6@nixpkgs.nixlore.dev>
In-Reply-To: <609506@nixpkgs.nixlore.dev>
References: <609506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609506/commits/e3e6c01bc1e63cfc79300826cf30a988a02b2cf5
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The next commit drops 2.34 entirely. Hopefully Lisanna can cut a release
with compatibility soonish so this won't actually land to users.
---
 pkgs/by-name/ni/nix-scheduler-hook/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nix-scheduler-hook/package.nix b/pkgs/by-name/ni/nix-scheduler-hook/package.nix
index e7c4b6a91ee7..a0d9a673e08e 100644
--- a/pkgs/by-name/ni/nix-scheduler-hook/package.nix
+++ b/pkgs/by-name/ni/nix-scheduler-hook/package.nix
@@ -29,7 +29,7 @@ let
       slurm.dev
     ];
   };
-  nix = nixVersions.nix_2_34;
+  nix = nixVersions.nix_2_35;
 in
 clangStdenv.mkDerivation rec {
   pname = "nix-scheduler-hook";
@@ -91,5 +91,6 @@ clangStdenv.mkDerivation rec {
     mainProgram = "nsh";
     maintainers = with lib.maintainers; [ lisanna-dettwyler ];
     inherit (nix.meta) platforms;
+    broken = true; # FIXME: No compat with nix versions in-tree.
   };
 }
