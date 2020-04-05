From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchFromGitHub is not reproducible when export-subst is used
Date: Sun, 05 Apr 2020 03:16:33 +0000
Message-ID: <84312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84312
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To investigate #71948 I made a following setup to try to catch the hash changes: A following script:
```bash
#!/bin/bash
  
. ~/.nix-profile/etc/profile.d/nix.sh

BASEDIR="$(dirname "$0")"
"$HOME"/.nix-profile/bin/nix-prefetch-url "$BASEDIR"/nixpkgs -A emacsPackages.lua-mode.src 1> "$BASEDIR"/`date +%j-%Y`.out 2> "$BASEDIR"/`date +%j-%Y`.err
```
Was run daily using cron, the `"$BASEDIR"/nixpkgs` was an immutable nixpkgs checkout. There were two observed changes:
```
# grep path *.err
010-2020.err:path is '/nix/store/lj9l6grfbh1d5pxs1kccbnsk6snmb4q4-source'
<snip>
037-2020.err:path is '/nix/store/lj9l6grfbh1d5pxs1kccbnsk6snmb4q4-source'
038-2020.err:path is '/nix/store/5cd6xbb5a31a1d9a0iyn3kbxxad8xd5v-source'
<snip>
092-2020.err:path is '/nix/store/5cd6xbb5a31a1d9a0iyn3kbxxad8xd5v-source'
093-2020.err:path is '/nix/store/iss0dg74shwiph6yaagfwl8b36p4yspn-source'
094-2020.err:path is '/nix/store/iss0dg74shwiph6yaagfwl8b36p4yspn-source'
095-2020.err:path is '/nix/store/iss0dg74shwiph6yaagfwl8b36p4yspn-source'
```
The first one looks like a version bump, but the second one looks more interesting:
```diff
diff -aru /nix/store/5cd6xbb5a31a1d9a0iyn3kbxxad8xd5v-source/lua-mode.el /nix/store/iss0dg74shwiph6yaagfwl8b36p4yspn-source/lua-mode.el
--- /nix/store/5cd6xbb5a31a1d9a0iyn3kbxxad8xd5v-source/lua-mode.el      1969-12-31 19:00:01.000000000 -0500
+++ /nix/store/iss0dg74shwiph6yaagfwl8b36p4yspn-source/lua-mode.el      1969-12-31 19:00:01.000000000 -0500
@@ -36,7 +36,7 @@
 
 ;; This field is expanded to commit SHA, date & associated heads/tags during
 ;; archive creation.
-;; Revision: 1f596a9 (Wed, 4 Dec 2019 15:34:26 +0100  (HEAD -> master))
+;; Revision: 1f596a9 (Wed, 4 Dec 2019 15:34:26 +0100 )
 ;;
 
 ;;; Commentary:
```
This lead me to an upstream commit https://github.com/immerrr/lua-mode/commit/b124dd0b3a0adda9cec2f835817519a81711b9fd which uses the "export-subst" feature of git https://git-scm.com/docs/gitattributes#_creating_an_archive

I guess, the value of "%d" depends on what branches are pointing to a certain commit, so the contents of such a tarball would not be uniquely determined by the revision alone. To make things more interesting, upstream forbids export of .gitignore, so we can't even reliably detect the use of "export-subst".

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84312
