From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.githubkit: 0.17.1 -> 0.18.0
Date: Mon, 14 Dec 2026 23:45:20 +0000
Message-ID: <602568.patch.6b884a7673da@nixpkgs.nixlore.dev>
In-Reply-To: <602568@nixpkgs.nixlore.dev>
References: <602568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602568/commits/6b884a7673da491d22065c5bd0100a5d462e4732
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 doc/release-notes/rl-2705.section.md               |  3 +++
 .../python-modules/githubkit/default.nix           | 14 +++++++-------
 2 files changed, 10 insertions(+), 7 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 0325004f6add..5ef0935c3185 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -62,6 +62,9 @@
 - `python3Packages.icalendar` 7.3.2 parses strings passed to `Component.from_ical()` as calendar data. To read a file, pass a `pathlib.Path` object.
   See the [upstream changelog](https://github.com/PyCalendar/icalendar/blob/v7.3.2/CHANGES.rst#731-2026-11-20).
 
+- `python3Packages.githubkit` has been updated to 0.18.0, which uses hishel v2. The `cache_strategy` option and the cache clients have changed.
+  See the [upstream migration guide](https://yanyongyu.github.io/githubkit/usage/getting-started/configuration/#cache_strategy).
+
 - `python3Packages.dmgbuild` has been updated from 1.6.7 to 2.0.0 and replaces `hdiutil` with `diskutil`, requiring macOS 14 or later.
   The default format changed from `UDBZ` to `ULFO`, `UDRW` is replaced by `RAW`, `compression_level` is ignored, and `license` is deprecated.
   See the [upstream release notes](https://github.com/dmgbuild/dmgbuild/releases/tag/v2.0.0) for all breaking changes.
diff --git a/pkgs/development/python-modules/githubkit/default.nix b/pkgs/development/python-modules/githubkit/default.nix
index 84f0b8762ccb..53c04a996c20 100644
--- a/pkgs/development/python-modules/githubkit/default.nix
+++ b/pkgs/development/python-modules/githubkit/default.nix
@@ -44,44 +44,44 @@ in
 
 buildPythonPackage (finalAttrs: {
   pname = "githubkit";
-  version = "0.17.1";
+  version = "0.18.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "yanyongyu";
     repo = "githubkit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5jL5nJK4hiq5Db4J5RZsMH7b0fGKFNOUJu2zKaHCyKI=";
+    hash = "sha256-eHwsVaA1B1KqM7lykVdQ4Z6Ue19ik3+SfU6QXdI/Yb4=";
   };
 
   passthru.schemas = {
     githubkit-schemas = mkGithubkitSchema {
       pname = "githubkit-schemas";
-      version = "26.11.5";
+      version = "26.12.12";
       inherit (finalAttrs) src;
     };
 
     githubkit-schemas-2022-11-28 = mkGithubkitSchema {
       pname = "githubkit-schemas-2022-11-28";
-      version = "26.11.5";
+      version = "26.12.12";
       inherit (finalAttrs) src;
     };
 
     githubkit-schemas-2026-03-10 = mkGithubkitSchema {
       pname = "githubkit-schemas-2026-03-10";
-      version = "26.11.5";
+      version = "26.12.12";
       inherit (finalAttrs) src;
     };
 
     githubkit-schemas-ghec-2022-11-28 = mkGithubkitSchema {
       pname = "githubkit-schemas-ghec-2022-11-28";
-      version = "26.11.5";
+      version = "26.12.12";
       inherit (finalAttrs) src;
     };
 
     githubkit-schemas-ghec-2026-03-10 = mkGithubkitSchema {
       pname = "githubkit-schemas-ghec-2026-03-10";
-      version = "26.11.5";
+      version = "26.12.12";
       inherit (finalAttrs) src;
     };
   };
