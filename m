From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] maintainers/scripts(update-redirected-urls.sh): escape repology data injected into sed script
Date: Wed, 09 Dec 2026 14:15:33 +0000
Message-ID: <599855.patch.740e3ea5c0b0@nixpkgs.nixlore.dev>
In-Reply-To: <599855@nixpkgs.nixlore.dev>
References: <599855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599855/commits/740e3ea5c0b03e02ea053aa593a45cc5a0b8aa02
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/update-redirected-urls.sh | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/maintainers/scripts/update-redirected-urls.sh b/maintainers/scripts/update-redirected-urls.sh
index 5ffa9aca5f68..56412e2b350c 100755
--- a/maintainers/scripts/update-redirected-urls.sh
+++ b/maintainers/scripts/update-redirected-urls.sh
@@ -1,12 +1,25 @@
 #! /usr/bin/env nix-shell
-#! nix-shell -p bash curl ripgrep jq -i bash
+#! nix-shell -p bash curl ripgrep jq gnused findutils -i bash
 
 set -euxo pipefail
 
 # Possibly also add non-https redirect, but there were non of those when I first
 # made this script to test that. Feel free to add it when it is relevant.
 curl https://repology.org/api/v1/repository/nix_unstable/problems \
-   | jq -r '.[] | select(.type == "homepage_permanent_https_redirect") | .data | "s@\(.url)@\(.target)@"' \
+   | jq -r '
+       # Escape text from repology before using it into a sed script.
+       # A crafted .url/.target must not break out of the substitution
+       # to not corrupt the result or possibly inject commands.
+       # .url is a basic regex: escape "\", the "@" delimiter and
+       # the regex metacharacters.
+       # .target is a replacement: escape "\", "@" and "&".
+       # A newline cannot be escaped, so entries containing one are skipped.
+       def sedre: gsub("(?<c>[\\\\.\\[*^$@])"; "\\\(.c)");
+       def sedrepl: gsub("(?<c>[\\\\@&])"; "\\\(.c)");
+       .[] | select(.type == "homepage_permanent_https_redirect") | .data
+       | select([.url, .target] | all(type == "string" and (test("\n") | not)))
+       | "s@\(.url | sedre)@\(.target | sedrepl)@"
+     ' \
    | sort | uniq | tee script.sed
-find -name '*.nix' | xargs -P4 -- sed -f script.sed -i
+find -name '*.nix' | xargs -P4 -- sed --sandbox -f script.sed -i
 rm script.sed
