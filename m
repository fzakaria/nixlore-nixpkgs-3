From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] doc: update release notes for build{Dart,Flutter}Application and chapter on dart
Date: Thu, 26 Nov 2026 14:41:26 +0000
Message-ID: <593662.patch.686bdfaca099@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/686bdfaca099f1be6978d64d3c025d0018a63078
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144126.t_LrUzNjf4GjBjBEJ1YG83j2U3sTER7w-o-M9wpfPlk@z>

---
 doc/languages-frameworks/dart.section.md | 2 +-
 doc/release-notes/rl-2705.section.md     | 3 +++
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/dart.section.md b/doc/languages-frameworks/dart.section.md
index 7c210ac1e4c6..464193623178 100644
--- a/doc/languages-frameworks/dart.section.md
+++ b/doc/languages-frameworks/dart.section.md
@@ -92,7 +92,7 @@ Run the following commands in the source directory to configure Dart appropriate
 Do not use `pub` after doing so; it will download the dependencies itself and overwrite these changes.
 
 ```bash
-cp --no-preserve=all "$pubspecLockFilePath" pubspec.lock
+printf "%s" "$pubspecLockFile" > pubspec.lock
 mkdir -p .dart_tool && cp --no-preserve=all "$packageConfig" .dart_tool/package_config.json
 ```
 
diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index a8dc2aa2a676..824474d9a0d7 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -24,6 +24,9 @@
 
   See the [upstream changelog](https://github.com/aws/NitroTPM-Tools/blob/v2.0.0/CHANGELOG.md) for details.
 
+- `buildDartApplication` and `buildFlutterApplication` now enable `strictDeps` and `structuredAttrs` by default.
+  The `extraWrapProgramArgs` argument now expects a list rather than a string.
+
 - `suitesparse` no longer builds GraphBLAS, LAGraph and Mongoose. Use `suitesparse-graphblas`, `suitesparse-lagraph` and `mongoose` instead.
 
 - `python3Packages.dmgbuild` has been updated from 1.6.7 to 2.0.0 and replaces `hdiutil` with `diskutil`, requiring macOS 14 or later.
