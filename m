From: "Sander Mirck" <sandermirck@tutamail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apery: fix build by using material evaluator
Date: Wed, 16 Dec 2026 18:46:35 +0000
Message-ID: <603340.patch.6b1d6324a61a@nixpkgs.nixlore.dev>
In-Reply-To: <603340@nixpkgs.nixlore.dev>
References: <603340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603340/commits/6b1d6324a61ad7ac014b5e77c73bb59ef9d2f5dd
X-GitHub-Login: Sander-Mirck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

apery's default evaluator is "kppt". It loads KPP.bin and KKP.bin from
the eval/20190617 git submodule, which upstream hosted on Bitbucket.
That repository is gone (HTTP 410), so apery.src fails to fetch and
the package cannot be built at all (see the linked issue).

Switch the build to upstream's "material" evaluator instead:
--no-default-features --features=material. This is the configuration
upstream documents for building without the evaluation file, and it
needs no external files (it evaluates purely from the position).
fetchSubmodules is therefore no longer needed and is removed.

Trade-off: the engine plays noticeably weaker than with the kppt
weights, but it builds and runs again, whereas the current package
does not build at all. If the evaluation binaries reappear upstream,
kppt can be restored; dropping the package entirely is the other
option, left to the maintainer to decide.

Tested on x86_64-linux: nix build .#apery succeeds (78 upstream
tests pass, existing installCheckPhase passes), nix build .#apery.src
succeeds, and a manual USI session (isready -> readyok, go byoyomi
1000 -> bestmove) works.

Resolves #603268

Assisted-by: OpenCode (Muse Ember 1.1)
---
 doc/release-notes/rl-2705.section.md |  4 ++++
 pkgs/by-name/ap/apery/package.nix    | 12 ++++++++++--
 2 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 0325004f6add..a9f779625c99 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -10,6 +10,10 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- `apery` now builds with the `material` evaluator instead of `kppt`.
+  The `kppt` evaluation binaries were hosted in a Bitbucket submodule (`eval/20190617`) that no longer exists, so the package did not build.
+  The engine still works, but plays weaker than with the `kppt` evaluation function.
+
 - `nvtopPackages` has been replaced by a single `nvtop` package that supports all GPU families.
   `nvtopPackages.full` and the per-family variants are now deprecated aliases of `nvtop`.
   Use `nvtop.override` to disable the GPU families you don't need, for example `nvtop.override { nvidia = false; }`.
diff --git a/pkgs/by-name/ap/apery/package.nix b/pkgs/by-name/ap/apery/package.nix
index 0a6ea700290e..048d3a6d8ccf 100644
--- a/pkgs/by-name/ap/apery/package.nix
+++ b/pkgs/by-name/ap/apery/package.nix
@@ -16,10 +16,18 @@ rustPlatform.buildRustPackage {
     repo = "apery_rust";
     rev = "8e64bc427bff033a38f1b60b9013ad2d62f88db7";
     hash = "sha256-Y8IBZISutXNgbuc7/qhNoiwYDCP6M9ukhu48t3oZM18=";
-    # The submodule includes evaluation files for the installCheckPhase
-    fetchSubmodules = true;
   };
 
+  # The default "kppt" feature requires the evaluation binaries from the
+  # "eval/20190617" submodule, which was hosted on Bitbucket and is no longer
+  # available (HTTP 410). Build with the upstream-supported "material"
+  # evaluator instead, which needs no external evaluation files.
+  # See https://github.com/NixOS/nixpkgs/issues/603268
+  cargoBuildFlags = [
+    "--no-default-features"
+    "--features=material"
+  ];
+
   cargoHash = "sha256-xaQ83WKXKSAFRSKzaTFnM2lklGLCJG+i7wa8a+KNR/I=";
 
   checkFlags = [
