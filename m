From: "Sukant Hajra" <shajra@cognitivescale.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-support: add `strings-replace` tool
Date: Tue, 31 Jan 2017 18:05:33 +0000
Message-ID: <22323.patch.080c4c9b8774@nixpkgs.nixlore.dev>
In-Reply-To: <22323@nixpkgs.nixlore.dev>
References: <22323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22323/commits/080c4c9b8774096806706cd06c1a7f5505f42e0f
X-GitHub-Login: shajra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is similar to `nuke-refs`, only not /nix/store specific.  When
attempting to make minimal closures, sometimes various build tools end
up with hardcoded references to items in /nix/store.  `nuke-refs` is
nice if these references are dead references.  But sometimes, you want
to move these files to another derivation and swap these new locations
into the binary file.

An example of this problem is Haskell Cabal, which has a feature called
"data-files".  For example, a popular Haskell monitoring library called
`ekg` uses this feature to compile in references to web assets like HTML
and Javascript files.

We can have Cabal/GHC statically compile binaries to reduce the size of
the transitive closure dramatically.  But this doesn't help with strings
compiled into the data-section of a binary.

So this commit introduces a tool called "strings-replace" that allow for
a simple substitution of strings as as discovered by

    strings -t d "$target" | grep e "$pattern"

Because this is a substitution of a null-terminated string into a
binary, there's a fail-safe to make sure the substituted string is not
longer than the original string.
---
 pkgs/build-support/strings-replace/builder.sh |   9 ++
 .../build-support/strings-replace/default.nix |  14 +++
 .../strings-replace/strings-replace           | 101 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 4 files changed, 126 insertions(+)
 create mode 100644 pkgs/build-support/strings-replace/builder.sh
 create mode 100644 pkgs/build-support/strings-replace/default.nix
 create mode 100755 pkgs/build-support/strings-replace/strings-replace

diff --git a/pkgs/build-support/strings-replace/builder.sh b/pkgs/build-support/strings-replace/builder.sh
new file mode 100644
index 000000000000..43c0f63a93bf
--- /dev/null
+++ b/pkgs/build-support/strings-replace/builder.sh
@@ -0,0 +1,9 @@
+source "$stdenv/setup"
+
+
+mkdir -p "$out/bin"
+cp "$src/strings-replace" "$out/bin"
+wrapProgram "$out/bin/strings-replace" \
+    --prefix PATH : "${binutils}/bin" \
+    --prefix PATH : "${coreutils}/bin" \
+    --prefix PATH : "${gnugrep}/bin"
diff --git a/pkgs/build-support/strings-replace/default.nix b/pkgs/build-support/strings-replace/default.nix
new file mode 100644
index 000000000000..5cc3a37c34cd
--- /dev/null
+++ b/pkgs/build-support/strings-replace/default.nix
@@ -0,0 +1,14 @@
+{ stdenv
+, binutils
+, coreutils
+, gnugrep
+, makeWrapper
+}:
+
+stdenv.mkDerivation {
+  name = "strings-replace";
+  buildInputs = [ makeWrapper ];
+  src = ./.;
+  inherit binutils coreutils gnugrep;
+  builder = ./builder.sh;
+}
diff --git a/pkgs/build-support/strings-replace/strings-replace b/pkgs/build-support/strings-replace/strings-replace
new file mode 100755
index 000000000000..ee20e34642ab
--- /dev/null
+++ b/pkgs/build-support/strings-replace/strings-replace
@@ -0,0 +1,101 @@
+#!/bin/sh -eu
+
+
+PROG_NAME="$0"
+
+USAGE="$PROG_NAME [-h] PATTERN REPLACEMENT TARGET_BINARY_FILE
+
+Replace references as detected by the 'strings' command in a binary file.
+
+The replacement will be null terminated and overlaid on top of the
+original reference (in-place).  This means the replacement string can not
+be longer than the string replaced, which this script checks for.
+
+"
+
+
+main()
+(
+    while getopts h o
+    do
+        case $o in
+            h) echo "$USAGE"; exit 0;;
+        esac
+    done
+    shift $((OPTIND - 1))
+    set +u
+    if [ -z "$1" -o -z "$2" -o -z "$3" ]
+    then echo "$USAGE"; exit 1
+    fi
+    set -u
+    target="$1"
+    pattern="$2"
+    replacement="$3"
+    work "$target" "$pattern" "$replacement"
+)
+
+
+work()
+(
+    target="$1"
+    pattern="$2"
+    replacement="$3"
+    replacement_file="$(make_replacement_file "$replacement")"
+    trap "rm $replacement_file" INT QUIT TSTP TERM EXIT
+    offsets="$(get_offsets "$target" "$pattern" "$replacement")"
+    for offset in $offsets
+    do replace "$replacement_file" "$offset" "$target"
+    done
+)
+
+
+get_offsets()
+(
+    target="$1"
+    pattern="$2"
+    replacement="$3"
+    strings -t d "$target" \
+        | grep -e "$pattern" \
+        | while read -r line
+            do
+                offset="$(echo "$line" | cut -d ' ' -f 1)"
+                orig="$(echo "$line" | cut -d ' ' -f 2)"
+                if [ "${#orig}" -lt "${#replacement}" ]
+                then
+                    msg="replacement too long"
+                    msg="${msg}\n    orig: ${orig}"
+                    msg="${msg}\n     new: ${replacement}"
+                    fail "$msg"
+                fi
+                echo "$offset"
+            done
+)
+
+
+make_replacement_file()
+(
+    replacement="$1"
+    tmpfile="$(mktemp)"
+    printf "$replacement\0" > "$tmpfile"
+    echo "$tmpfile"
+)
+
+
+replace()
+(
+    replacement_file="$1"
+    offset="$2"
+    target="$3"
+    dd if="$replacement_file" of="$target" obs=1 seek="$offset" conv=notrunc
+)
+
+
+fail()
+(
+    msg="$1"
+    echo "ERROR: $msg" > /dev/stderr
+    exit 1
+)
+
+
+main "$@"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b97b527998b3..b2bbaeaa2bfd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -280,6 +280,8 @@ with pkgs;
 
   nukeReferences = callPackage ../build-support/nuke-references/default.nix { };
 
+  stringsReplace = callPackage ../build-support/strings-replace/default.nix { };
+
   vmTools = callPackage ../build-support/vm/default.nix { };
 
   releaseTools = callPackage ../build-support/release/default.nix { };
