From: "Patrick Mahoney" <pat@polycrystal.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] fetchgit: add record-playback
Date: Tue, 27 Oct 2015 19:20:15 +0000
Message-ID: <10652.patch.b49b290e3448@nixpkgs.nixlore.dev>
In-Reply-To: <10652@nixpkgs.nixlore.dev>
References: <10652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10652/commits/b49b290e3448d0c47153bb1da6a36276f8028e15
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many build scripts assume the ability to run git commands such as
'ls-files' or 'describe'. But unless fetchgit removes `.git`, the source
is non-deterministic (see https://github.com/NixOS/nixpkgs/issues/8567).

This patch arranges for fetchgit to record the output of various
commands at fetch time, and playback that output at build time.

TODO: fetchgit currently requires leaveDotGit when deepClone is used,
the latter giving a functioning `git describe`. But with
record-playback, the `.git` should still be removed.

Example:

    { stdenv, fetchgitRecord, record-playback }:

    in stdenv.mkDerivation rec {

      name = "s6-${version}";

      src = fetchgitRecord {
        url = "git://someurl";
        rev = "some-revision";
        sha256 = "xxxxxxx";
        recordCommands = [ "ls-files -z" ];
      };

      buildInputs = [ record-playback ];

      ...
    }
---
 pkgs/build-support/fetchgit/record.nix        | 15 ++++++++++++
 .../build-support/record-playback/default.nix | 22 +++++++++++++++++
 .../record-playback/playback-command          |  2 ++
 .../record-playback/record-command            | 24 +++++++++++++++++++
 pkgs/build-support/record-playback/setup-hook | 14 +++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++++
 6 files changed, 81 insertions(+)
 create mode 100644 pkgs/build-support/fetchgit/record.nix
 create mode 100644 pkgs/build-support/record-playback/default.nix
 create mode 100755 pkgs/build-support/record-playback/playback-command
 create mode 100755 pkgs/build-support/record-playback/record-command
 create mode 100644 pkgs/build-support/record-playback/setup-hook

diff --git a/pkgs/build-support/fetchgit/record.nix b/pkgs/build-support/fetchgit/record.nix
new file mode 100644
index 000000000000..dba7a5845cb8
--- /dev/null
+++ b/pkgs/build-support/fetchgit/record.nix
@@ -0,0 +1,15 @@
+{ fetchgit, record-playback, stdenv }: { recordCommands ? [], ... }@allargs:
+with stdenv.lib;
+let
+
+  args = filterAttrs (name: v: name != "recordCommands") allargs;
+
+  script = map (cmd: "(cd $out && record-command git ${cmd})") recordCommands;
+
+in overrideDerivation (fetchgit args) (attrs: {
+
+  buildInputs = (attrs.buildInputs or []) ++ [ record-playback ];
+
+  NIX_PREFETCH_GIT_CHECKOUT_HOOK = concatStringsSep "\n" script;
+
+})
diff --git a/pkgs/build-support/record-playback/default.nix b/pkgs/build-support/record-playback/default.nix
new file mode 100644
index 000000000000..c4a21ffc5c92
--- /dev/null
+++ b/pkgs/build-support/record-playback/default.nix
@@ -0,0 +1,22 @@
+{ stdenv }:
+
+stdenv.mkDerivation rec {
+
+  name = "record-playback";
+
+  version = "1.0";
+
+  phases = [ "unpackPhase" "installPhase" "fixupPhase" ];
+
+  src = ./.;
+
+  installPhase = ''
+    mkdir -p "$out"/bin
+    install record-command "$out"/bin/record-command
+    install playback-command "$out"/bin/playback-command
+    mkdir -p "$out"/nix-support
+    install setup-hook "$out"/nix-support/setup-hook
+    substituteAllInPlace "$out"/nix-support/setup-hook
+  '';
+
+}
diff --git a/pkgs/build-support/record-playback/playback-command b/pkgs/build-support/record-playback/playback-command
new file mode 100755
index 000000000000..f6606dcb4c8a
--- /dev/null
+++ b/pkgs/build-support/record-playback/playback-command
@@ -0,0 +1,2 @@
+#! /bin/sh
+exec record-command --playback "$(basename "$0")" "$@"
diff --git a/pkgs/build-support/record-playback/record-command b/pkgs/build-support/record-playback/record-command
new file mode 100755
index 000000000000..13e9bca14bb9
--- /dev/null
+++ b/pkgs/build-support/record-playback/record-command
@@ -0,0 +1,24 @@
+#! /bin/sh
+
+if [ "$1" = "--playback" ]; then
+  shift
+  PLAYBACK=1
+fi
+
+cmd="$1"; shift
+shortargs="$(printf %s "$*" | tr -d '[:space:]')"
+dir=".record-playback/$cmd/$shortargs"
+
+if [ -n "$PLAYBACK" ]; then
+  printf "playing back \`%s %s' from %s...\n" "$cmd" "$*" "$dir" >&2
+  (exec cat "$dir"/stdout) &
+  (exec cat "$dir"/stderr >&2) &
+  wait
+  exit "$(cat "$dir"/exitval)"
+else
+  printf "recording \`%s %s' in %s...\n" "$cmd" "$*" "$dir" >&2
+  mkdir -p "$dir"
+  exitval=0
+  "$cmd" "$@" 1>"$dir"/stdout 2>"$dir"/stderr || exitval="$?"
+  printf %s "$exitval" >"$dir"/exitval
+fi
diff --git a/pkgs/build-support/record-playback/setup-hook b/pkgs/build-support/record-playback/setup-hook
new file mode 100644
index 000000000000..b0d317d71aee
--- /dev/null
+++ b/pkgs/build-support/record-playback/setup-hook
@@ -0,0 +1,14 @@
+intercept-commands-for-playback() {
+  local bin="$PWD/.record-playback/bin"
+  local dir
+
+  mkdir -p "$bin"
+
+  for dir in "$src"/.record-playback/*; do
+    ln -s @out@/bin/playback-command "$bin/$(basename "$dir")"
+  done
+
+  export PATH="$bin${PATH:+:}$PATH"
+}
+
+intercept-commands-for-playback
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 634ec4fdbd16..0901bf98684d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -324,6 +324,10 @@ let
 
   fetchgitPrivate = callPackage ../build-support/fetchgit/private.nix { };
 
+  fetchgitRecord = callPackage ../build-support/fetchgit/record.nix { };
+
+  record-playback = callPackage ../build-support/record-playback { };
+
   fetchgitrevision = import ../build-support/fetchgitrevision runCommand git;
 
   fetchgitLocal = callPackage ../build-support/fetchgitlocal { };
