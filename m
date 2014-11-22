From: "taku0" <mxxouy6x3m_github@tatapa.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] cran-packages: restructured
Date: Sat, 22 Nov 2014 02:40:17 +0000
Message-ID: <5078.patch.d462d82156d1@nixpkgs.nixlore.dev>
In-Reply-To: <5078@nixpkgs.nixlore.dev>
References: <5078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5078/commits/d462d82156d188b37797950d95929f167bcedd9f
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/cran-packages.nix  | 6167 +----------------
 .../r-modules/defaultOverrides.nix            |  148 +
 pkgs/development/r-modules/generate_sources.R |   43 +
 .../development/r-modules/generic-builder.nix |   18 +-
 pkgs/development/r-modules/maskedPackages.nix |  290 +
 .../r-modules/packagesRequireingX.nix         |  204 +
 .../r-modules/packagesToSkipTests.nix         |    6 +
 .../r-modules/packagesWithBuildInputs.nix     |   37 +
 .../packagesWithNativeBuildInputs.nix         |  117 +
 .../r-modules/patches/BayesBridge.patch       |    9 +
 .../r-modules/patches/BayesBridge_cblas.patch |    9 +
 .../r-modules/patches/BayesLogit.patch        |   12 +
 .../r-modules/patches/BayesLogit_cblas.patch  |   12 +
 .../r-modules/patches/BayesXsrc.patch         |   55 +
 .../r-modules/patches/CARramps.patch          |   24 +
 .../r-modules/patches/EMCluster.patch         |    6 +
 .../r-modules/patches/RAppArmor.patch         |   20 +
 .../r-modules/patches/Rserve.patch            |   15 +
 .../r-modules/patches/WideLM.patch            |   19 +
 .../r-modules/patches/dbarts.patch            |   12 +
 .../r-modules/patches/gmatrix.patch           |   48 +
 .../r-modules/patches/gputools.patch          |   13 +
 .../patches/magma_cuda_include.patch          |   12 +
 .../r-modules/patches/openssl.patch           |   28 +
 .../r-modules/patches/qtbase.patch            |   13 +
 pkgs/development/r-modules/patches/rpud.patch |   29 +
 pkgs/development/r-modules/patches/spMC.patch |    8 +
 pkgs/development/r-modules/sources.nix        | 5969 ++++++++++++++++
 28 files changed, 7313 insertions(+), 6030 deletions(-)
 create mode 100644 pkgs/development/r-modules/defaultOverrides.nix
 create mode 100644 pkgs/development/r-modules/generate_sources.R
 create mode 100644 pkgs/development/r-modules/maskedPackages.nix
 create mode 100644 pkgs/development/r-modules/packagesRequireingX.nix
 create mode 100644 pkgs/development/r-modules/packagesToSkipTests.nix
 create mode 100644 pkgs/development/r-modules/packagesWithBuildInputs.nix
 create mode 100644 pkgs/development/r-modules/packagesWithNativeBuildInputs.nix
 create mode 100644 pkgs/development/r-modules/patches/BayesBridge.patch
 create mode 100644 pkgs/development/r-modules/patches/BayesBridge_cblas.patch
 create mode 100644 pkgs/development/r-modules/patches/BayesLogit.patch
 create mode 100644 pkgs/development/r-modules/patches/BayesLogit_cblas.patch
 create mode 100644 pkgs/development/r-modules/patches/BayesXsrc.patch
 create mode 100644 pkgs/development/r-modules/patches/CARramps.patch
 create mode 100644 pkgs/development/r-modules/patches/EMCluster.patch
 create mode 100644 pkgs/development/r-modules/patches/RAppArmor.patch
 create mode 100644 pkgs/development/r-modules/patches/Rserve.patch
 create mode 100644 pkgs/development/r-modules/patches/WideLM.patch
 create mode 100644 pkgs/development/r-modules/patches/dbarts.patch
 create mode 100644 pkgs/development/r-modules/patches/gmatrix.patch
 create mode 100644 pkgs/development/r-modules/patches/gputools.patch
 create mode 100644 pkgs/development/r-modules/patches/magma_cuda_include.patch
 create mode 100644 pkgs/development/r-modules/patches/openssl.patch
 create mode 100644 pkgs/development/r-modules/patches/qtbase.patch
 create mode 100644 pkgs/development/r-modules/patches/rpud.patch
 create mode 100644 pkgs/development/r-modules/patches/spMC.patch
 create mode 100644 pkgs/development/r-modules/sources.nix

[nixlore: this patch is 1793322 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix
diff --git a/pkgs/development/r-modules/defaultOverrides.nix b/pkgs/development/r-modules/defaultOverrides.nix
diff --git a/pkgs/development/r-modules/generate_sources.R b/pkgs/development/r-modules/generate_sources.R
diff --git a/pkgs/development/r-modules/generic-builder.nix b/pkgs/development/r-modules/generic-builder.nix
diff --git a/pkgs/development/r-modules/maskedPackages.nix b/pkgs/development/r-modules/maskedPackages.nix
diff --git a/pkgs/development/r-modules/packagesRequireingX.nix b/pkgs/development/r-modules/packagesRequireingX.nix
diff --git a/pkgs/development/r-modules/packagesToSkipTests.nix b/pkgs/development/r-modules/packagesToSkipTests.nix
diff --git a/pkgs/development/r-modules/packagesWithBuildInputs.nix b/pkgs/development/r-modules/packagesWithBuildInputs.nix
diff --git a/pkgs/development/r-modules/packagesWithNativeBuildInputs.nix b/pkgs/development/r-modules/packagesWithNativeBuildInputs.nix
diff --git a/pkgs/development/r-modules/patches/BayesBridge.patch b/pkgs/development/r-modules/patches/BayesBridge.patch
diff --git a/pkgs/development/r-modules/patches/BayesBridge_cblas.patch b/pkgs/development/r-modules/patches/BayesBridge_cblas.patch
diff --git a/pkgs/development/r-modules/patches/BayesLogit.patch b/pkgs/development/r-modules/patches/BayesLogit.patch
diff --git a/pkgs/development/r-modules/patches/BayesLogit_cblas.patch b/pkgs/development/r-modules/patches/BayesLogit_cblas.patch
diff --git a/pkgs/development/r-modules/patches/BayesXsrc.patch b/pkgs/development/r-modules/patches/BayesXsrc.patch
diff --git a/pkgs/development/r-modules/patches/CARramps.patch b/pkgs/development/r-modules/patches/CARramps.patch
diff --git a/pkgs/development/r-modules/patches/EMCluster.patch b/pkgs/development/r-modules/patches/EMCluster.patch
diff --git a/pkgs/development/r-modules/patches/RAppArmor.patch b/pkgs/development/r-modules/patches/RAppArmor.patch
diff --git a/pkgs/development/r-modules/patches/Rserve.patch b/pkgs/development/r-modules/patches/Rserve.patch
diff --git a/pkgs/development/r-modules/patches/WideLM.patch b/pkgs/development/r-modules/patches/WideLM.patch
diff --git a/pkgs/development/r-modules/patches/dbarts.patch b/pkgs/development/r-modules/patches/dbarts.patch
diff --git a/pkgs/development/r-modules/patches/gmatrix.patch b/pkgs/development/r-modules/patches/gmatrix.patch
diff --git a/pkgs/development/r-modules/patches/gputools.patch b/pkgs/development/r-modules/patches/gputools.patch
diff --git a/pkgs/development/r-modules/patches/magma_cuda_include.patch b/pkgs/development/r-modules/patches/magma_cuda_include.patch
diff --git a/pkgs/development/r-modules/patches/openssl.patch b/pkgs/development/r-modules/patches/openssl.patch
diff --git a/pkgs/development/r-modules/patches/qtbase.patch b/pkgs/development/r-modules/patches/qtbase.patch
diff --git a/pkgs/development/r-modules/patches/rpud.patch b/pkgs/development/r-modules/patches/rpud.patch
diff --git a/pkgs/development/r-modules/patches/spMC.patch b/pkgs/development/r-modules/patches/spMC.patch
diff --git a/pkgs/development/r-modules/sources.nix b/pkgs/development/r-modules/sources.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/d462d82156d188b37797950d95929f167bcedd9f.patch
