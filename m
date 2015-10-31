From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] Merge new texlive infrastructure, /CC #287
Date: Sat, 31 Oct 2015 13:00:08 +0000
Message-ID: <10748.patch.ccaa370b54b2@nixpkgs.nixlore.dev>
In-Reply-To: <10748@nixpkgs.nixlore.dev>
References: <10748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10748/commits/ccaa370b54b2ed57eecaf1b19d6401e5ef8fc477
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0fdb93864ee81056238b6bdd368b5db23e8ef2cf)
---
 pkgs/build-support/buildenv/builder.pl        |     3 +-
 pkgs/build-support/buildenv/default.nix       |    10 +-
 pkgs/development/compilers/gcl/default.nix    |     2 +-
 .../development/libraries/poppler/default.nix |    25 +-
 .../typesetting/tex/latex2html/default.nix    |     2 +
 .../tools/typesetting/tex/lazylist/builder.sh |    13 -
 .../typesetting/tex/lazylist/default.nix      |    15 -
 .../typesetting/tex/polytable/builder.sh      |    18 -
 .../typesetting/tex/polytable/default.nix     |    19 -
 .../tools/typesetting/tex/texlive-new/bin.nix |   225 +
 .../typesetting/tex/texlive-new/combine.nix   |   199 +
 .../typesetting/tex/texlive-new/default.nix   |   199 +
 .../typesetting/tex/texlive-new/fixHashes.sh  |    10 +
 .../tex/texlive-new/fixedHashes.nix           |  6509 +++++
 .../typesetting/tex/texlive-new/pkgs.nix      | 23413 ++++++++++++++++
 .../typesetting/tex/texlive-new/setup-hook.sh |     7 +
 .../tex/texlive-new/texlinks.patch            |    15 +
 .../typesetting/tex/texlive-new/tl2nix.sed    |    31 +
 pkgs/top-level/all-packages.nix               |    32 +-
 19 files changed, 30650 insertions(+), 97 deletions(-)
 delete mode 100644 pkgs/tools/typesetting/tex/lazylist/builder.sh
 delete mode 100644 pkgs/tools/typesetting/tex/lazylist/default.nix
 delete mode 100644 pkgs/tools/typesetting/tex/polytable/builder.sh
 delete mode 100644 pkgs/tools/typesetting/tex/polytable/default.nix
 create mode 100644 pkgs/tools/typesetting/tex/texlive-new/bin.nix
 create mode 100644 pkgs/tools/typesetting/tex/texlive-new/combine.nix
 create mode 100644 pkgs/tools/typesetting/tex/texlive-new/default.nix
 create mode 100755 pkgs/tools/typesetting/tex/texlive-new/fixHashes.sh
 create mode 100644 pkgs/tools/typesetting/tex/texlive-new/fixedHashes.nix
 create mode 100644 pkgs/tools/typesetting/tex/texlive-new/pkgs.nix
 create mode 100644 pkgs/tools/typesetting/tex/texlive-new/setup-hook.sh
 create mode 100644 pkgs/tools/typesetting/tex/texlive-new/texlinks.patch
 create mode 100644 pkgs/tools/typesetting/tex/texlive-new/tl2nix.sed

[nixlore: this patch is 1095210 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/build-support/buildenv/builder.pl b/pkgs/build-support/buildenv/builder.pl
diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
diff --git a/pkgs/development/compilers/gcl/default.nix b/pkgs/development/compilers/gcl/default.nix
diff --git a/pkgs/development/libraries/poppler/default.nix b/pkgs/development/libraries/poppler/default.nix
diff --git a/pkgs/tools/typesetting/tex/latex2html/default.nix b/pkgs/tools/typesetting/tex/latex2html/default.nix
diff --git a/pkgs/tools/typesetting/tex/lazylist/builder.sh b/pkgs/tools/typesetting/tex/lazylist/builder.sh
diff --git a/pkgs/tools/typesetting/tex/lazylist/default.nix b/pkgs/tools/typesetting/tex/lazylist/default.nix
diff --git a/pkgs/tools/typesetting/tex/polytable/builder.sh b/pkgs/tools/typesetting/tex/polytable/builder.sh
diff --git a/pkgs/tools/typesetting/tex/polytable/default.nix b/pkgs/tools/typesetting/tex/polytable/default.nix
diff --git a/pkgs/tools/typesetting/tex/texlive-new/bin.nix b/pkgs/tools/typesetting/tex/texlive-new/bin.nix
diff --git a/pkgs/tools/typesetting/tex/texlive-new/combine.nix b/pkgs/tools/typesetting/tex/texlive-new/combine.nix
diff --git a/pkgs/tools/typesetting/tex/texlive-new/default.nix b/pkgs/tools/typesetting/tex/texlive-new/default.nix
diff --git a/pkgs/tools/typesetting/tex/texlive-new/fixHashes.sh b/pkgs/tools/typesetting/tex/texlive-new/fixHashes.sh
diff --git a/pkgs/tools/typesetting/tex/texlive-new/fixedHashes.nix b/pkgs/tools/typesetting/tex/texlive-new/fixedHashes.nix
diff --git a/pkgs/tools/typesetting/tex/texlive-new/pkgs.nix b/pkgs/tools/typesetting/tex/texlive-new/pkgs.nix
diff --git a/pkgs/tools/typesetting/tex/texlive-new/setup-hook.sh b/pkgs/tools/typesetting/tex/texlive-new/setup-hook.sh
diff --git a/pkgs/tools/typesetting/tex/texlive-new/texlinks.patch b/pkgs/tools/typesetting/tex/texlive-new/texlinks.patch
diff --git a/pkgs/tools/typesetting/tex/texlive-new/tl2nix.sed b/pkgs/tools/typesetting/tex/texlive-new/tl2nix.sed
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/ccaa370b54b2ed57eecaf1b19d6401e5ef8fc477.patch
