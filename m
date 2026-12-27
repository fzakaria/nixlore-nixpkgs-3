From: "swsammy" <g.0gn15@passmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchgit, nix-prefetch-git: add SHA-256 Git repository support
Date: Sun, 27 Dec 2026 00:37:47 +0000
Message-ID: <607830.patch.4b3989a61960@nixpkgs.nixlore.dev>
In-Reply-To: <607830@nixpkgs.nixlore.dev>
References: <607830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607830/commits/4b3989a619605a0598ac6902c89d1c24c6ce8a2a
X-GitHub-Login: swsammy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #584087
Resolves #589545
Assisted-by: Antigravity (Gemini 4 Neon)
Assisted-by: Claude Code (Claude Fable 5.2)
---
 doc/build-helpers/fetchers.chapter.md        |  13 +-
 doc/release-notes/rl-2705.section.md         |   2 +
 pkgs/build-support/fetchgit/builder.sh       |   1 +
 pkgs/build-support/fetchgit/default.nix      |  17 ++
 pkgs/build-support/fetchgit/nix-prefetch-git | 120 ++++++++-
 pkgs/build-support/fetchgit/tests.nix        | 249 +++++++++++++++++++
 6 files changed, 389 insertions(+), 13 deletions(-)

diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
index cfe0ce83105c..ea68a0e63e13 100644
--- a/doc/build-helpers/fetchers.chapter.md
+++ b/doc/build-helpers/fetchers.chapter.md
@@ -768,7 +768,7 @@ Used with Subversion. Expects `url` to a Subversion directory, `rev`, and `hash`
 
 ## `fetchgit` {#fetchgit}
 
-Used with Git. Expects `url` to a Git repo, `rev` or `tag`, and `hash`. `rev` in this case can be the full git commit id (SHA1 hash), or use `tag` for a tag name like `refs/tags/v1.0`.
+Used with Git. Expects `url` to a Git repo, `rev` or `tag`, and `hash`. `rev` in this case can be the full git commit id (SHA-1 or SHA-256 hash), or use `tag` for a tag name like `refs/tags/v1.0`.
 
 If you want to fetch a tag you should pass the `tag` parameter instead of `rev` which has the same effect as setting `rev = "refs/tags"/${version}"`.
 This is safer than just setting `rev = version` w.r.t. possible branch and tag name conflicts.
@@ -822,14 +822,21 @@ Additionally, the following optional arguments can be given:
 
   If you need to run `git` commands or otherwise access data in `.git` directories, prefer to do so using the `postCheckout` hook, which runs before these directories are deleted.
 
+  Preserving `.git` is not supported for SHA-256 repositories (`leaveDotGit = true` will fail).
+
 *`deepClone`* (Boolean)
 
 : Clone the entire repository as opposed to just creating a shallow clone.
-  This implies `leaveDotGit`.
+  This implies `leaveDotGit` (for SHA-256 repositories, set `leaveDotGit = false` explicitly).
 
 *`fetchTags`* (Boolean)
 
-: Whether to fetch all tags from the remote repository. This is useful when the build process needs to run `git describe` or other commands that require tag information to be available. This parameter implies `leaveDotGit`, as tags are stored in the `.git` directory.
+: Whether to fetch all tags from the remote repository. This is useful when the build process needs to run `git describe` or other commands that require tag information to be available. This parameter implies `leaveDotGit`, as tags are stored in the `.git` directory (for SHA-256 repositories, set `leaveDotGit = false` explicitly and run `git` commands in `postCheckout`).
+
+*`objectFormat`* (String or null)
+
+: Object format (hash algorithm) of the Git repository: `"sha1"` or `"sha256"`.
+  Defaults to `null`, which derives the format from a full-length 40- or 64-character lowercase hexadecimal `rev` and otherwise detects it from the remote repository.
 
 *`sparseCheckout`* (List of String)
 
diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index d4a5b9606d4c..ebb57b189bb0 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -118,6 +118,8 @@
 
 - `opsdroid`'s optional dependencies for connectors, databases and parsers have been moved to `optional-dependencies`
 
+- `fetchgit` and `nix-prefetch-git` now support SHA-256 Git repositories, accept an explicit `objectFormat` / `--object-format` option (`"sha1"` or `"sha256"`), and always pass `--object-format` to `git init`. `leaveDotGit = true` is not supported on non-SHA-1 repositories.
+
 - `godot-mono` now supports using a dotnet version other than the one it was built with. To do so, override `useDotnetFromEnv` to `true` in the package and add your desired dotnet version (or versions using `dotnetCorePackages.combinePackages`) to your build time environment, e.g. in `stdenv.mkDerivation`'s `nativeBuildInputs`.
 
 ## Nixpkgs Library {#sec-nixpkgs-release-27.05-lib}
diff --git a/pkgs/build-support/fetchgit/builder.sh b/pkgs/build-support/fetchgit/builder.sh
index b4c2f67830b1..276a910080d3 100644
--- a/pkgs/build-support/fetchgit/builder.sh
+++ b/pkgs/build-support/fetchgit/builder.sh
@@ -24,6 +24,7 @@ $SHELL $fetcher --builder --url "$url" --out "$out" --rev "$rev" --name "$name"
   ${sparseCheckoutText:+--sparse-checkout "$sparseCheckoutText"} \
   ${nonConeMode:+--non-cone-mode} \
   ${branchName:+--branch-name "$branchName"} \
+  ${objectFormat:+--object-format "$objectFormat"} \
   ${rootDir:+--root-dir "$rootDir"}
 
 runHook postFetch
diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
index d3cfa441c50c..e9ba32b854a9 100644
--- a/pkgs/build-support/fetchgit/default.nix
+++ b/pkgs/build-support/fetchgit/default.nix
@@ -105,6 +105,10 @@ lib.makeOverridable (
           rootDir ? "",
           # GIT_CONFIG_GLOBAL (as a file)
           gitConfigFile ? config.gitConfigFile,
+          # Object format (hash algorithm) of the repository: "sha1" or "sha256".
+          # When null, defaults to the format matching a full-length commit hash `rev`,
+          # or else is detected from the remote repository when fetching.
+          objectFormat ? null,
           # Additional stdenvNoCC.mkDerivation arguments.
           # It is typically for derived fetchers to pass down additional arguments,
           # and the specified arguments have lower precedence than other mkDerivation arguments.
@@ -210,6 +214,19 @@ lib.makeOverridable (
             else
               deepClone || fetchTags;
           nonConeMode = lib.defaultTo (finalAttrs.rootDir != "") nonConeMode;
+          objectFormat =
+            if objectFormat != null then
+              assert lib.assertOneOf "fetchgit's objectFormat" objectFormat [
+                "sha1"
+                "sha256"
+              ];
+              objectFormat
+            else if lib.match "[0-9a-f]{40}" finalAttrs.rev != null then
+              "sha1"
+            else if lib.match "[0-9a-f]{64}" finalAttrs.rev != null then
+              "sha256"
+            else
+              null;
           inherit tag;
           revCustom = rev;
           rev = getRevWithTag {
diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
index 5091980cda8d..de8ea303e753 100755
--- a/pkgs/build-support/fetchgit/nix-prefetch-git
+++ b/pkgs/build-support/fetchgit/nix-prefetch-git
@@ -13,6 +13,7 @@ fetchLFS=
 builder=
 fetchTags=
 branchName=$NIX_PREFETCH_GIT_BRANCH_NAME
+unset objectFormat
 
 # ENV params
 out=${out:-}
@@ -46,10 +47,11 @@ usage(){
 Options:
       --out path      Path where the output would be stored.
       --url url       Any url understood by 'git clone'.
-      --rev ref       Any sha1 or references (such as refs/heads/master)
+      --rev ref       Any commit hash or reference (such as refs/heads/master)
       --hash h        Expected hash.
       --name n        Symbolic store path name to use for the result (default: based on URL)
       --branch-name   Branch name to check out into
+      --object-format format  Object format (hash algorithm) of the repository, 'sha1' or 'sha256' (default: detect from the revision or the remote).
       --sparse-checkout Only fetch and checkout part of the repository.
       --non-cone-mode Use non-cone mode for sparse checkouts.
       --deepClone     Clone the entire repository.
@@ -82,6 +84,7 @@ for arg; do
             --hash) argfun=set_hashType;;
             --name) argfun=set_symbolicName;;
             --branch-name) argfun=set_branchName;;
+            --object-format) argfun=set_objectFormat;;
             --deepClone) deepClone=true;;
             --sparse-checkout) argfun=set_sparseCheckout;;
             --non-cone-mode) nonConeMode=true;;
@@ -116,24 +119,108 @@ for arg; do
     fi
 done
 
-if test -z "$url"; then
+if test -z "$url" || test -n "$argfun"; then
     usage
 fi
 
-init_remote(){
+if [[ -v objectFormat ]]; then
+    case "$objectFormat" in
+        sha1|sha256) ;;
+        *)
+            echo "nix-prefetch-git: unsupported object format '$objectFormat' (expected 'sha1' or 'sha256')" >&2
+            exit 1
+            ;;
+    esac
+fi
+
+# Print the object format (hash algorithm) of the remote repository.
+#
+# Git can only fetch into a repository with the same object format as the
+# remote, and the format `git init` uses by default depends on the Git version
+# (and GIT_DEFAULT_HASH).
+detect_object_format(){
     local url=$1
-    clean_git init --initial-branch=master
-    clean_git remote add origin "$url"
-    if [ -n "$sparseCheckout" ]; then
-        git config remote.origin.partialclonefilter "blob:none"
-        echo "$sparseCheckout" | git sparse-checkout set --stdin ${nonConeMode:+--no-cone}
+    local hash=$2
+    local ref=$3
+
+    # A full-length object name gives the object format without querying the remote.
+    case ${#hash} in
+        40) echo sha1; return;;
+        64) echo sha256; return;;
+    esac
+
+    # Otherwise, inspect the length of an object ID advertised by the remote.
+    # Address the remote as `origin` via `-c remote.origin.url=...` so any
+    # `remote.origin.*` settings (e.g. proxy, uploadpack) in GIT_CONFIG_GLOBAL
+    # apply during detection just as they do during `git fetch`.
+    # Block upward repository discovery via GIT_CEILING_DIRECTORIES so an
+    # enclosing Git checkout (e.g. when TMPDIR or --out lies inside one) cannot
+    # supply a different `remote.origin.url` ahead of `-c`.
+    # Narrow the query to the requested ref namespace and pattern when known to
+    # limit advertised refs on large remotes.
+    local ceilingDir
+    ceilingDir=$(dirname "$(pwd -P)")
+    local -a lsRemoteCmd=(git -c "remote.origin.url=$url" ls-remote)
+    local -a lsRemoteArgs=()
+    case "$ref" in
+        refs/tags/*) lsRemoteArgs=(--tags -- origin "$ref");;
+        refs/heads/*) lsRemoteArgs=(--branches -- origin "$ref");;
+        ?*) lsRemoteArgs=(-- origin "$ref");;
+    esac
+
+    # Read only the first line via process substitution rather than piping to
+    # `head -n1` or `sed ... q`, which kills `git ls-remote` with SIGPIPE and
+    # fails the script under `set -e -o pipefail`.
+    local oid=
+    local rc=0
+    if [[ ${#lsRemoteArgs[@]} -gt 0 ]]; then
+        read -r oid _ < <(GIT_CEILING_DIRECTORIES="$ceilingDir" "${lsRemoteCmd[@]}" "${lsRemoteArgs[@]}") || true
+        if [[ -z "$oid" ]]; then
+            # Only retry unfiltered if the remote answered cleanly with no matching ref.
+            wait "$!" || rc=$?
+            if [[ "$rc" -eq 0 ]]; then
+                read -r oid _ < <(GIT_CEILING_DIRECTORIES="$ceilingDir" "${lsRemoteCmd[@]}" -- origin) || true
+            fi
+        fi
+    else
+        read -r oid _ < <(GIT_CEILING_DIRECTORIES="$ceilingDir" "${lsRemoteCmd[@]}" -- origin) || true
     fi
+
+    if [[ "$oid" =~ ^[0-9a-f]{40}$ ]]; then
+        echo sha1
+    elif [[ "$oid" =~ ^[0-9a-f]{64}$ ]]; then
+        echo sha256
+    else
+        echo "Unable to determine the object format of $url." >&2
+        return 1
+    fi
+}
+
+init_remote(){
+    local url=$1
+    local hash=$2
+    local ref=$3
+    # Configure proxies first so detect_object_format honors them.
     ( [ -n "$http_proxy" ] && clean_git config --global http.proxy "$http_proxy" ) || true
     local proxy_pairs i
     read -a proxy_pairs <<< "${FETCHGIT_HTTP_PROXIES:-}"
     for ((i = 1; i < ${#proxy_pairs[@]}; i += 2)); do
         clean_git config --global "http.${proxy_pairs[$i - 1]}.proxy" "${proxy_pairs[$i]}"
     done
+    local repoObjectFormat
+    if [[ -v objectFormat ]]; then
+        repoObjectFormat=$objectFormat
+    else
+        repoObjectFormat=$(detect_object_format "$url" "$hash" "$ref")
+    fi
+    # Always pass --object-format explicitly: the default differs between Git
+    # versions and can be overridden by GIT_DEFAULT_HASH.
+    clean_git init --initial-branch=master --object-format="$repoObjectFormat"
+    clean_git remote add origin "$url"
+    if [ -n "$sparseCheckout" ]; then
+        git config remote.origin.partialclonefilter "blob:none"
+        echo "$sparseCheckout" | git sparse-checkout set --stdin ${nonConeMode:+--no-cone}
+    fi
 }
 
 # Return the reference of an hash if it exists on the remote repository.
@@ -171,7 +258,7 @@ url_to_name(){
     fi
 }
 
-# Fetch and checkout the right sha1
+# Fetch and checkout the right commit
 checkout_hash(){
     local hash="$1"
     local ref="$2"
@@ -292,7 +379,7 @@ clone(){
     cd "$dir"
 
     # Initialize the repository.
-    init_remote "$url"
+    init_remote "$url" "$hash" "$ref"
 
     # Download data from the repository.
     checkout_ref "$hash" "$ref" ||
@@ -335,6 +422,19 @@ make_deterministic_repo(){
     (
     cd "$repo"
 
+    # Detect and fail if the repo doesn't use SHA-1 object names: removing
+    # `.git/config` below drops `extensions.objectformat`, leaving the
+    # repository unreadable. Check this before the reftable guard so Git v3
+    # SHA-256+reftable repos immediately report the unrecoverable format issue
+    # instead of suggesting `GIT_DEFAULT_REF_FORMAT=files`.
+    local object_format
+    object_format=$(git rev-parse --show-object-format)
+    if [[ "$object_format" != sha1 ]]; then
+        echo "cannot make a $object_format-based Git repository deterministic" >&2
+        echo 'instruct `fetchgit` (`leaveDotGit = false`) or `nix-prefetch-git` not to preserve .git' >&2
+        exit 65 # EX_DATAERR
+    fi
+
     # Detect and fail if the repo uses reftables, as this function doesn't
     # (yet) make those deterministic.
     if [[ -e .git/reftable ]]; then
diff --git a/pkgs/build-support/fetchgit/tests.nix b/pkgs/build-support/fetchgit/tests.nix
index 375a9fe5d61f..33810eb67f2e 100644
--- a/pkgs/build-support/fetchgit/tests.nix
+++ b/pkgs/build-support/fetchgit/tests.nix
@@ -4,12 +4,94 @@
   testers,
   fetchgit,
   nix-prefetch-git,
+  gitMinimal,
   jq,
   cacert,
   nix,
   closureInfo,
   ...
 }:
+let
+  localRepoRevs = {
+    sha1 = "4bc6989049dc83b5b655480434f3b5c37ee037e0";
+    sha256 = "5eb1035777ee37d963eaed36b6089f5d66f9da53fe0c3b029384c75824c83cbc";
+  };
+
+  # Hermetic Git repositories for offline testing, one set per object format:
+  #   <format>/super.git  branch `main`, tags `v1` and `v1-annotated`, submodule `sub` (`../sub.git`)
+  #   <format>/sub.git
+  # Commits are deterministic and working-tree contents are identical across object formats.
+  localRepos =
+    runCommand "fetchgit-test-repos"
+      {
+        nativeBuildInputs = [ gitMinimal ];
+        env = {
+          GIT_AUTHOR_NAME = "Nixpkgs";
+          GIT_AUTHOR_EMAIL = "nixpkgs@localhost";
+          GIT_AUTHOR_DATE = "2000-01-01T00:00:00Z";
+          GIT_COMMITTER_NAME = "Nixpkgs";
+          GIT_COMMITTER_EMAIL = "nixpkgs@localhost";
+          GIT_COMMITTER_DATE = "2000-01-01T00:00:00Z";
+          GIT_CONFIG_GLOBAL = "/dev/null";
+          GIT_CONFIG_NOSYSTEM = "1";
+        };
+        expectedRevs = lib.mapAttrsToList (format: rev: "${format}=${rev}") localRepoRevs;
+      }
+      ''
+        for format in sha1 sha256; do
+          mkdir -p "$out/$format"
+
+          git init --quiet --object-format="$format" --initial-branch=main sub
+          echo "submodule" > sub/submodule-file
+          git -C sub add submodule-file
+          git -C sub commit --quiet -m "Initial commit"
+          git clone --quiet --bare sub "$out/$format/sub.git"
+
+          git init --quiet --object-format="$format" --initial-branch=main super
+          echo "superproject" > super/file
+          mkdir super/dir
+          echo "subdirectory" > super/dir/file
+          printf '[submodule "sub"]\n\tpath = sub\n\turl = ../sub.git\n' > super/.gitmodules
+          git -C super add file dir/file .gitmodules
+          git -C super update-index --add --cacheinfo "160000,$(git -C sub rev-parse HEAD),sub"
+          git -C super commit --quiet -m "Initial commit"
+          git -C super tag v1
+          git -C super tag --annotate -m "Version 1" v1-annotated
+          git clone --quiet --bare super "$out/$format/super.git"
+
+          git -C super rev-parse HEAD > "$out/$format/rev"
+          rm -rf sub super
+        done
+
+        for expectedRev in $expectedRevs; do
+          format=''${expectedRev%%=*}
+          if [[ "$(< "$out/$format/rev")" != "''${expectedRev#*=}" ]]; then
+            echo "unexpected $format revision $(< "$out/$format/rev"), update \`localRepoRevs\` in tests.nix" >&2
+            exit 1
+          fi
+        done
+      '';
+
+  localGitConfig = lib.toFile "gitconfig" (
+    lib.generators.toGitINI {
+      # Fetching submodules over the file transport is disabled by default.
+      protocol.file.allow = "always";
+      # Store-owned fixture repos may not be owned by the build user.
+      safe.directory = "*";
+    }
+  );
+
+  fetchLocal =
+    format: args:
+    testers.invalidateFetcherByDrvHash fetchgit (
+      {
+        url = "file://${localRepos}/${format}/super.git";
+        gitConfigFile = localGitConfig;
+        hash = "sha256-BSDzGy4pf5vLCJzI1Cp6qxKaR3F/93XiKbVVS5/HJJo=";
+      }
+      // args
+    );
+in
 {
   simple = testers.invalidateFetcherByDrvHash fetchgit {
     name = "simple-nix-source";
@@ -349,4 +431,171 @@
       }
     );
   };
+
+  sha1-rev = fetchLocal "sha1" {
+    name = "sha1-rev-source";
+    rev = localRepoRevs.sha1;
+  };
+
+  sha256-rev = fetchLocal "sha256" {
+    name = "sha256-rev-source";
+    rev = localRepoRevs.sha256;
+  };
+
+  sha256-tag = fetchLocal "sha256" {
+    name = "sha256-tag-source";
+    tag = "v1";
+  };
+
+  sha256-annotated-tag-in-rev = fetchLocal "sha256" {
+    name = "sha256-annotated-tag-in-rev-source";
+    rev = "v1-annotated";
+  };
+
+  sha256-branch = fetchLocal "sha256" {
+    name = "sha256-branch-source";
+    rev = "refs/heads/main";
+  };
+
+  sha256-deep = fetchLocal "sha256" {
+    name = "sha256-deep-source";
+    rev = localRepoRevs.sha256;
+    deepClone = true;
+    leaveDotGit = false;
+  };
+
+  # Git v3 defaults new repositories to SHA-256; ensure SHA-1 repos still fetch cleanly.
+  sha1-rev-default-hash-sha256 = fetchLocal "sha1" {
+    name = "sha1-rev-default-hash-sha256-source";
+    rev = localRepoRevs.sha1;
+    preFetch = "export GIT_DEFAULT_HASH=sha256";
+  };
+
+  sha1-tag-default-hash-sha256 = fetchLocal "sha1" {
+    name = "sha1-tag-default-hash-sha256-source";
+    tag = "v1";
+    preFetch = "export GIT_DEFAULT_HASH=sha256";
+  };
+
+  sha256-object-format = fetchLocal "sha256" {
+    name = "sha256-object-format-source";
+    # An abbreviated SHA-256 commit hash of the same length as a SHA-1 commit hash.
+    rev = lib.substring 0 40 localRepoRevs.sha256;
+    objectFormat = "sha256";
+  };
+
+  prefetch-git-object-format =
+    runCommand "nix-prefetch-git-object-format"
+      {
+        nativeBuildInputs = [
+          nix-prefetch-git
+          nix
+          jq
+        ];
+        env.GIT_CONFIG_GLOBAL = localGitConfig;
+        repos = localRepos;
+      }
+      ''
+        export NIX_REMOTE="local?root=$(mktemp -d)"
+        prefetch() { nix-prefetch-git --no-add-path --quiet --fetch-submodules "$@"; }
+
+        # Output hash must depend on neither the repo's object format nor Git's default hash.
+        for format in sha1 sha256; do
+          expectedRev=$(< "$repos/$format/rev")
+          for defaultHash in sha1 sha256; do
+            for rev in "$expectedRev" refs/tags/v1 v1-annotated refs/heads/main HEAD; do
+              GIT_DEFAULT_HASH=$defaultHash prefetch "file://$repos/$format/super.git" "$rev" > result.json
+              jq -r .hash result.json >> hashes
+              # Annotated tags resolve to the tag object rather than the commit; check OID length.
+              fetchedRev=$(jq -r .rev result.json)
+              if [[ "''${#fetchedRev}" != "''${#expectedRev}" ]]; then
+                echo "unexpected revision $fetchedRev for $format repository (GIT_DEFAULT_HASH=$defaultHash, rev $rev)" >&2
+                exit 1
+              fi
+            done
+          done
+        done
+        if [[ "$(sort -u hashes | wc -l)" != 1 ]]; then
+          echo "hashes differ:" >&2
+          cat hashes >&2
+          exit 1
+        fi
+
+        # Explicit --object-format overrides the 40-char fast path.
+        abbrevSha256=$(cut -c1-40 "$repos/sha256/rev")
+        prefetch --object-format sha256 "file://$repos/sha256/super.git" "$abbrevSha256" > result.json
+        if [[ "$(jq -r .hash result.json)" != "$(head -n1 hashes)" ]]; then
+          echo "unexpected hash with explicit --object-format sha256" >&2
+          exit 1
+        fi
+
+        # Making `.git` deterministic is not supported for SHA-256 repositories.
+        # On Git v3 (SHA-256 + reftable), the object-format guard fires first.
+        status=0
+        prefetch --leave-dotGit "file://$repos/sha256/super.git" refs/tags/v1 2> stderr || status=$?
+        if [[ "$status" != 65 ]] || ! grep -F "cannot make a sha256-based Git repository deterministic" stderr; then
+          echo "expected nix-prefetch-git --leave-dotGit to refuse a SHA-256 repository, got exit status $status" >&2
+          cat stderr >&2
+          exit 1
+        fi
+        # Pin the ref format to `files` so the SHA-1 `--leave-dotGit` sanity check
+        # stays independent of Git v3's reftable default.
+        GIT_DEFAULT_REF_FORMAT=files prefetch --leave-dotGit "file://$repos/sha1/super.git" refs/tags/v1 > /dev/null
+
+        # Explicit --object-format is validated and not second-guessed.
+        if prefetch --object-format "" "file://$repos/sha1/super.git" refs/tags/v1; then
+          echo "expected nix-prefetch-git to reject empty --object-format" >&2
+          exit 1
+        fi
+        if prefetch --object-format md5 "file://$repos/sha1/super.git" refs/tags/v1; then
+          echo "expected nix-prefetch-git to reject --object-format md5" >&2
+          exit 1
+        fi
+        if prefetch --object-format sha256 "file://$repos/sha1/super.git" refs/tags/v1; then
+          echo "expected fetching a SHA-1 repository with --object-format sha256 to fail" >&2
+          exit 1
+        fi
+
+        # Unreachable remotes fail cleanly during object format detection.
+        status=0
+        prefetch "file://$repos/does-not-exist.git" HEAD 2> stderr || status=$?
+        if [[ "$status" == 0 ]] || ! grep -F "Unable to determine the object format of" stderr; then
+          echo "expected unreachable remote to fail object format detection, got exit status $status" >&2
+          cat stderr >&2
+          exit 1
+        fi
+
+        # Origin-specific transport settings in GIT_CONFIG_GLOBAL (e.g. remote.origin.uploadpack)
+        # must apply during remote object-format detection, not only during `git fetch`.
+        uploadpackLog=$(mktemp)
+        uploadpackWrapper=$(mktemp)
+        cat > "$uploadpackWrapper" <<EOF
+        #!/bin/sh
+        echo called >> "$uploadpackLog"
+        exec ${gitMinimal}/bin/git-upload-pack "\$@"
+        EOF
+        chmod +x "$uploadpackWrapper"
+        originGitConfig=$(mktemp)
+        cat "$GIT_CONFIG_GLOBAL" > "$originGitConfig"
+        printf '\n[remote "origin"]\n\tuploadpack = %s\n' "$uploadpackWrapper" >> "$originGitConfig"
+        GIT_CONFIG_GLOBAL="$originGitConfig" nix-prefetch-git --no-add-path --quiet "file://$repos/sha256/super.git" refs/tags/v1 > /dev/null
+        if [[ "$(wc -l < "$uploadpackLog")" -lt 2 ]]; then
+          echo "expected remote.origin.uploadpack to be used for both detection and fetch, got $(wc -l < "$uploadpackLog") call(s)" >&2
+          exit 1
+        fi
+
+        # An enclosing Git checkout's `origin` must not hijack format detection when
+        # TMPDIR lies inside an existing repository.
+        enclosingRepo=$(mktemp -d)
+        ${gitMinimal}/bin/git init --quiet --object-format=sha1 "$enclosingRepo"
+        ${gitMinimal}/bin/git -C "$enclosingRepo" remote add origin "file://$repos/sha1/super.git"
+        mkdir "$enclosingRepo/tmp"
+        TMPDIR="$enclosingRepo/tmp" prefetch "file://$repos/sha256/super.git" refs/tags/v1 > result.json
+        if [[ "$(jq -r .hash result.json)" != "$(head -n1 hashes)" ]]; then
+          echo "unexpected hash when TMPDIR is inside an enclosing SHA-1 repository" >&2
+          exit 1
+        fi
+
+        sort -u hashes > "$out"
+      '';
 }
