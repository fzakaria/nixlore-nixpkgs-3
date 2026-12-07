From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git{Minimal,,SVN,Full}{2,3}: init at 2.56.1
Date: Mon, 07 Dec 2026 17:40:13 +0000
Message-ID: <598842.patch.6e0c23731b4e@nixpkgs.nixlore.dev>
In-Reply-To: <598842@nixpkgs.nixlore.dev>
References: <598842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598842/commits/6e0c23731b4ec2afe8adcaa4caa7429b229f053d
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- git*2 packages are pinned to Git v2, with an assertion to ensure that
  doesn't accidentally change when we bump to Git v3.
- git*3 packages will move to Git v3 when it's available, as with the
  regular Git packages, and in the meantime provide Git v2 with breaking
  changes enabled.
---
 doc/release-notes/rl-2705.section.md    | 4 ++++
 pkgs/by-name/gi/git2/package.nix        | 5 +++++
 pkgs/by-name/gi/git3/package.nix        | 6 ++++++
 pkgs/by-name/gi/gitFull2/package.nix    | 5 +++++
 pkgs/by-name/gi/gitFull3/package.nix    | 6 ++++++
 pkgs/by-name/gi/gitMinimal2/package.nix | 6 ++++++
 pkgs/by-name/gi/gitMinimal3/package.nix | 6 ++++++
 pkgs/by-name/gi/gitSVN2/package.nix     | 5 +++++
 pkgs/by-name/gi/gitSVN3/package.nix     | 6 ++++++
 9 files changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/gi/git2/package.nix
 create mode 100644 pkgs/by-name/gi/git3/package.nix
 create mode 100644 pkgs/by-name/gi/gitFull2/package.nix
 create mode 100644 pkgs/by-name/gi/gitFull3/package.nix
 create mode 100644 pkgs/by-name/gi/gitMinimal2/package.nix
 create mode 100644 pkgs/by-name/gi/gitMinimal3/package.nix
 create mode 100644 pkgs/by-name/gi/gitSVN2/package.nix
 create mode 100644 pkgs/by-name/gi/gitSVN3/package.nix

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 5592ab3217dc..7a114daa5922 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -43,6 +43,10 @@
 
 - `godot-mono` now supports using a dotnet version other than the one it was built with. To do so, override `useDotnetFromEnv` to `true` in the package and add your desired dotnet version (or versions using `dotnetCorePackages.combinePackages`) to your build time environment, e.g. in `stdenv.mkDerivation`'s `nativeBuildInputs`.
 
+- Git v3.0 is expected to be released in the first half of 2027, and has several breaking changes.  To allow users to avoid these breaking changes, new packages `git2`, `gitMinimal2`, `gitSVN2` and `gitFull2` have been added, and will continue to refer to versions of Git without these changes after the unversioned Git packages move to Git v3.
+
+  Conversely, if you want to test with the breaking changes now, you can use `git3`, `gitMinimal3`, `gitSVN3` and `gitFull3`.  For now, these build Git v2, but with breaking changes enabled.
+
 ## Nixpkgs Library {#sec-nixpkgs-release-27.05-lib}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/pkgs/by-name/gi/git2/package.nix b/pkgs/by-name/gi/git2/package.nix
new file mode 100644
index 000000000000..b27b8c205eef
--- /dev/null
+++ b/pkgs/by-name/gi/git2/package.nix
@@ -0,0 +1,5 @@
+# Don't use pkgs/top-level/aliases.nix as we do want to be able to pin Git v2
+# within Nixpkgs.
+{ lib, git, ... }@args:
+assert lib.assertMsg (lib.versionOlder git.version "3") "git2 should be pinned to git v2";
+git.override (removeAttrs args [ "git" ])
diff --git a/pkgs/by-name/gi/git3/package.nix b/pkgs/by-name/gi/git3/package.nix
new file mode 100644
index 000000000000..fb0e9f2bc2da
--- /dev/null
+++ b/pkgs/by-name/gi/git3/package.nix
@@ -0,0 +1,6 @@
+# While we're waiting for the real Git v3 to be released, this provides access
+# to the breaking changes it's expected to introduce.
+{ lib, git, ... }@args:
+assert lib.assertMsg (lib.versionOlder git.version "3")
+  "git3 packaging needs updating to use the real Git v3";
+git.override ({ withBreakingChanges = true; } // removeAttrs args [ "git" ])
diff --git a/pkgs/by-name/gi/gitFull2/package.nix b/pkgs/by-name/gi/gitFull2/package.nix
new file mode 100644
index 000000000000..d6c6087d5961
--- /dev/null
+++ b/pkgs/by-name/gi/gitFull2/package.nix
@@ -0,0 +1,5 @@
+# Don't use pkgs/top-level/aliases.nix as we do want to be able to pin Git v2
+# within Nixpkgs.
+{ lib, gitFull, ... }@args:
+assert lib.assertMsg (lib.versionOlder gitFull.version "3") "gitFull2 should be pinned to Git v2";
+gitFull.override (removeAttrs args [ "gitFull" ])
diff --git a/pkgs/by-name/gi/gitFull3/package.nix b/pkgs/by-name/gi/gitFull3/package.nix
new file mode 100644
index 000000000000..9dd969bac642
--- /dev/null
+++ b/pkgs/by-name/gi/gitFull3/package.nix
@@ -0,0 +1,6 @@
+# While we're waiting for the real Git v3 to be released, this provides access
+# to the breaking changes it's expected to introduce.
+{ lib, gitFull, ... }@args:
+assert lib.assertMsg (lib.versionOlder gitFull.version "3")
+  "gitFull3 packaging needs updating to use the real Git v3";
+gitFull.override ({ withBreakingChanges = true; } // removeAttrs args [ "gitFull" ])
diff --git a/pkgs/by-name/gi/gitMinimal2/package.nix b/pkgs/by-name/gi/gitMinimal2/package.nix
new file mode 100644
index 000000000000..f5230c356782
--- /dev/null
+++ b/pkgs/by-name/gi/gitMinimal2/package.nix
@@ -0,0 +1,6 @@
+# Don't use pkgs/top-level/aliases.nix as we do want to be able to pin Git v2
+# within Nixpkgs.
+{ lib, gitMinimal, ... }@args:
+assert lib.assertMsg (lib.versionOlder gitMinimal.version "3")
+  "gitMinimal2 should be pinned to Git v2";
+gitMinimal.override (removeAttrs args [ "gitMinimal" ])
diff --git a/pkgs/by-name/gi/gitMinimal3/package.nix b/pkgs/by-name/gi/gitMinimal3/package.nix
new file mode 100644
index 000000000000..805c924e4484
--- /dev/null
+++ b/pkgs/by-name/gi/gitMinimal3/package.nix
@@ -0,0 +1,6 @@
+# While we're waiting for the real Git v3 to be released, this provides access
+# to the breaking changes it's expected to introduce.
+{ lib, gitMinimal, ... }@args:
+assert lib.assertMsg (lib.versionOlder gitMinimal.version "3")
+  "gitMinimal3 packaging needs updating to use the real Git v3";
+gitMinimal.override ({ withBreakingChanges = true; } // removeAttrs args [ "gitMinimal" ])
diff --git a/pkgs/by-name/gi/gitSVN2/package.nix b/pkgs/by-name/gi/gitSVN2/package.nix
new file mode 100644
index 000000000000..ede7616a893e
--- /dev/null
+++ b/pkgs/by-name/gi/gitSVN2/package.nix
@@ -0,0 +1,5 @@
+# Don't use pkgs/top-level/aliases.nix as we do want to be able to pin Git v2
+# within Nixpkgs.
+{ lib, gitSVN, ... }@args:
+assert lib.assertMsg (lib.versionOlder gitSVN.version "3") "gitSVN2 should be pinned to Git v2";
+gitSVN.override (removeAttrs args [ "gitSVN" ])
diff --git a/pkgs/by-name/gi/gitSVN3/package.nix b/pkgs/by-name/gi/gitSVN3/package.nix
new file mode 100644
index 000000000000..a99cb778ad69
--- /dev/null
+++ b/pkgs/by-name/gi/gitSVN3/package.nix
@@ -0,0 +1,6 @@
+# While we're waiting for the real Git v3 to be released, this provides access
+# to the breaking changes it's expected to introduce.
+{ lib, gitSVN, ... }@args:
+assert lib.assertMsg (lib.versionOlder gitSVN.version "3")
+  "gitSVN3 packaging needs updating to use the real Git v3";
+gitSVN.override ({ withBreakingChanges = true; } // removeAttrs args [ "gitSVN" ])
