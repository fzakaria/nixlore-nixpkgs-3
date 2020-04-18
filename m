From: "Tim Sears" <tim@timsears.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bioconductor packages: 3.8 -> 3.10, update R packages, other fixes
Date: Sat, 18 Apr 2020 22:56:08 +0000
Message-ID: <85522.patch.730cb6b7b6c0@nixpkgs.nixlore.dev>
In-Reply-To: <85522@nixpkgs.nixlore.dev>
References: <85522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85522/commits/730cb6b7b6c0eedf8857f2c154afad1862fb4985
X-GitHub-Login: timsears
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/bwidget/default.nix |    2 +-
 .../r-modules/bioc-annotation-packages.nix    |  358 +-
 .../r-modules/bioc-experiment-packages.nix    |  744 ++--
 pkgs/development/r-modules/bioc-packages.nix  | 3447 +++++++++--------
 .../r-modules/bioc-workflows-packages.nix     |   36 +
 pkgs/development/r-modules/build_packages.sh  |   27 +
 pkgs/development/r-modules/default.nix        | 1001 ++---
 .../r-modules/generate-r-packages.R           |   14 +-
 .../development/r-modules/generic-builder.nix |    1 +
 pkgs/development/r-modules/get_names.sh       |    4 +
 .../r-modules/patches/EMCluster.patch         |    6 -
 .../r-modules/patches/RAppArmor.patch         |   20 -
 .../r-modules/patches/Rhdf5lib.patch          |   15 +-
 pkgs/development/r-modules/patches/spMC.patch |    8 -
 .../r-modules/sample-devenv-shell.nix         |  517 +++
 .../development/r-modules/test-evaluation.nix |  437 ++-
 pkgs/tools/misc/xvfb-run/default.nix          |    3 +-
 .../misc/xvfb-run/patches/xvfb-run.patch      |   30 +
 18 files changed, 3965 insertions(+), 2705 deletions(-)
 create mode 100644 pkgs/development/r-modules/bioc-workflows-packages.nix
 create mode 100755 pkgs/development/r-modules/build_packages.sh
 create mode 100755 pkgs/development/r-modules/get_names.sh
 delete mode 100644 pkgs/development/r-modules/patches/EMCluster.patch
 delete mode 100644 pkgs/development/r-modules/patches/RAppArmor.patch
 delete mode 100644 pkgs/development/r-modules/patches/spMC.patch
 create mode 100644 pkgs/development/r-modules/sample-devenv-shell.nix
 create mode 100644 pkgs/tools/misc/xvfb-run/patches/xvfb-run.patch

[nixlore: this patch is 1018707 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/libraries/bwidget/default.nix b/pkgs/development/libraries/bwidget/default.nix
diff --git a/pkgs/development/r-modules/bioc-annotation-packages.nix b/pkgs/development/r-modules/bioc-annotation-packages.nix
diff --git a/pkgs/development/r-modules/bioc-experiment-packages.nix b/pkgs/development/r-modules/bioc-experiment-packages.nix
diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/bioc-workflows-packages.nix b/pkgs/development/r-modules/bioc-workflows-packages.nix
diff --git a/pkgs/development/r-modules/build_packages.sh b/pkgs/development/r-modules/build_packages.sh
diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
diff --git a/pkgs/development/r-modules/generate-r-packages.R b/pkgs/development/r-modules/generate-r-packages.R
diff --git a/pkgs/development/r-modules/generic-builder.nix b/pkgs/development/r-modules/generic-builder.nix
diff --git a/pkgs/development/r-modules/get_names.sh b/pkgs/development/r-modules/get_names.sh
diff --git a/pkgs/development/r-modules/patches/EMCluster.patch b/pkgs/development/r-modules/patches/EMCluster.patch
diff --git a/pkgs/development/r-modules/patches/RAppArmor.patch b/pkgs/development/r-modules/patches/RAppArmor.patch
diff --git a/pkgs/development/r-modules/patches/Rhdf5lib.patch b/pkgs/development/r-modules/patches/Rhdf5lib.patch
diff --git a/pkgs/development/r-modules/patches/spMC.patch b/pkgs/development/r-modules/patches/spMC.patch
diff --git a/pkgs/development/r-modules/sample-devenv-shell.nix b/pkgs/development/r-modules/sample-devenv-shell.nix
diff --git a/pkgs/development/r-modules/test-evaluation.nix b/pkgs/development/r-modules/test-evaluation.nix
diff --git a/pkgs/tools/misc/xvfb-run/default.nix b/pkgs/tools/misc/xvfb-run/default.nix
diff --git a/pkgs/tools/misc/xvfb-run/patches/xvfb-run.patch b/pkgs/tools/misc/xvfb-run/patches/xvfb-run.patch

The whole patch: https://github.com/NixOS/nixpkgs/commit/730cb6b7b6c0eedf8857f2c154afad1862fb4985.patch
