From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] maintainers/scripts/nvidia-source-hashes: add a per-URL hash verifier
Date: Sun, 04 Oct 2026 15:02:10 +0000
Message-ID: <570177.patch.f312967b4e89@nixpkgs.nixlore.dev>
In-Reply-To: <570177@nixpkgs.nixlore.dev>
References: <570177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570177/commits/f312967b4e892b324316ff76c1b9fe6f8b29cf69
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The script walks linuxPackages.nvidiaPackages, takes every component whose
.src is a fixed-output fetch, and builds one salted single-URL derivation per
URL, so each link is downloaded and checked against the declared hash on its
own. Platform specific sources come from an evaluation for each supported
platform, with only the URL and the hash transplanted onto the host derivation,
which covers the 32-bit and aarch64 hashes without a builder for them.
--prefetch prints the hashes a URL serves.

A URL that is not published yet does not fail the run, because GitHub and
NVIDIA publish a release at different times; --strict makes it fail.

Aliases are off in the evaluation, since the compatibility names are not
sources and walking them warns or throws. --path filters before a component's
source is read, and applies to the recorded failures too, so a filtered run
does not force what it did not select. One nix-instantiate in read-write mode
writes the derivations the run realises.

Assisted-by: omp:DeepSeek V4.1 Flash
---
 .../scripts/nvidia-source-hashes/default.nix  | 370 ++++++++++++++++++
 .../scripts/nvidia-source-hashes/verify.sh    | 301 ++++++++++++++
 2 files changed, 671 insertions(+)
 create mode 100644 maintainers/scripts/nvidia-source-hashes/default.nix
 create mode 100755 maintainers/scripts/nvidia-source-hashes/verify.sh

diff --git a/maintainers/scripts/nvidia-source-hashes/default.nix b/maintainers/scripts/nvidia-source-hashes/default.nix
new file mode 100644
index 000000000000..37da8e997a2b
--- /dev/null
+++ b/maintainers/scripts/nvidia-source-hashes/default.nix
@@ -0,0 +1,370 @@
+# Per-URL hash verification for every source fetched by
+# `pkgs.linuxPackages.nvidiaPackages.*`.
+#
+# This is the Nix side of ./verify.sh; run that script rather than this file
+# directly. The result maps "<path>-<system>-u<index>" to a fixed-output
+# derivation that downloads one URL of a source and checks it against the hash
+# nixpkgs declares.
+#
+# Nothing here knows about the NVIDIA scope, about its component names or
+# about concrete URLs.  The scope is walked recursively: plain attribute
+# sets are descended into (so a driver version is found just like any other
+# set) and every derivation whose `.src` is a fixed-output derivation with
+# `urls`/`url` becomes one test per URL.  A derivation also contributes the
+# entries of its `passthru`, one level deep, which is how the extra packages are
+# exposed today; when they move into a scope instead, the plain attribute set
+# recursion picks them up.
+#
+# Each derivation is salted with `pkgs.testers.invalidateFetcherByDrvHash`, so no
+# cache or substituter can satisfy it. A previous run of this script on the same
+# machine can, so run it after each change rather than twice. That catches a
+# hash that is wrong for one of a source's URLs (GitHub vs. NVIDIA), which a
+# build of the combined derivation misses because it stops at the first working
+# URL.
+#
+# Platform specific sources (the binary driver and fabricmanager archives) are
+# read from a nixpkgs evaluation per platform, covering the 64-bit, 32-bit and
+# aarch64 hashes. The archives are platform independent, so each URL is
+# downloaded by the host's own source derivation with that platform's URL and
+# hash transplanted onto it, which needs no builder for the foreign platform. A
+# source the host itself does not have is skipped.
+#
+# Components that resolve to the same download (aliases such as `stable` and
+# `production`, the `dc` alias, a driver's bundled `lib32`) each get their own
+# check but share one derivation, so nothing is downloaded twice.
+#
+# Arguments (all optional):
+#   pkgs     nixpkgs instance used to build the checks. Defaults to this
+#            repository with `allowUnfree` and `nvidia.acceptLicense` enabled,
+#            which the unfree NVIDIA sources require, and `allowAliases` off so
+#            aliases are never walked.
+#   systems  Linux platforms to read platform specific sources from, as a list
+#            or a comma-separated string. Platforms a driver does not support
+#            are ignored. Defaults to x86_64-linux, i686-linux and
+#            aarch64-linux.
+#   path     comma-separated substrings a component's path must contain, e.g.
+#            "production" or "passthru.open"; empty means everything.
+#   prefetch when true, every check asks for a bogus hash instead of the
+#            declared one, so realising it always fails and reports the hash the
+#            URL actually yields. Used by ./verify.sh --prefetch to obtain new
+#            hashes; the URLs still come from nixpkgs.
+{
+  pkgs ? import ../../.. {
+    config = {
+      allowUnfree = true;
+      allowAliases = false;
+      nvidia.acceptLicense = true;
+    };
+  },
+  systems ? null,
+  path ? "",
+  prefetch ? false,
+}:
+
+let
+  inherit (pkgs) lib;
+
+  defaultSystems = [
+    "x86_64-linux"
+    "i686-linux"
+    "aarch64-linux"
+  ];
+
+  resolvedSystems =
+    if systems == null || systems == "" then
+      defaultSystems
+    else if lib.isString systems then
+      map lib.trim (builtins.filter (s: s != "") (lib.splitString "," systems))
+    else
+      systems;
+
+  repo = ../../..;
+  config = {
+    allowUnfree = true;
+    allowAliases = false;
+    nvidia.acceptLicense = true;
+  };
+
+  hostSystem = pkgs.stdenv.hostPlatform.system;
+
+  scopeFor =
+    system:
+    (if system == hostSystem then pkgs else import repo { inherit system config; })
+    .linuxPackages.nvidiaPackages;
+
+  hostScope = scopeFor hostSystem;
+
+  # A source the host itself cannot build, either because the branch has no
+  # archive for its platform or because the derivation refuses that platform,
+  # has no source derivation to transplant a foreign URL onto. It is skipped.
+  # `getAttrFromPath` aborts on a missing path and `tryEval` cannot catch
+  # aborts, so the presence of the path is checked first.
+  hostBuildable =
+    r:
+    let
+      probe = builtins.tryEval (
+        lib.hasAttrByPath r.path hostScope && builtins.seq (lib.getAttrFromPath r.path hostScope).src true
+      );
+    in
+    probe.success && probe.value;
+
+  # A component whose `.src` is a fixed-output derivation with URLs. Anything
+  # else, such as `mod.src` (a store path) or a disabled component, is skipped.
+  isSource =
+    drv:
+    drv ? src
+    && (
+      let
+        s = drv.src;
+      in
+      lib.isDerivation s && (s ? urls || s ? url)
+    );
+
+  urlsOf = src: lib.unique (if src ? urls && src.urls != [ ] then src.urls else [ src.url ]);
+
+  # Attribute names must not contain ".", "/" or ":", which nix-instantiate
+  # would read as an attribute path and silently skip.
+  pathString = parts: lib.concatStringsSep "-" parts;
+
+  normalizeSelector = selector: builtins.replaceStrings [ "." "/" ] [ "-" "-" ] selector;
+
+  # Substrings that a component's path, joined with "-", must contain. An empty
+  # selector list keeps everything.
+  pathMatches =
+    p:
+    path == ""
+    || lib.any (selector: lib.hasInfix (normalizeSelector selector) p) (lib.splitString "," path);
+
+  # A derivation is only touched for a platform it claims to support, since a
+  # foreign one may not evaluate. Without `meta.platforms`, the host decides.
+  available =
+    system: drv:
+    if drv ? meta && drv.meta ? platforms then
+      lib.meta.availableOn { inherit system; } drv
+    else
+      system == hostSystem;
+
+  empty = {
+    sources = [ ];
+    failures = [ ];
+  };
+
+  merge = a: b: {
+    sources = a.sources ++ b.sources;
+    failures = a.failures ++ b.failures;
+  };
+
+  ofSources = sources: {
+    inherit sources;
+    failures = [ ];
+  };
+
+  ofFailure = path: {
+    sources = [ ];
+    failures = [ path ];
+  };
+
+  # Recursively walk the scope: attribute sets descend, a derivation also
+  # contributes its `passthru` one level deep. A member that fails to evaluate
+  # keeps its path, so it does not drop out of the verification. Everything the
+  # walk reads of a member is decided while the pair for it is built, so the
+  # handler covers the member and its children alike.
+  sourcesIn =
+    system: scope:
+    let
+      walk =
+        inPassthru: path: value:
+        let
+          result =
+            if lib.isFunction value then
+              empty
+            else if lib.isDerivation value then
+              if !(available system value) then
+                empty
+              else
+                merge
+                  (ofSources [
+                    {
+                      inherit path;
+                      drv = value;
+                    }
+                  ])
+                  (
+                    if !inPassthru && value ? passthru then walk true (path ++ [ "passthru" ]) value.passthru else empty
+                  )
+            else if lib.isAttrs value then
+              lib.foldl' merge empty (lib.mapAttrsToList (name: walk inPassthru (path ++ [ name ])) value)
+            else
+              empty;
+          step = builtins.tryEval result;
+        in
+        if step.success then step.value else ofFailure path;
+    in
+    walk false [ ] scope;
+
+  recordOf =
+    system: component:
+    let
+      inherit (component.drv) src;
+    in
+    lib.imap0 (index: url: {
+      inherit (component) path;
+      inherit system index url;
+      inherit (src)
+        hash
+        outputHash
+        outputHashAlgo
+        outputHashMode
+        ;
+      source = src;
+    }) (urlsOf src);
+
+  # The walk of every platform, kept once so the sources and the failures found
+  # below come from a single evaluation.
+  walked = lib.map (system: {
+    inherit system;
+    walked = sourcesIn system (scopeFor system);
+  }) resolvedSystems;
+
+  # Reading a component forces its source, so keep only the paths the selector
+  # asked for. The walk has already happened by then; what this avoids is the
+  # per-source work for everything else.
+  components = lib.filter (c: pathMatches (pathString c.component.path)) (
+    lib.concatMap (
+      w:
+      lib.map (component: {
+        inherit (w) system;
+        inherit component;
+      }) w.walked.sources
+    ) walked
+  );
+
+  # Reading a record reads its source. A source that cannot be read is
+  # reported, not skipped; a component the host cannot build is skipped by the
+  # same `hostBuildable` test the checks use. The fields are forced inside the
+  # handler because records are built lazily.
+  readOne =
+    { system, component }:
+    let
+      usable = hostBuildable {
+        inherit (component) path;
+      };
+      records = lib.optionals (usable && isSource component.drv) (recordOf system component);
+      forced = builtins.deepSeq (map (r: [
+        r.path
+        r.system
+        r.index
+        r.url
+        r.hash
+        r.outputHash
+        r.outputHashAlgo
+        r.outputHashMode
+      ]) records) records;
+      step = builtins.tryEval forced;
+    in
+    if !usable then
+      empty
+    else if step.success then
+      ofSources step.value
+    else
+      ofFailure component.path;
+
+  read = lib.foldl' merge empty (lib.map readOne components);
+
+  records = read.sources;
+
+  # A path this host does not have belongs to the platform passes, so it is not
+  # a failure here. Everything else that failed to evaluate is reported, unless
+  # --path skipped it.
+  failures = lib.unique (
+    lib.filter (path: pathMatches (pathString path) && lib.hasAttrByPath path hostScope) (
+      lib.concatMap (w: w.walked.failures) walked ++ read.failures
+    )
+  );
+
+  # Identity of the actual download. Aliases and sources shared by several
+  # platforms have the same identity, so they resolve to one derivation.
+  fetchKey =
+    r:
+    "${r.url}\n${toString r.outputHash}\n${
+      if r.outputHashAlgo == null then "" else r.outputHashAlgo
+    }\n${toString r.outputHashMode}";
+
+  # One check per (component, URL): the same component seen again under another
+  # platform is dropped, but different components (including aliases) stay.
+  pathKey = r: "${pathString r.path}\n${fetchKey r}";
+
+  checks = lib.foldl' (
+    acc: r: if lib.any (seen: pathKey seen == pathKey r) acc then acc else acc ++ [ r ]
+  ) [ ] records;
+
+  representative = r: lib.findFirst (x: fetchKey x == fetchKey r && hostBuildable x) null records;
+
+  systemTag = system: lib.head (lib.splitString "-" system);
+
+  # The host-buildable source derivation of a component that has this
+  # download, with this record's URL and hash transplanted on. Prefetch swaps in
+  # a bogus hash.
+  mkTest =
+    record:
+    let
+      base = (lib.getAttrFromPath record.path hostScope).src;
+      name = "nvidia-source-hash-${pathString record.path}-${systemTag record.system}-u${toString record.index}";
+      hashAttrs = {
+        inherit (record) outputHashMode;
+      }
+      // (
+        if prefetch then
+          {
+            hash = lib.fakeHash;
+            outputHash = lib.fakeHash;
+            outputHashAlgo = null;
+          }
+        else
+          {
+            inherit (record)
+              hash
+              outputHash
+              outputHashAlgo
+              ;
+          }
+      );
+    in
+    pkgs.testers.invalidateFetcherByDrvHash (
+      args:
+      base.overrideAttrs (
+        _:
+        {
+          inherit (args) name;
+          urls = [ record.url ];
+        }
+        // hashAttrs
+      )
+    ) { inherit name; };
+
+  # A check is only useful when some component with the same download can
+  # be built on this host; the rest have nothing to transplant a URL onto.
+  withHostBase = builtins.concatMap (
+    r:
+    let
+      rep = representative r;
+    in
+    lib.optional (rep != null) {
+      inherit r rep;
+    }
+  ) checks;
+in
+if failures == [ ] then
+  lib.listToAttrs (
+    map (
+      p:
+      lib.nameValuePair "${pathString p.r.path}-${systemTag p.r.system}-u${toString p.r.index}" (
+        mkTest p.rep
+      )
+    ) withHostBase
+  )
+else
+  throw ''
+    ${toString (lib.length failures)} scope entries stayed unverified because they could not be evaluated:
+    ${lib.concatMapStrings (failure: "  ${pathString failure}\n") failures}
+  ''
diff --git a/maintainers/scripts/nvidia-source-hashes/verify.sh b/maintainers/scripts/nvidia-source-hashes/verify.sh
new file mode 100755
index 000000000000..cfc083f077b7
--- /dev/null
+++ b/maintainers/scripts/nvidia-source-hashes/verify.sh
@@ -0,0 +1,301 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p jq
+
+# shellcheck shell=bash
+# Verify that every source URL fetched by `linuxPackages.nvidiaPackages.*`
+# serves the content nixpkgs declares a hash for.
+#
+# Each check downloads one URL into a freshly salted fixed-output derivation, so
+# a cache or a substituter cannot satisfy it. A previous run of this script on
+# the same machine can, so run it after each change rather than twice. Every URL
+# of a source is checked separately, since a source listing several URLs (GitHub
+# and NVIDIA) is only correct if all of them match and a normal build stops at
+# the first URL that works.
+#
+# Runs on a Linux host from anywhere inside the nixpkgs checkout. Platform
+# specific sources (the binary driver and the fabricmanager archive) are
+# evaluated for every supported platform and downloaded with the host's fetcher,
+# covering `sha256_64bit`, `sha256_32bit` and `sha256_aarch64`; use --systems to
+# restrict. Sources the host itself does not have are skipped.
+#
+# Usage: verify.sh [options]
+#
+# Options:
+#   -p, --path LIST     Comma-separated substrings a component's path must
+#                       contain, e.g. "production" or "open". Default: everything.
+#   -s, --systems LIST  Comma-separated platforms whose binary driver and
+#                       fabricmanager archives are checked, e.g. "x86_64-linux".
+#                       Unsupported platforms are ignored. Default:
+#                       x86_64-linux, i686-linux, aarch64-linux.
+#   -l, --list          Only list the checks that would run, then exit.
+#   -n, --dry-run       Like --list, but also print each hash.
+#   -P, --prefetch      Download every selected URL and print the hash it
+#                       actually yields, instead of checking the declared one.
+#                       Use when bumping a version: the printed hash is the one
+#                       to paste, taken the way nixpkgs does (unpacked for the
+#                       fetchzip sources, after postFetch for the open kernel
+#                       modules). The URLs still come from nixpkgs.
+#       --strict        Treat a 404 as a failure. By default such URLs are
+#                       listed separately and do not fail the run, because
+#                       GitHub and NVIDIA publish the same release at different
+#                       times, so one of a source's URLs can be legitimately
+#                       missing.
+#   -h, --help          Show this help.
+#
+# Examples:
+#   # everything (slow: downloads every driver from every URL)
+#   ./verify.sh
+#
+#   # only the sources that gained an NVIDIA URL
+#   ./verify.sh --path open,modprobe
+#
+#   # a single driver and only the binary driver archives
+#   ./verify.sh --path production
+#
+#   # only the 32-bit binary driver archives
+#   ./verify.sh --path legacy_390 --systems i686-linux
+#
+#   # print the hashes currently served for one driver (after a version bump)
+#   ./verify.sh --prefetch --path beta
+#
+# A failing URL is reported and the run continues, so one failure does not hide
+# the others. A 404 is listed separately and only fails with --strict, but a
+# source whose URLs all return 404 always fails since then no host has it; a
+# 503 or a 429 from rate limiting counts as a failure. Exit status is 0 when
+# every selected URL matched its declared hash, 1 when at least one did not, and
+# 130 when interrupted with Ctrl+C. In --prefetch mode it is 0 once every
+# selected URL either yielded a hash or returned 404, and 1 if some URL failed
+# for another reason.
+
+set -o errexit -o nounset -o pipefail
+
+script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
+nix_file="$script_dir/default.nix"
+
+path=""
+systems=""
+mode="run"
+strict=""
+
+usage() {
+    awk 'NR > 2 && !/^[[:space:]]*$/ { if (/^#/) print; else exit }' "$0" |
+        sed -e 's/^# \{0,1\}//' |
+        grep -v '^shellcheck ' || true
+}
+
+die() {
+    echo >&2 "error: $*"
+    echo >&2
+    usage >&2
+    exit 1
+}
+
+while (( $# > 0 )); do
+    case "$1" in
+        -p|--path) path=${2:?"--path requires an argument"}; shift 2 ;;
+        -s|--systems) systems=${2:?"--systems requires an argument"}; shift 2 ;;
+        -l|--list) mode=list; shift ;;
+        -n|--dry-run) mode=dry-run; shift ;;
+        -P|--prefetch) mode=prefetch; shift ;;
+        --strict) strict=1; shift ;;
+        -h|--help) usage; exit 0 ;;
+        --) shift; break ;;
+        -*) die "unknown option '$1'" ;;
+        *) die "unexpected argument '$1'" ;;
+    esac
+done
+
+tmp=$(mktemp -d)
+cleanup() {
+    set +o errexit
+    rm -rf "$tmp"
+}
+trap cleanup EXIT
+
+# A single Ctrl+C stops the run. Without this, the signal also reaches the
+# nix-store build, whose death looks like a failed check and the loop continues.
+interrupted() {
+    printf '\nInterrupted.\n' >&2
+    exit 130
+}
+trap interrupted INT
+
+# A source whose URLs all return 404 fails in both modes; one missing URL can
+# be a host that has not published a release yet.
+dead_components() {
+    local keys=("$@")
+    local comp
+    local here all
+    for comp in $(printf '%s\n' "${keys[@]}" | sed 's/-u[0-9]*$//' | sort -u); do
+        here=$(printf '%s\n' "${keys[@]}" | sed 's/-u[0-9]*$//' | grep -cx -- "$comp")
+        all=$(jq -r --arg prefix "$comp-" '[keys[] | select(startswith($prefix))] | length' "$tmp/meta.json")
+        if [[ "$here" == "$all" ]]; then
+            printf '%s\n' "$comp"
+        fi
+    done
+}
+
+# The helper takes the same arguments; `pkgs` is left to default.nix so that
+# this repository's nixpkgs is always the one being inspected.
+cat > "$tmp/meta.nix" <<'EOF'
+{ nixFile, systems ? "", path ? "", prefetch ? false }:
+let
+  tests = import nixFile { inherit systems path prefetch; };
+in
+builtins.mapAttrs (key: drv: {
+  inherit key;
+  inherit (drv) name drvPath;
+  hash = drv.hash or "";
+  urls = drv.urls or [ ];
+}) tests
+EOF
+
+if [[ "$mode" == prefetch ]]; then
+    prefetch_arg=true
+else
+    prefetch_arg=false
+fi
+
+filter_args=(
+    --argstr nixFile "$nix_file"
+    --argstr systems "$systems"
+    --argstr path "$path"
+    --arg prefetch "$prefetch_arg"
+)
+
+echo >&2 "Evaluating linuxPackages.nvidiaPackages sources.."
+# The metadata map forces each drvPath, so this evaluation can also instantiate
+# the derivations the run below realises. --read-write-mode lets it write them.
+if ! nix-instantiate --read-write-mode --eval --strict --json "${filter_args[@]}" "$tmp/meta.nix" > "$tmp/meta.json" 2> "$tmp/eval.err"; then
+    echo >&2 "error: failed to evaluate the selected derivations:"
+    cat >&2 "$tmp/eval.err"
+    exit 1
+fi
+
+total=$(jq 'length' "$tmp/meta.json")
+if (( total == 0 )); then
+    echo "No source URL matched the given filters. Check --path and --systems against the component names in pkgs/os-specific/linux/nvidia-x11/README.md." >&2
+    exit 1
+fi
+
+case "$mode" in
+    list|dry-run)
+        if [[ "$mode" == dry-run ]]; then
+            jq -r 'to_entries[] | "\(.key)\n    url:  \(.value.urls[0])\n    hash: \(.value.hash)"' "$tmp/meta.json"
+        else
+            jq -r 'to_entries[] | "\(.key)\n    \(.value.urls[0])"' "$tmp/meta.json"
+        fi
+        echo "$total check(s) selected." >&2
+        exit 0
+        ;;
+esac
+
+if [[ "$mode" == prefetch ]]; then
+    ok=0
+    bad=0
+    unavailable=0
+    unavailable_keys=()
+    while IFS=$'\t' read -r key drv_path url; do
+        printf '%s\n    %s\n' "$key" "$url"
+        log="$tmp/log"
+        if nix-store --realise "$drv_path" > /dev/null 2> "$log"; then
+            bad=$((bad + 1))
+            printf '    ERROR: unexpectedly matched the bogus hash\n' >&2
+            continue
+        fi
+        got=$(sed -n 's/^ *got: *//p' "$log" | head -n 1)
+        if [[ -n "$got" ]]; then
+            ok=$((ok + 1))
+            printf '    -> %s\n' "$got"
+        elif grep -qE "returned error: 404" "$log"; then
+            unavailable=$((unavailable + 1))
+            unavailable_keys+=("$key")
+            printf '    URL NOT AVAILABLE\n' >&2
+        else
+            bad=$((bad + 1))
+            printf '    ERROR\n' >&2
+            grep -E "curl:|error:" "$log" | head -n 3 | sed 's/^ */    /' >&2 || true
+        fi
+    done < <(jq -r 'to_entries[] | [.key, .value.drvPath, (.value.urls[0] // "")] | @tsv' "$tmp/meta.json")
+    declare -a dead=()
+    if (( unavailable > 0 )); then
+        mapfile -t dead < <(dead_components "${unavailable_keys[@]}")
+    fi
+
+    printf '\n%d hash(es) obtained' "$ok"
+    if (( unavailable > 0 )); then
+        printf ', %d URL(s) not published: %s' "$unavailable" "${unavailable_keys[*]}"
+    fi
+    if (( ${#dead[@]} > 0 )); then
+        printf ', no URL published for: %s' "${dead[*]}"
+    fi
+    if (( bad > 0 )); then
+        printf ', %d failed\n' "$bad"
+        exit 1
+    fi
+    printf '.\n'
+    if (( strict && unavailable > 0 )) || (( ${#dead[@]} > 0 )); then
+        exit 1
+    fi
+    exit 0
+fi
+
+pass=0
+fail=0
+unavailable=0
+declare -a failures=()
+declare -a unavailable_keys=()
+n=0
+
+while IFS=$'\t' read -r key drv_path hash url; do
+    n=$((n + 1))
+    printf '\n[%d/%d] %s\n    %s\n' "$n" "$total" "$key" "$url"
+
+    log="$tmp/log"
+    if nix-store --realise "$drv_path" > /dev/null 2> "$log"; then
+        pass=$((pass + 1))
+        printf '    hash ok: %s\n' "$hash"
+        continue
+    fi
+
+    if grep -q "hash mismatch in fixed-output derivation" "$log"; then
+        fail=$((fail + 1))
+        failures+=("$key")
+        printf '    \033[31mHASH MISMATCH\033[0m\n'
+        printf '    expected: %s\n' "$hash"
+        sed -n 's/^ *got: */    got:      /p' "$log"
+    elif grep -qE "returned error: 404" "$log"; then
+        unavailable=$((unavailable + 1))
+        unavailable_keys+=("$key")
+        printf '    \033[33mURL NOT AVAILABLE\033[0m\n'
+        grep -E "returned error: 404" "$log" | sed 's/^ */    /'
+    else
+        fail=$((fail + 1))
+        failures+=("$key")
+        printf '    \033[31mFAILED\033[0m\n'
+        grep -E "curl:|error:" "$log" | head -n 3 | sed 's/^ */    /' || true
+    fi
+done < <(jq -r 'to_entries[] | [.key, .value.drvPath, .value.hash, (.value.urls[0] // "")] | @tsv' "$tmp/meta.json")
+
+declare -a dead=()
+if (( unavailable > 0 )); then
+    mapfile -t dead < <(dead_components "${unavailable_keys[@]}")
+fi
+
+printf '\n%d/%d URL(s) matched their declared hash' "$pass" "$total"
+if (( unavailable > 0 )); then
+    printf ', %d URL(s) not published: %s' "$unavailable" "${unavailable_keys[*]}"
+fi
+if (( ${#dead[@]} > 0 )); then
+    printf ', no URL published for: %s' "${dead[*]}"
+fi
+if (( fail > 0 )); then
+    printf ', %d failed: %s' "$fail" "${failures[*]}"
+fi
+printf '.\n'
+if (( unavailable > 0 && !strict && ${#dead[@]} == 0 )); then
+    echo >&2 "A URL that returns 404 is not a hash mismatch; pass --strict to fail on it."
+fi
+if (( fail > 0 || ${#dead[@]} > 0 || (strict && unavailable > 0) )); then
+    exit 1
+fi
