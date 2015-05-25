From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Generate emacsPackages automatically
Date: Mon, 25 May 2015 15:32:49 +0000
Message-ID: <7986.patch.14c350791775@nixpkgs.nixlore.dev>
In-Reply-To: <7986@nixpkgs.nixlore.dev>
References: <7986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7986/commits/14c350791775d0cbf605fa73cf09e1936ee8f586
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This includes all packages from ELPA and MELPA.
---
 .../emacs-modes/auto-complete/default.nix     |    30 -
 .../editors/emacs-modes/calfw/default.nix     |    34 -
 .../editors/emacs-modes/cask/default.nix      |    52 -
 .../color-theme-solarized/default.nix         |    32 -
 .../emacs-modes/color-theme/default.nix       |    26 -
 .../emacs-modes/color-theme/fix-build.patch   |    19 -
 .../emacs-modes/color-theme/gnus-bug.diff     |    28 -
 .../editors/emacs-modes/cryptol/default.nix   |    26 -
 .../editors/emacs-modes/d/default.nix         |    32 -
 .../editors/emacs-modes/dash/default.nix      |    23 -
 .../editors/emacs-modes/ecb/default.nix       |    48 -
 .../editors/emacs-modes/emacs-w3m/default.nix |    61 -
 .../editors/emacs-modes/emms/default.nix      |    73 -
 .../editors/emacs-modes/ensime/default.nix    |    22 -
 .../editors/emacs-modes/ess/default.nix       |    21 -
 .../editors/emacs-modes/flycheck/default.nix  |    32 -
 .../emacs-modes/flymake-cursor/default.nix    |    30 -
 .../editors/emacs-modes/gh/default.nix        |    31 -
 .../editors/emacs-modes/gist/default.nix      |    36 -
 .../editors/emacs-modes/git-modes/default.nix |    29 -
 .../emacs-modes/graphviz-dot/default.nix      |    25 -
 .../editors/emacs-modes/haskell/default.nix   |    32 -
 .../editors/emacs-modes/haskell/git.nix       |    39 -
 .../editors/emacs-modes/hsc3/default.nix      |    27 -
 .../editors/emacs-modes/htmlize/builder.sh    |     4 -
 .../editors/emacs-modes/htmlize/default.nix   |    16 -
 .../editors/emacs-modes/icicles/default.nix   |    42 -
 .../editors/emacs-modes/idris/default.nix     |    31 -
 .../editors/emacs-modes/jabber/default.nix    |    23 -
 .../editors/emacs-modes/jade/default.nix      |    30 -
 .../editors/emacs-modes/js2/default.nix       |    22 -
 .../editors/emacs-modes/let-alist/default.nix |    27 -
 .../editors/emacs-modes/logito/default.nix    |    30 -
 .../emacs-modes/lorem-ipsum/default.nix       |    32 -
 .../editors/emacs-modes/magit/default.nix     |    51 -
 .../editors/emacs-modes/maude/default.nix     |    20 -
 .../emacs-modes/metaweblog/default.nix        |    31 -
 .../emacs-modes/offlineimap/default.nix       |    28 -
 .../editors/emacs-modes/org/default.nix       |    50 -
 .../editors/emacs-modes/org2blog/default.nix  |    34 -
 .../editors/emacs-modes/pcache/default.nix    |    30 -
 .../editors/emacs-modes/php/builder.sh        |     7 -
 .../editors/emacs-modes/php/default.nix       |    12 -
 .../editors/emacs-modes/quack/default.nix     |    32 -
 .../rainbow-delimiters/default.nix            |    23 -
 .../editors/emacs-modes/rect-mark/default.nix |    32 -
 .../editors/emacs-modes/rudel/default.nix     |    28 -
 .../editors/emacs-modes/s/default.nix         |    23 -
 .../editors/emacs-modes/sbt-mode/default.nix  |    24 -
 .../editors/emacs-modes/scala-mode/v1.nix     |    30 -
 .../editors/emacs-modes/scala-mode/v2.nix     |    24 -
 .../emacs-modes/sunrise-commander/default.nix |    30 -
 .../editors/emacs-modes/tuareg/default.nix    |    28 -
 .../editors/emacs-modes/writegood/default.nix |    30 -
 .../editors/emacs-modes/xml-rpc/default.nix   |    32 -
 pkgs/build-support/emacs/elpa.json            |  1627 +
 pkgs/build-support/emacs/from-recipe.nix      |    48 +
 pkgs/build-support/emacs/melpa-unstable.json  | 35161 ++++++++++++++++
 pkgs/build-support/emacs/melpa2nix.el         |     9 +
 pkgs/top-level/all-packages.nix               |   185 +-
 pkgs/top-level/emacs-packages.nix             |  1529 +-
 61 files changed, 37176 insertions(+), 3047 deletions(-)
 delete mode 100644 pkgs/applications/editors/emacs-modes/auto-complete/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/calfw/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/cask/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/color-theme-solarized/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/color-theme/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/color-theme/fix-build.patch
 delete mode 100644 pkgs/applications/editors/emacs-modes/color-theme/gnus-bug.diff
 delete mode 100644 pkgs/applications/editors/emacs-modes/cryptol/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/d/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/dash/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/ecb/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/emacs-w3m/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/emms/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/ensime/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/ess/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/flycheck/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/flymake-cursor/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/gh/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/gist/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/git-modes/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/graphviz-dot/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/haskell/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/haskell/git.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/hsc3/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/htmlize/builder.sh
 delete mode 100644 pkgs/applications/editors/emacs-modes/htmlize/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/icicles/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/idris/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/jabber/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/jade/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/js2/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/let-alist/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/logito/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/lorem-ipsum/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/magit/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/maude/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/metaweblog/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/offlineimap/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/org/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/org2blog/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/pcache/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/php/builder.sh
 delete mode 100644 pkgs/applications/editors/emacs-modes/php/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/quack/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/rainbow-delimiters/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/rect-mark/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/rudel/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/s/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/sbt-mode/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/scala-mode/v1.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/scala-mode/v2.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/sunrise-commander/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/tuareg/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/writegood/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/xml-rpc/default.nix
 create mode 100644 pkgs/build-support/emacs/elpa.json
 create mode 100644 pkgs/build-support/emacs/from-recipe.nix
 create mode 100644 pkgs/build-support/emacs/melpa-unstable.json

[nixlore: this patch is 1475293 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/editors/emacs-modes/auto-complete/default.nix b/pkgs/applications/editors/emacs-modes/auto-complete/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/calfw/default.nix b/pkgs/applications/editors/emacs-modes/calfw/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/cask/default.nix b/pkgs/applications/editors/emacs-modes/cask/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/color-theme-solarized/default.nix b/pkgs/applications/editors/emacs-modes/color-theme-solarized/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/color-theme/default.nix b/pkgs/applications/editors/emacs-modes/color-theme/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/color-theme/fix-build.patch b/pkgs/applications/editors/emacs-modes/color-theme/fix-build.patch
diff --git a/pkgs/applications/editors/emacs-modes/color-theme/gnus-bug.diff b/pkgs/applications/editors/emacs-modes/color-theme/gnus-bug.diff
diff --git a/pkgs/applications/editors/emacs-modes/cryptol/default.nix b/pkgs/applications/editors/emacs-modes/cryptol/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/d/default.nix b/pkgs/applications/editors/emacs-modes/d/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/dash/default.nix b/pkgs/applications/editors/emacs-modes/dash/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/ecb/default.nix b/pkgs/applications/editors/emacs-modes/ecb/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/emacs-w3m/default.nix b/pkgs/applications/editors/emacs-modes/emacs-w3m/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/emms/default.nix b/pkgs/applications/editors/emacs-modes/emms/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/ensime/default.nix b/pkgs/applications/editors/emacs-modes/ensime/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/ess/default.nix b/pkgs/applications/editors/emacs-modes/ess/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/flycheck/default.nix b/pkgs/applications/editors/emacs-modes/flycheck/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/flymake-cursor/default.nix b/pkgs/applications/editors/emacs-modes/flymake-cursor/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/gh/default.nix b/pkgs/applications/editors/emacs-modes/gh/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/gist/default.nix b/pkgs/applications/editors/emacs-modes/gist/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/git-modes/default.nix b/pkgs/applications/editors/emacs-modes/git-modes/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/graphviz-dot/default.nix b/pkgs/applications/editors/emacs-modes/graphviz-dot/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/haskell/default.nix b/pkgs/applications/editors/emacs-modes/haskell/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/haskell/git.nix b/pkgs/applications/editors/emacs-modes/haskell/git.nix
diff --git a/pkgs/applications/editors/emacs-modes/hsc3/default.nix b/pkgs/applications/editors/emacs-modes/hsc3/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/htmlize/builder.sh b/pkgs/applications/editors/emacs-modes/htmlize/builder.sh
diff --git a/pkgs/applications/editors/emacs-modes/htmlize/default.nix b/pkgs/applications/editors/emacs-modes/htmlize/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/icicles/default.nix b/pkgs/applications/editors/emacs-modes/icicles/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/idris/default.nix b/pkgs/applications/editors/emacs-modes/idris/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/jabber/default.nix b/pkgs/applications/editors/emacs-modes/jabber/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/jade/default.nix b/pkgs/applications/editors/emacs-modes/jade/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/js2/default.nix b/pkgs/applications/editors/emacs-modes/js2/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/let-alist/default.nix b/pkgs/applications/editors/emacs-modes/let-alist/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/logito/default.nix b/pkgs/applications/editors/emacs-modes/logito/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/lorem-ipsum/default.nix b/pkgs/applications/editors/emacs-modes/lorem-ipsum/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/magit/default.nix b/pkgs/applications/editors/emacs-modes/magit/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/maude/default.nix b/pkgs/applications/editors/emacs-modes/maude/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/metaweblog/default.nix b/pkgs/applications/editors/emacs-modes/metaweblog/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/offlineimap/default.nix b/pkgs/applications/editors/emacs-modes/offlineimap/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/org/default.nix b/pkgs/applications/editors/emacs-modes/org/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/org2blog/default.nix b/pkgs/applications/editors/emacs-modes/org2blog/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/pcache/default.nix b/pkgs/applications/editors/emacs-modes/pcache/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/php/builder.sh b/pkgs/applications/editors/emacs-modes/php/builder.sh
diff --git a/pkgs/applications/editors/emacs-modes/php/default.nix b/pkgs/applications/editors/emacs-modes/php/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/quack/default.nix b/pkgs/applications/editors/emacs-modes/quack/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/rainbow-delimiters/default.nix b/pkgs/applications/editors/emacs-modes/rainbow-delimiters/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/rect-mark/default.nix b/pkgs/applications/editors/emacs-modes/rect-mark/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/rudel/default.nix b/pkgs/applications/editors/emacs-modes/rudel/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/s/default.nix b/pkgs/applications/editors/emacs-modes/s/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/sbt-mode/default.nix b/pkgs/applications/editors/emacs-modes/sbt-mode/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/scala-mode/v1.nix b/pkgs/applications/editors/emacs-modes/scala-mode/v1.nix
diff --git a/pkgs/applications/editors/emacs-modes/scala-mode/v2.nix b/pkgs/applications/editors/emacs-modes/scala-mode/v2.nix
diff --git a/pkgs/applications/editors/emacs-modes/sunrise-commander/default.nix b/pkgs/applications/editors/emacs-modes/sunrise-commander/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/tuareg/default.nix b/pkgs/applications/editors/emacs-modes/tuareg/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/writegood/default.nix b/pkgs/applications/editors/emacs-modes/writegood/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/xml-rpc/default.nix b/pkgs/applications/editors/emacs-modes/xml-rpc/default.nix
diff --git a/pkgs/build-support/emacs/elpa.json b/pkgs/build-support/emacs/elpa.json
diff --git a/pkgs/build-support/emacs/from-recipe.nix b/pkgs/build-support/emacs/from-recipe.nix
diff --git a/pkgs/build-support/emacs/melpa-unstable.json b/pkgs/build-support/emacs/melpa-unstable.json
diff --git a/pkgs/build-support/emacs/melpa2nix.el b/pkgs/build-support/emacs/melpa2nix.el
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/14c350791775d0cbf605fa73cf09e1936ee8f586.patch
