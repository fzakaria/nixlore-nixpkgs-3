From: "blokyk" <courvoisier.zoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dart: init dartUpdateScript
Date: Sun, 13 Dec 2026 01:53:11 +0000
Message-ID: <601634.patch.f55cdd1318ab@nixpkgs.nixlore.dev>
In-Reply-To: <601634@nixpkgs.nixlore.dev>
References: <601634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601634/commits/f55cdd1318ab0a639a5ee452ab80be7be0747ad0
X-GitHub-Login: blokyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add a new update script named `dartUpdateScript` for dart/flutter apps,
which runs a base updater (`nix-update-script` by default, but that can
be customised) and then automatically updates `pubspec.lock.json` and
`git-hashes.json`.

it does broadly what previous ad-hoc update scripts did (cf the next
commit): run an updater, get the updated source, generate a new
`pubspec.lock.json` (optionally creating a `pubspec.lock` with `pub get`
in case upstream doesn't ship it already), then fetch the necessary
hashes of git-based pub dependencies using `dart.fetchGitHashesScript`.

note that it explicitely fails if the application now requires git
hashes but git-hashes.json does not exist. this is because adding
`gitHashes = lib.importJSON ./git-hashes.json` to a package definition
is a not exactly trivial currently, so it's considered out of scope.
it will, however, continue happily if git-hashes.json is now empty when
it wasn't before, as it's basically harmless and allows future updates
to proceed smoothly. (additionaly, there are packages that specify
gitHashes directly inline in the package.nix, but that is also
non-trivial to modify correctly; in that scenario, the update is
still aborted, requiring human intervention that'll do it correctly.)

`buildDartApplication` was modified to set it as the default updater
for all dart applications.

also of note, this update script necessarily disables the `commit`
feature of the base updater (if it had one), since it modifies files
not touched by the base updater, and the `commit` protocol doesn't
allow specifying additional files to be staged.
---
 .../dart/build-dart-application/default.nix   |   2 +
 .../build-dart-application/update-script.nix  | 154 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   1 +
 3 files changed, 157 insertions(+)
 create mode 100644 pkgs/build-support/dart/build-dart-application/update-script.nix

diff --git a/pkgs/build-support/dart/build-dart-application/default.nix b/pkgs/build-support/dart/build-dart-application/default.nix
index c6b017584ebf..49500653a07a 100644
--- a/pkgs/build-support/dart/build-dart-application/default.nix
+++ b/pkgs/build-support/dart/build-dart-application/default.nix
@@ -12,6 +12,7 @@
   darwin,
   jq,
   yq,
+  dartUpdateScript,
 }:
 
 lib.extendMkDerivation {
@@ -247,6 +248,7 @@ lib.extendMkDerivation {
 
       passthru = {
         pubspecLock = pubspecLockData;
+        updateScript = dartUpdateScript { };
       }
       // (args.passthru or { });
 
diff --git a/pkgs/build-support/dart/build-dart-application/update-script.nix b/pkgs/build-support/dart/build-dart-application/update-script.nix
new file mode 100644
index 000000000000..6642fd13a7d0
--- /dev/null
+++ b/pkgs/build-support/dart/build-dart-application/update-script.nix
@@ -0,0 +1,154 @@
+{
+  lib,
+  _experimental-update-script-combinators,
+  nix-update-script,
+  dart,
+  nix,
+  writeShellApplication,
+  yq-go,
+}:
+
+/*
+  todo(blokyk): docstring
+  todo(blokyk): mention dartUpdateScript in manual
+*/
+
+{
+  root ? null,
+  attrPath ? null,
+  updater ? nix-update-script { inherit attrPath; },
+}:
+let
+  attrPathStr = if attrPath == null then "" else lib.concatMapStringsSep "." (s: ''"${s}"'') attrPath;
+
+  updateLockfiles = writeShellApplication {
+    name = "gen-pubspec-source.sh";
+    runtimeInputs = [
+      dart
+      nix
+      yq-go
+    ];
+    excludeShellChecks = [ "SC2016" ];
+
+    runtimeEnv = {
+      inherit attrPathStr;
+      root = lib.optionalString (root != null) (toString root);
+    };
+
+    text = ''
+      # either use the user-provided attribute path
+      attrPath="''${attrPathStr:-$UPDATE_NIX_ATTR_PATH}"
+
+      # if the user didn't provide a custom root, try to compute one from pkg.meta.position
+      if test -z "''${root:-}"; then
+        root="$(EDITOR="echo" nix edit --extra-experimental-features nix-command -f . "$attrPath")"
+        root="$(dirname "$root")" # 'nix edit' returns the path to the package.nix file, but we want the directory
+
+        if ! test -d "$root"; then
+          echo -e '\e[1;31mCouldn'"'"'t guess package.nix path from pname\e[22m, please explicitly set `root` when calling dartUpdateScript\e[0m' >&2
+          echo -e "\e[31mPath isn't a directory: '$root\e[0m'" >&2
+          exit 1
+        fi
+      fi
+
+      lockfile="$root/pubspec.lock.json"
+      gitHashes="$root/git-hashes.json"
+
+      # compare previous version to the updated one, to make sure we don't e.g.
+      # update pubspec.lock despite the version not changing
+      curr_version="$(nix-instantiate --raw --eval -E "(import ./. {}).$attrPath.version")"
+      if test "$UPDATE_NIX_OLD_VERSION" == "$curr_version"; then
+        echo -e '\e[2mVersion didn'"'"'t change, stopping here\e[0m' >&2
+        exit 0
+      fi
+
+      # get the srcOnly version of this package
+      src="$(
+        nix-build \
+          --expr "with import ./. {}; srcOnly $attrPath" \
+          --no-out-link
+      )"
+
+      # go to a working dir that *isn't* nixpkgs
+      tmp="$(mktemp -d)"
+      cd "$tmp"
+      trap 'rm -rf "$tmp"' EXIT
+
+      if ! test -f "$src/pubspec.lock"; then
+        # if the source doesn't ship a pubspec.lock, generate a fresh one
+        echo "recreating missing pubspec.lock" >&2
+        cp --no-preserve=all "$src/"*.yaml ./. >&2
+        dart pub get --no-example --no-precompile >&2
+      else
+        # otherwise, just reuse the one shipped with the source
+        cp "$src/pubspec.lock" ./. >&2
+      fi
+
+      # finally, serialize the lockfile to pubspec.lock.json, to be used by the nix packaging
+      yq eval --output-format=json --prettyPrint ./pubspec.lock 1>"$lockfile"
+
+      # for git-hashes.json, there are basically four different situations:
+      #   1. we had a git-hashes and we still need one
+      #        -> just update it and continue on silently
+      #
+      #   2. we had a git-hashes but we don't need one anymore
+      #        -> we can make it empty and it won't be a problem
+      #           (the maintainer can always delete it later, if
+      #           wanted, but it might be useful later)
+      #
+      #   3. we *don't* have a git-hashes and we don't need one
+      #        -> we just do nothing at all
+      #
+      #   4. we *don't* have a git-hashes but we need one
+      #        -> we need to emit an error and stop, so that the
+      #           maintainer creates one themselves (editing the
+      #           actual package.nix file to use git-hashes.json
+      #           is obviously out-of-scope)
+      #
+      # to detect which of these scenarios we're in, we generate a brand new
+      # git-hashes.json file (with a `.new` suffix), then if git-hashes.json
+      # didn't previously exist but the new file is non-empty (`{}` in reality),
+      # then we error out
+
+      echo "computing gitHashes.json" >&2
+
+      newGitHashes="$gitHashes.new"
+      ${dart.fetchGitHashesScript} --input "$lockfile" --output "$newGitHashes" >&2
+
+      if test -f "$gitHashes"; then
+        # scenario 1 or 2: git-hashes.json already exists, so replace its content
+        mv "$newGitHashes" "$gitHashes" >&2
+      else
+        # if the file is just `{}` (or `{\n}\n`)
+        if test "$(stat --format '%s' "$newGitHashes")" -le 4; then
+          # scenario 3: git-hashes.json doesn't exist, but we don't need one anyway
+          : # just do nothing
+        else
+          # scenario 4: git-hashes.json doesn't exist, but is needed for this version
+          echo -e '\e[1;31mAborting update because package needs a git-hashes.json file\e[22m with latest version, but it doesn'"'"'t have one\e[0m' >&2
+          echo -e '\e[1;34mHint\e[0m: If you maintain this package, please add `gitHashes = lib.importJSON ./git-hashes.json` to package.nix,' >&2
+          echo -e '      create git-hashes.json, and run the update script again (see the manual for how to do that)' >&2
+          exit 1
+        fi
+      fi
+    '';
+  };
+
+  inherit (_experimental-update-script-combinators) sequence normalize;
+in
+sequence [
+  (
+    (normalize updater)
+    // {
+      # suppress support for the commit "protocol" since we're going to modify
+      # other files and there's no way to tell the commit protocol that it
+      # should also include those files
+      supportedFeatures = [ ];
+    }
+  )
+  {
+    command = lib.getExe updateLockfiles;
+    supportedFeatures = [ ];
+    inherit attrPath;
+  }
+]
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eb1965470a80..8ecbe7166b39 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9731,6 +9731,7 @@ with pkgs;
   pub2nix = recurseIntoAttrs (callPackage ../build-support/dart/pub2nix { });
 
   buildDartApplication = callPackage ../build-support/dart/build-dart-application { };
+  dartUpdateScript = callPackage ../build-support/dart/build-dart-application/update-script.nix { };
 
   dartHooks = recurseIntoAttrs (callPackage ../build-support/dart/build-dart-application/hooks { });
 
