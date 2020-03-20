From: "Tim Sears" <tim@timsears.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bioconductor packages: 3.8 -> 3.10
Date: Fri, 20 Mar 2020 06:55:57 +0000
Message-ID: <82979.patch.99744cdce591@nixpkgs.nixlore.dev>
In-Reply-To: <82979@nixpkgs.nixlore.dev>
References: <82979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82979/commits/99744cdce59171f87e8dd6cbf5512b8fbdd2d366
X-GitHub-Login: timsears
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/bwidget/default.nix |    3 +-
 .../r-modules/bioc-annotation-packages.nix    |  358 +-
 .../r-modules/bioc-experiment-packages.nix    |  744 +--
 pkgs/development/r-modules/bioc-packages.nix  | 3446 ++++++-------
 .../r-modules/bioc-workflows-packages.nix     |   36 +
 pkgs/development/r-modules/cran-packages.nix  | 4302 +++++++++--------
 pkgs/development/r-modules/default.nix        |  323 +-
 .../r-modules/generate-r-packages.R           |   11 +-
 .../r-modules/patches/EMCluster.patch         |    6 -
 .../r-modules/patches/RAppArmor.patch         |   20 -
 .../r-modules/patches/Rhdf5lib.patch          |   15 +-
 .../r-modules/test-package-build.nix          |  508 ++
 12 files changed, 5263 insertions(+), 4509 deletions(-)
 create mode 100644 pkgs/development/r-modules/bioc-workflows-packages.nix
 delete mode 100644 pkgs/development/r-modules/patches/EMCluster.patch
 delete mode 100644 pkgs/development/r-modules/patches/RAppArmor.patch
 create mode 100644 pkgs/development/r-modules/test-package-build.nix

[nixlore: this patch is 3053356 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/libraries/bwidget/default.nix b/pkgs/development/libraries/bwidget/default.nix
diff --git a/pkgs/development/r-modules/bioc-annotation-packages.nix b/pkgs/development/r-modules/bioc-annotation-packages.nix
diff --git a/pkgs/development/r-modules/bioc-experiment-packages.nix b/pkgs/development/r-modules/bioc-experiment-packages.nix
diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/bioc-workflows-packages.nix b/pkgs/development/r-modules/bioc-workflows-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix
diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
diff --git a/pkgs/development/r-modules/generate-r-packages.R b/pkgs/development/r-modules/generate-r-packages.R
diff --git a/pkgs/development/r-modules/patches/EMCluster.patch b/pkgs/development/r-modules/patches/EMCluster.patch
diff --git a/pkgs/development/r-modules/patches/RAppArmor.patch b/pkgs/development/r-modules/patches/RAppArmor.patch
diff --git a/pkgs/development/r-modules/patches/Rhdf5lib.patch b/pkgs/development/r-modules/patches/Rhdf5lib.patch
diff --git a/pkgs/development/r-modules/test-package-build.nix b/pkgs/development/r-modules/test-package-build.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/99744cdce59171f87e8dd6cbf5512b8fbdd2d366.patch
