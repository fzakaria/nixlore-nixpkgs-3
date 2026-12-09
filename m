From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] maintainers/scripts(vanity.sh): escape names injected into sed scripts
Date: Wed, 09 Dec 2026 14:15:34 +0000
Message-ID: <599855.patch.841d53f1aa37@nixpkgs.nixlore.dev>
In-Reply-To: <599855@nixpkgs.nixlore.dev>
References: <599855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599855/commits/841d53f1aa3745f906b14ffa7c7f0773c8a97e7d
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/vanity.sh | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/maintainers/scripts/vanity.sh b/maintainers/scripts/vanity.sh
index b879488165df..4644874f0a34 100755
--- a/maintainers/scripts/vanity.sh
+++ b/maintainers/scripts/vanity.sh
@@ -54,6 +54,17 @@ denormalize_name () {
     sed -e 's/%20/ /g; s/%27/'\''/g; s/%22/"/g; s/%60/`/g; s/%5e/^/g; s/%25/%/g;';
 }
 
+# Escape text before it is spliced into a dynamically generated sed
+# script (cleaner_script / github_adder_script below), so a name cannot
+# break out of the substitution it is placed in.
+escape_dynamic_sed () {
+    case "$1" in
+        '#'|'|') ;;
+        *) echo "escape_dynamic_sed: unsupported delimiter '$1'" >&2; exit 1 ;;
+    esac
+    sed -e 's/\\/\\\\/g; s/&/\\&/g' -e "s/$1/\\\\$1/g"
+}
+
 n3="$(mktemp --suffix .n3)"
 
 # «The same person» relation and a sorting hint
@@ -96,7 +107,7 @@ github_name_list="$(
 # Take first spelling option for every person
 name_list_canonical="$(echo "$name_list" | cut -f 1,2 | uniq -f1)"
 
-cleaner_script="$(echo "$name_list_canonical" | denormalize_name |
+cleaner_script="$(echo "$name_list_canonical" | denormalize_name | escape_dynamic_sed '#' |
   sed -re 's/(.*)\t(.*)/s#^\2$#\1#g/g')"
 
 # Add github usernames
@@ -105,7 +116,7 @@ if [ -n "$NIXPKGS_GITHUB_NAME_CACHE" ]; then
     echo "$github_name_list" |
         grep -E "$(echo "$name_list_canonical" | cut -f 2 |
         tr '\n' '|' )" |
-    sort | uniq |
+    sort | uniq | escape_dynamic_sed '|' |
         sed -re 's/(.*)\t(.*)/s| \1$| \1\t\2|g;/' |
     denormalize_name > "$github_adder_script"
 else
@@ -117,6 +128,6 @@ echo "$name_list" | denormalize_name
 echo
 
 echo "$git_data" | cut -f 1 |
-    sed -e "$cleaner_script" |
-    sort | uniq -c | sort -k1n | sed -rf "$github_adder_script" |
+    sed --sandbox -e "$cleaner_script" |
+    sort | uniq -c | sort -k1n | sed --sandbox -f "$github_adder_script" |
     sed -re 's/^ *([0-9]+) /\1\t/'
