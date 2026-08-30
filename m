From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/20] gradle: set to gradle_9
Date: Sun, 30 Aug 2026 20:45:39 +0000
Message-ID: <558158.patch.0d1a8adebd07@nixpkgs.nixlore.dev>
In-Reply-To: <558158@nixpkgs.nixlore.dev>
References: <558158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558158/commits/0d1a8adebd07efbaaa668ac103fd7b8756ec613c
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2705.section.md                     | 2 ++
 pkgs/development/tools/build-managers/gradle/default.nix | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index f15fe0add983..a876fa66c906 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -95,6 +95,8 @@
 
 - `lib.getExe drv` no longer falls back to `drv.pname` when `drv.meta.mainProgram` is unset, `mainProgram` is now required.
 
+- `gradle` has been upgraded to Gradle 9, which has breaking changes. See [upstream's migration guide](https://docs.gradle.org/current/userguide/upgrading_major_version_9.html) for details.
+
 ### Deprecations {#sec-nixpkgs-release-27.05-lib-deprecations}
 
 - Create the first release note entry in this section!
diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
index 2e6877f95fc8..5fc80e73cd07 100644
--- a/pkgs/development/tools/build-managers/gradle/default.nix
+++ b/pkgs/development/tools/build-managers/gradle/default.nix
@@ -427,5 +427,5 @@ rec {
   };
 
   # Default version of Gradle in nixpkgs.
-  gradle = gradle_8;
+  gradle = gradle_9;
 }
