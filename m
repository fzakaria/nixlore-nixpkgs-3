From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] common-updater-scripts: escape and validate values spliced into sed scripts
Date: Wed, 09 Dec 2026 14:15:32 +0000
Message-ID: <599855.patch.4bdd0ea41acd@nixpkgs.nixlore.dev>
In-Reply-To: <599855@nixpkgs.nixlore.dev>
References: <599855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599855/commits/4bdd0ea41acd7e880ca68bc1be7f25db52f2235a
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../scripts/update-source-version             | 67 ++++++++++++-------
 1 file changed, 44 insertions(+), 23 deletions(-)

diff --git a/pkgs/common-updater/scripts/update-source-version b/pkgs/common-updater/scripts/update-source-version
index 6a42c0c0dd43..0e9ff516bfe7 100755
--- a/pkgs/common-updater/scripts/update-source-version
+++ b/pkgs/common-updater/scripts/update-source-version
@@ -8,6 +8,31 @@ die() {
     exit 1
 }
 
+# Check a value (version/revision/hash/url) and escape it for the
+# replacement side of a dynamically generated GNU sed "s|...|...|" command.
+# Newlines are rejected because they cannot be properly escaped in sed substitution.
+#
+# We are also rejecting '"', '\' and '${' so the values cannot break out of
+# Nix string literal where they are going to be used.
+#
+# Sed metacharacters ('|', '/', '&') are escaped to protect the sed substitution
+checkAndEscapeValue() {
+    local v=$1
+    if [[ "$v" == *$'\n'* || "$v" == *'"'* || "$v" == *'\'* || "$v" == *'${'* ]]; then
+        die "Refusing to use '$v': it contains a newline, '\"', '\\' or '\${'"
+    fi
+    printf '%s' "$v" | sed -e 's/\\/\\\\/g; s/[|&]/\\&/g'
+}
+
+applySedOrDie() {
+    local message=$1
+    shift
+    sed --sandbox -i.cmp "$nixFile" "$@"
+    if cmp -s "$nixFile" "$nixFile.cmp"; then
+        die "$message"
+    fi
+}
+
 usage() {
     echo "Usage: $scriptName <attr> <version> [<new-source-hash>] [<new-source-url>]"
     echo "                              [--version-key=<version-key>] [--source-key=<source-key>]"
@@ -99,6 +124,12 @@ if [[ -z "$sourceKey" ]]; then
     sourceKey=src
 fi
 
+# Check every supplied value before anything is changed, so an unsafe
+# one cannot leave the .nix file half-updated.
+for value in "$newVersion" "$newHash" "$newUrl" "$newRevision"; do
+    checkAndEscapeValue "$value" >/dev/null
+done
+
 # Allow finding packages among flake outputs in repos using flake-compat.
 pname=$(nix-instantiate $systemArg --eval --strict -A "$attr.name" || echo)
 if [[ -z "$pname" ]]; then
@@ -173,10 +204,12 @@ fi
 # Escape regex metacharacter that are allowed in store path names
 oldVersionEscaped=$(echo "$oldVersion" | sed -re 's|[.+]|\\&|g')
 
+newVersionEscaped=$(checkAndEscapeValue "$newVersion")
+
 if [[ $(grep --count --extended-regexp "^\s*(let\b)?\s*$versionKey\s*=\s*\"$oldVersionEscaped\"" "$nixFile") = 1 ]]; then
-    pattern="/\b$versionKey\b\s*=/ s|\"$oldVersionEscaped\"|\"$newVersion\"|"
+    pattern="/\b$versionKey\b\s*=/ s|\"$oldVersionEscaped\"|\"$newVersionEscaped\"|"
 elif [[ $(grep --count --extended-regexp "^\s*(let\b)?\s*name\s*=\s*\"[^\"]+-$oldVersionEscaped\"" "$nixFile") = 1 ]]; then
-    pattern="/\bname\b\s*=/ s|-$oldVersionEscaped\"|-$newVersion\"|"
+    pattern="/\bname\b\s*=/ s|-$oldVersionEscaped\"|-$newVersionEscaped\"|"
 else
     die "Couldn't figure out where out where to patch in new version in '$attr'!"
 fi
@@ -216,10 +249,7 @@ tempHashEscaped=$(echo "$tempHash" | sed -re 's|[+]|\\&|g')
 
 if [[ "$oldVersion" != "$newVersion" ]]; then
     # Replace new version
-    sed -i.cmp "$nixFile" -re "$pattern"
-    if cmp -s "$nixFile" "$nixFile.cmp"; then
-        die "Failed to replace version '$oldVersion' to '$newVersion' in '$attr'!"
-    fi
+    applySedOrDie "Failed to replace version '$oldVersion' to '$newVersion' in '$attr'!" -re "$pattern"
 fi
 
 # Replace new URL
@@ -231,29 +261,22 @@ if [[ -n "$newUrl" ]]; then
 
     # Escape regex metacharacter that may appear in URLs
     oldUrlEscaped=$(echo "$oldUrl" | sed -e 's|[*.^$[\|]|\\&|g')
-    newUrlEscaped=$(echo "$newUrl" | sed -e 's|[&\|]|\\&|g')
+    newUrlEscaped=$(checkAndEscapeValue "$newUrl")
 
-    sed -i.cmp "$nixFile" -e "s|\"$oldUrlEscaped\"|\"$newUrlEscaped\"|"
-    if cmp -s "$nixFile" "$nixFile.cmp"; then
-        die "Failed to replace source URL '$oldUrl' to '$newUrl' in '$attr'!"
-    fi
+    # oldUrlEscaped is escaped for a basic regex, so do not use -r here
+    applySedOrDie "Failed to replace source URL '$oldUrl' to '$newUrl' in '$attr'!" -e "s|\"$oldUrlEscaped\"|\"$newUrlEscaped\"|"
 fi
 
 if test "$oldHash" = "$tempHash"; then
     die "Unexpected: source hash of '$attr' is already a temporary hash."
 fi
 
-sed -i.cmp "$nixFile" -re "s|\"$oldHashEscaped\"|\"$tempHash\"|"
-if cmp -s "$nixFile" "$nixFile.cmp"; then
-    die "Failed to replace source hash of '$attr' to a temporary hash!"
-fi
+applySedOrDie "Failed to replace source hash of '$attr' to a temporary hash!" -re "s|\"$oldHashEscaped\"|\"$tempHash\"|"
 
 # Replace new revision, if given
 if [[ -n "$newRevision" ]]; then
-    sed -i.cmp "$nixFile" -re "s|\"$oldRevision\"|\"$newRevision\"|"
-    if cmp -s "$nixFile" "$nixFile.cmp"; then
-        die "Failed to replace source revision '$oldRevision' to '$newRevision' in '$attr'!"
-    fi
+    newRevisionEscaped=$(checkAndEscapeValue "$newRevision")
+    applySedOrDie "Failed to replace source revision '$oldRevision' to '$newRevision' in '$attr'!" -re "s|\"$oldRevision\"|\"$newRevisionEscaped\"|"
 fi
 
 # If new hash not given on the command line, recalculate it ourselves.
@@ -283,10 +306,8 @@ if [[ -z "${ignoreSameHash}" && "$oldVersion" != "$newVersion" && "$oldHash" = "
     die "Both the old and new source hashes of '$attr.$sourceKey' were equivalent. Please fix the package's source URL to be dependent on '\${version}'!"
 fi
 
-sed -i.cmp "$nixFile" -re "s|\"$tempHashEscaped\"|\"$newHash\"|"
-if cmp -s "$nixFile" "$nixFile.cmp"; then
-    die "Failed to replace temporary source hash of '$attr' to the final source hash!"
-fi
+newHashEscaped=$(checkAndEscapeValue "$newHash")
+applySedOrDie "Failed to replace temporary source hash of '$attr' to the final source hash!" -re "s|\"$tempHashEscaped\"|\"$newHashEscaped\"|"
 
 rm -f "$nixFile.cmp"
 rm -f "$attr.fetchlog"
