From: "Matthew Bauer" <matthew.bauer@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] all-packages.nix: add recurseOnHydra
Date: Tue, 17 Jul 2018 15:15:25 +0000
Message-ID: <43670.patch.351f82243a3b@nixpkgs.nixlore.dev>
In-Reply-To: <43670@nixpkgs.nixlore.dev>
References: <43670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43670/commits/351f82243a3bffd771a9d9bc58db3c22e07ac683
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has similar behavior to recurseIntoAttrs. The main difference is
that nix-env -qa is not affected. These attribute sets will be built
on Hydra but not listed on nix-env -qa. Most of the time this is what
is wanted.
---
 pkgs/top-level/all-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2f2c3e952800..56c4473c71f2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35,6 +35,10 @@ with pkgs;
   # inside the set for derivations.
   recurseIntoAttrs = attrs: attrs // { recurseForDerivations = true; };
 
+  # Applying this to an attribute set will cause Hydra to look inside
+  # the set & build each derivation.
+  recurseOnHydra = attrs: attrs // { recurseForRelease = true; };
+
   stringsWithDeps = lib.stringsWithDeps;
 
   ### Evaluating the entire Nixpkgs naively will fail, make failure fast
