From: "Leonardo Taglialegne" <leonardo.taglialegne@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Elm: fix "Map.! when compiling with --debug"
Date: Sat, 18 May 2019 16:27:04 +0000
Message-ID: <61680.patch.39e70f50d412@nixpkgs.nixlore.dev>
In-Reply-To: <61680@nixpkgs.nixlore.dev>
References: <61680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61680/commits/39e70f50d412bf289f5daf86b3d5fe73b138ad4b
X-GitHub-Login: miniBill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The elm compiler has a long standing bug that may prevent compiling in debugging mode.
The extremely slow pace of release means that this bug is open since months and will be open for many more.
While it seems like there will be a 0.19.1 release, we have no idea on the timeframe, so we apply a proposed patch in the meantime.
This patch is a fix for #1851.
---
 pkgs/development/compilers/elm/default.nix  |   8 ++++++++
 pkgs/development/compilers/elm/versions.dat | Bin 94810 -> 103065 bytes
 2 files changed, 8 insertions(+)

diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
index f14bce5d96b3..d4a45a66349a 100644
--- a/pkgs/development/compilers/elm/default.nix
+++ b/pkgs/development/compilers/elm/default.nix
@@ -19,6 +19,14 @@ let
                   url = "https://github.com/elm/compiler/pull/1886/commits/39d86a735e28da514be185d4c3256142c37c2a8a.patch";
                   sha256 = "0nni5qx1523rjz1ja42z6z9pijxvi3fgbw1dhq5qi11mh1nb9ay7";
                 })
+                (fetchpatch {
+                  url = "https://github.com/elm/compiler/pull/1850/commits/e3512d887df41a8162c3e361171c04beca08415b.patch";
+                  sha256 = "118smw4bzzj0bv124h2dd7vfh5jhddpivw51x572wjcdl165zym7";
+                })
+                (fetchpatch {
+                  url = "https://github.com/elm/compiler/pull/1850/commits/533a1991e26215b9bebb369457cff06842c13a49.patch";
+                  sha256 = "09brmdmfqig7qxaa3mdp8qsxwz6jwbn0yszx2rs63nmacbyrwjlr";
+                })
               ];
               buildTools = drv.buildTools or [] ++ [ makeWrapper ];
               jailbreak = true;
diff --git a/pkgs/development/compilers/elm/versions.dat b/pkgs/development/compilers/elm/versions.dat
index 9dcfd8a2808f666b0cff1a54b79a6543e46451d9..d53301b295be2ad468d7b47a0d52bf4eae477dd2 100644
GIT binary patch
delta 7468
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
a^fd*HB9ouW2u_~8ksmCw{aFEH2_pcu?*I}2

delta 2808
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
a^7Ka&7)98j?T6{>`WfZ7t4?GrVFUoNjn1q9

