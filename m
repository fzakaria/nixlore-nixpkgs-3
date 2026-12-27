From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] navidrome-unwrapped: 0.65.0 -> 0.66.0
Date: Sun, 27 Dec 2026 01:53:43 +0000
Message-ID: <607849.patch.4c74b762fbd8@nixpkgs.nixlore.dev>
In-Reply-To: <607849@nixpkgs.nixlore.dev>
References: <607849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607849/commits/4c74b762fbd88f1fff40178acd2269a0045ac67a
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227015343.JtWu7VRtTDek6fSWF1odpnRtTaCfalvHWB6r23uK5NE@z>

(cherry picked from commit 5dc124776e6ae1ddc3c308e1da7f13788471fb28)
---
 doc/release-notes/rl-2611.section.md            | 2 ++
 pkgs/by-name/na/navidrome-unwrapped/package.nix | 7 ++++---
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index e99fd01dbfa8..da0bdf96f9e7 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -586,6 +586,8 @@
 
 - `navidrome`'s plugin infrastructure has significantly changed. `buildNavidromePlugin` is renamed to `buildNavidromeGoPlugin` to allow for other language types. Plugins must now be sourced from `pkgsCross.wasi32.navidromePlugins.<name>`.
 
+- `navidrome-unwrapped` 0.66.0 comes with a new database format that is incompatible with older versions of Navidrome. A full libary scan is required to get all fixes. See the [upstream release notes](https://github.com/navidrome/navidrome/releases/tag/v0.66.0) for more details.
+
 - `python3Packages.mcp` was updated to v2, which comes with some [breaking changes](https://py.sdk.modelcontextprotocol.io/whats-new/).
   You can also use `python3Packages.mcp_1`.
 
diff --git a/pkgs/by-name/na/navidrome-unwrapped/package.nix b/pkgs/by-name/na/navidrome-unwrapped/package.nix
index 644a0f68b146..6d2669da58c1 100644
--- a/pkgs/by-name/na/navidrome-unwrapped/package.nix
+++ b/pkgs/by-name/na/navidrome-unwrapped/package.nix
@@ -18,19 +18,19 @@
 
 buildGo127Module (finalAttrs: {
   pname = "navidrome";
-  version = "0.65.0";
+  version = "0.66.0";
 
   src = fetchFromGitHub {
     owner = "navidrome";
     repo = "navidrome";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-yJtIVKwZ9aqxjwWmSCtMQbbNggYgzHoS0xHY12PsR1M=";
+    hash = "sha256-dw7nFZeT6OXWJbQhZ2hAJzwdwHH84dXhrqXQHRN5XKE=";
   };
 
   strictDeps = true;
   __structuredAttrs = true;
 
-  vendorHash = "sha256-VtInoZcG4ehWW4/AcM7+4SDNxFCRPrQ8qrTfQOOFNEg=";
+  vendorHash = "sha256-3o7Lr3RBvEMZg7YwHobma0UhuZZ272s1taFwvxkTNGc=";
 
   npmRoot = "ui";
 
@@ -59,6 +59,7 @@ buildGo127Module (finalAttrs: {
   excludedPackages = [
     "plugins"
     "tools/ctxvariant"
+    "tools/sqltext"
   ];
 
   ldflags = [
