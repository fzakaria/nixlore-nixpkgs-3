From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/pkgs: document general-purpose update scripts
Date: Sat, 19 Dec 2026 07:15:26 +0000
Message-ID: <604552.patch.0c011369b31e@nixpkgs.nixlore.dev>
In-Reply-To: <604552@nixpkgs.nixlore.dev>
References: <604552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604552/commits/0c011369b31e27a2cae61290f8b64f98d1592df1
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
Assisted-by: Cursor (Claude Fable 5.2)
---
 pkgs/README.md | 121 ++++++++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 115 insertions(+), 6 deletions(-)

diff --git a/pkgs/README.md b/pkgs/README.md
index d3df20135db7..b77ee7731d3e 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -1111,23 +1111,132 @@ nix-update-script {
 
 #### `genericUpdater`
 
-Used to implement other updaters. `gitUpdater`, `directoryListingUpdater` and more are implemented via it.
+Updates the package version and source hash using a command that lists available versions.
+[`gitUpdater`](#gitupdater), [`directoryListingUpdater`](#directorylistingupdater) and [`httpTwoLevelsUpdater`](#httptwolevelsupdater) provide this command for common release formats.
+
+Use `genericUpdater` directly when you need a custom `versionLister`.
+For example, [`sudo`](by-name/su/sudo/package.nix) has versions such as `1.9.17p2` that `directoryListingUpdater` doesn't recognize.
+
+```nix
+{
+  lib,
+  stdenv,
+  curl,
+  genericUpdater,
+  writeShellScript,
+}:
+
+stdenv.mkDerivation {
+  # ...
+  passthru.updateScript = genericUpdater {
+    versionLister = writeShellScript "sudo-versionLister" ''
+      ${lib.getExe curl} -sL https://www.sudo.ws/dist | grep -Po 'href="sudo-\K[\w.]*(?=\.tar\.gz")'
+    '';
+  };
+}
+```
+
+The command must print one version per line.
+It can use the package name (`--pname`), attribute path (`--attr-path`) and log file (`--file`) passed to it.
+
+`genericUpdater` selects the highest matching version using `sort --version-sort`.
+All three updaters above accept the same optional filters.
+
+- `rev-prefix` and `rev-suffix` keep only matching versions and strip the prefix and suffix.
+  The remaining version must start with a digit.
+- `allowedVersions` and `ignoredVersions` use extended regular expressions to include or exclude versions.
+  For example, `allowedVersions = "^1\\.";` follows the `1.x` series.
+  Use `ignoredVersions = "-rc";` to skip release candidates such as `1.2.3-rc1`.
+- Set `odd-unstable = true;` to skip odd minor versions, such as `1.3.0`.
+- Set `patchlevel-unstable = true;` to skip patch versions of 90 or higher, such as `1.2.90`.
 
 #### `gitUpdater`
 
-Used to update `src` attributes to new Git tags, for fetchers like `fetchgit`, `fetchFromGitHub`, `fetchFromGitLab` and alike. Accepted arguments:
+Updates a package to the highest matching Git tag.
+It works with fetchers such as `fetchgit`, `fetchFromGitHub` and `fetchFromGitLab`.
 
-TODO...
+For tags such as `v1.2.3`, use `rev-prefix` to get the version `1.2.3`.
+
+```nix
+{ stdenv, gitUpdater }:
+
+stdenv.mkDerivation {
+  # ...
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+}
+```
+
+The updater looks for a Git repository at `src.meta.homepage`, falling back to `src.url`.
+If that URL points to a release archive, set `url` to the Git repository URL as in [`cmake`](by-name/cm/cmake/package.nix).
+Use the [version filters](#genericupdater) to skip prereleases or follow a release series.
 
 #### `unstableGitUpdater`
 
-Similar to `gitUpdater`, but updates the `rev` and `version` attribute per [Nixpkgs versioning conventions](#versioning) to the latest untagged revision.
+Tracks the latest commit on a Git branch.
+It updates `src.rev`, the source hash and `version` according to the [versioning conventions](#versioning).
 
-<!-- TODO: Describe `httpTwoLevelsUpdater`? -->
+```nix
+{ stdenv, unstableGitUpdater }:
+
+stdenv.mkDerivation {
+  # ...
+  passthru.updateScript = unstableGitUpdater { tagPrefix = "v"; };
+}
+```
+
+The updater follows the default branch of the repository at `src.gitRepoUrl`.
+Set `url` or `branch` to track another repository or branch.
+
+The updater uses `git describe` to find the nearest reachable tag.
+For example, `tagPrefix = "v";` strips the `v` from `v1.2.3`, giving a version such as `1.2.3-unstable-2025-01-01`.
+If no tag matches, the version starts with `0-unstable-`.
+
+- Use `tagFormat` to select tags with a `git describe --match` pattern such as `"v[0-9]*"`.
+- For more complex tags, use `tagConverter` instead of `tagPrefix`.
+  This command reads the tag from standard input and prints the version.
+- Set `hardcodeZeroVersion = true;` to ignore tags entirely.
 
 #### `directoryListingUpdater`
 
-TODO...
+Finds release archives linked from an HTML page.
+For a package named `foo`, it looks for links such as `foo-1.2.tar.gz` or `foo_1.2.zip`.
+
+```nix
+{ stdenv, directoryListingUpdater }:
+
+stdenv.mkDerivation {
+  # ...
+  passthru.updateScript = directoryListingUpdater { };
+}
+```
+
+The updater derives the listing URL from the parent directory of the first URL in `src.urls`.
+Set `url` to the listing page if the source uses `mirror://` or the listing is elsewhere.
+
+- Set `pname` if the archives use a different name than the package.
+- For archives such as `foo-v1.2.tar.gz`, set `rev-prefix = "v";`.
+- Use `extraRegex` to filter versions before applying the [version filters](#genericupdater).
+  This Python regular expression must match the entire version, including any prefix.
+
+#### `httpTwoLevelsUpdater`
+
+Finds release archives grouped in `major.minor` directories, such as `4.10/xfwm4-themes-4.10.0.tar.bz2`.
+By default, the updater starts two directories above the first URL in `src.urls`.
+
+For mirrored sources, set `url` to the page listing the version directories, as in [`xfwm4-themes`](by-name/xf/xfwm4-themes/package.nix).
+
+```nix
+{ stdenv, httpTwoLevelsUpdater }:
+
+stdenv.mkDerivation {
+  # ...
+  passthru.updateScript = httpTwoLevelsUpdater {
+    url = "https://archive.xfce.org/src/art/xfwm4-themes";
+  };
+}
+```
+
+This updater also accepts the [version filters](#genericupdater).
 
 #### `_experimental-update-script-combinators`
 
