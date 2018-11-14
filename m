From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] release: do not cleanSource when evaluating in restrict-eval
Date: Wed, 14 Nov 2018 05:31:20 +0000
Message-ID: <50342.patch.b832c46afb4a@nixpkgs.nixlore.dev>
In-Reply-To: <50342@nixpkgs.nixlore.dev>
References: <50342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50342/commits/b832c46afb4ac93969a2a494a9f8a72affed1693
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current behavior, breaking restrict-eval=true, had been introduced
in 209f8b1acd4c855d223d93f02caf3ccf6cec7e32. See also [1].

This change uses a hack to identify whether we're evaluating in
restrict-eval, keeping the optimization when not and reverting to the
old behavior when evaluating in restrict-eval.

This should fix the issues that appeared at [2] and [3], that followed
the change making us actually use this `nixpkgs` argument for tests
since 83b27f60ceff23967e477c90bef8e78cc96d50a2 [4].

CC: @roberth

[1] https://github.com/NixOS/nixpkgs/commit/209f8b1acd4c#commitcomment-28419462

[2] https://github.com/NixOS/nixpkgs/pull/50233#issuecomment-438512807

[3] https://github.com/NixOS/nixpkgs/pull/50186

[4] https://github.com/NixOS/nixpkgs/pull/50233
---
 lib/default.nix            |  2 +-
 lib/sources.nix            | 12 ++++++++++++
 nixos/release-combined.nix |  2 +-
 nixos/release-small.nix    |  2 +-
 nixos/release.nix          |  4 +++-
 5 files changed, 18 insertions(+), 4 deletions(-)

diff --git a/lib/default.nix b/lib/default.nix
index d7a05fec8338..b07be9d5cb88 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -97,7 +97,7 @@ let
       appendToName mapDerivationAttrset lowPrio lowPrioSet hiPrio
       hiPrioSet;
     inherit (sources) pathType pathIsDirectory cleanSourceFilter
-      cleanSource sourceByRegex sourceFilesBySuffices
+      cleanSource cleanSourceForImport sourceByRegex sourceFilesBySuffices
       commitIdFromGitRepo cleanSourceWith pathHasContext
       canCleanSource;
     inherit (modules) evalModules closeModules unifyModuleSyntax
diff --git a/lib/sources.nix b/lib/sources.nix
index 1a9f3f7d1f34..dca78a11589c 100644
--- a/lib/sources.nix
+++ b/lib/sources.nix
@@ -32,6 +32,18 @@ rec {
   #          cleanSource ./.
   cleanSource = src: cleanSourceWith { filter = cleanSourceFilter; inherit src; };
 
+  # Cleans the source if not operating in restrict-eval. This will make
+  # it possible to import from the cleaned source.
+  #
+  # Example:
+  #          cleanSourceForImport ./..
+  cleanSourceForImport = src:
+    # This is using a very ugly hack to know whether we're evaluating in restrict-mode.
+    # Please don't do this at home.
+    if builtins.pathExists "/"
+    then cleanSource src
+    else src;
+
   # Like `builtins.filterSource`, except it will compose with itself,
   # allowing you to chain multiple calls together without any
   # intermediate copies being put in the nix store.
diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index a46f3d71cf50..e3af9477c58a 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -2,7 +2,7 @@
 # and nixos-14.04). The channel is updated every time the ‘tested’ job
 # succeeds, and all other jobs have finished (they may fail).
 
-{ nixpkgs ? { outPath = (import ../lib).cleanSource ./..; revCount = 654321; shortRev = "gfedcba"; }
+{ nixpkgs ? { outPath = (import ../lib).cleanSourceForImport ./..; revCount = 654321; shortRev = "gfedcba"; }
 , stableBranch ? false
 , supportedSystems ? [ "x86_64-linux" ]
 , limitedSupportedSystems ? [ "i686-linux" ]
diff --git a/nixos/release-small.nix b/nixos/release-small.nix
index 743ea7e7a2ea..a4c714ac0ac2 100644
--- a/nixos/release-small.nix
+++ b/nixos/release-small.nix
@@ -2,7 +2,7 @@
 # small subset of Nixpkgs, mostly useful for servers that need fast
 # security updates.
 
-{ nixpkgs ? { outPath = (import ../lib).cleanSource ./..; revCount = 654321; shortRev = "gfedcba"; }
+{ nixpkgs ? { outPath = (import ../lib).cleanSourceForImport ./..; revCount = 654321; shortRev = "gfedcba"; }
 , stableBranch ? false
 , supportedSystems ? [ "x86_64-linux" ] # no i686-linux
 }:
diff --git a/nixos/release.nix b/nixos/release.nix
index 013aa5a23608..fde5c98da482 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -1,6 +1,8 @@
 with import ../lib;
 
-{ nixpkgs ? { outPath = cleanSource ./..; revCount = 654321; shortRev = "gfedcba"; }
+# `revCount` and `shortRev` are placeholders, that should be filled
+# automatically for releases by passing the `nixpkgs` argument
+{ nixpkgs ? { outPath = cleanSourceForImport ./..; revCount = 654321; shortRev = "gfedcba"; }
 , stableBranch ? false
 , supportedSystems ? [ "x86_64-linux" "aarch64-linux" ]
 , configuration ? {}
