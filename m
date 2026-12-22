From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] navidrome-unwrapped: 0.65.0 -> 0.66.0
Date: Tue, 22 Dec 2026 23:11:54 +0000
Message-ID: <606195.patch.5dc124776e6a@nixpkgs.nixlore.dev>
In-Reply-To: <606195@nixpkgs.nixlore.dev>
References: <606195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606195/commits/5dc124776e6ae1ddc3c308e1da7f13788471fb28
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222231154.D2p0nbxloVonFScCGw3SGS_xPUDLxdBEzTgWTV3Ulug@z>

---
 doc/release-notes/rl-2705.section.md            | 2 ++
 pkgs/by-name/na/navidrome-unwrapped/package.nix | 7 ++++---
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 0325004f6add..671ca64f1520 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -59,6 +59,8 @@
 - The default Android NDK version has been raised to 30, and the default SDK version to 37.
   NDK 27 has been removed, as it is end‐of‐life.
 
+- `navidrome-unwrapped` 0.66.0 comes with a new database format that is incompatible with older versions of Navidrome. A full libary scan is required to get all fixes. See the [upstream release notes](https://github.com/navidrome/navidrome/releases/tag/v0.66.0) for more details.
+
 - `python3Packages.icalendar` 7.3.2 parses strings passed to `Component.from_ical()` as calendar data. To read a file, pass a `pathlib.Path` object.
   See the [upstream changelog](https://github.com/PyCalendar/icalendar/blob/v7.3.2/CHANGES.rst#731-2026-11-20).
 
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
