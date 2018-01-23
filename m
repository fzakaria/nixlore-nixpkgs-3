From: "Matthew Justin Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add "ghc-mod" to darwin stable channel
Date: Tue, 23 Jan 2018 20:04:17 +0000
Message-ID: <34203.patch.1151b5e81cbe@nixpkgs.nixlore.dev>
In-Reply-To: <34203@nixpkgs.nixlore.dev>
References: <34203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34203/commits/1151b5e81cbec2b46643776b19d5b01bee48413a
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ghc-mod (and other Haskell packages) are frequently broken on the stable channel. Adding it here hopefully will make it a little bit more noticeable.
---
 pkgs/top-level/release.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index 5358738acb66..b36ddd53ac2d 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -43,6 +43,7 @@ let
               jobs.ghc.x86_64-darwin
               jobs.git.x86_64-darwin
               jobs.go.x86_64-darwin
+              jobs.haskellPackages.ghc-mod.x86_64-darwin
               jobs.mysql.x86_64-darwin
               jobs.nix-repl.x86_64-darwin
               jobs.nix.x86_64-darwin
