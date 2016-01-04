From: "Jeffrey David Johnson" <jefdaj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add Bioconductor data packages, update all R packages, and add a shell script to automate future updates (may need debugging).
Date: Mon, 04 Jan 2016 21:44:22 +0000
Message-ID: <12145.patch.895e2132b9a5@nixpkgs.nixlore.dev>
In-Reply-To: <12145@nixpkgs.nixlore.dev>
References: <12145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12145/commits/895e2132b9a56a80c8b8146ad9884fac70c8102b
X-GitHub-Login: jefdaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-annotation-packages.nix    |   902 +
 .../r-modules/bioc-experiment-packages.nix    |   264 +
 pkgs/development/r-modules/bioc-packages.nix  |  2212 ++-
 pkgs/development/r-modules/cran-packages.nix  | 15219 ++++++++--------
 pkgs/development/r-modules/default.nix        |  2089 +--
 .../r-modules/generate-r-packages.R           |    69 -
 pkgs/development/r-modules/generate-shell.nix |    16 -
 .../r-modules/irkernel-packages.nix           |    12 +-
 .../development/r-modules/update-r-packages.R |    74 +
 .../r-modules/update-r-packages.nix           |    17 +
 .../r-modules/update-r-packages.sh            |   261 +
 11 files changed, 11053 insertions(+), 10082 deletions(-)
 create mode 100644 pkgs/development/r-modules/bioc-annotation-packages.nix
 create mode 100644 pkgs/development/r-modules/bioc-experiment-packages.nix
 delete mode 100755 pkgs/development/r-modules/generate-r-packages.R
 delete mode 100644 pkgs/development/r-modules/generate-shell.nix
 create mode 100755 pkgs/development/r-modules/update-r-packages.R
 create mode 100644 pkgs/development/r-modules/update-r-packages.nix
 create mode 100755 pkgs/development/r-modules/update-r-packages.sh

[nixlore: this patch is 2985876 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-annotation-packages.nix b/pkgs/development/r-modules/bioc-annotation-packages.nix
diff --git a/pkgs/development/r-modules/bioc-experiment-packages.nix b/pkgs/development/r-modules/bioc-experiment-packages.nix
diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix
diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
diff --git a/pkgs/development/r-modules/generate-r-packages.R b/pkgs/development/r-modules/generate-r-packages.R
diff --git a/pkgs/development/r-modules/generate-shell.nix b/pkgs/development/r-modules/generate-shell.nix
diff --git a/pkgs/development/r-modules/irkernel-packages.nix b/pkgs/development/r-modules/irkernel-packages.nix
diff --git a/pkgs/development/r-modules/update-r-packages.R b/pkgs/development/r-modules/update-r-packages.R
diff --git a/pkgs/development/r-modules/update-r-packages.nix b/pkgs/development/r-modules/update-r-packages.nix
diff --git a/pkgs/development/r-modules/update-r-packages.sh b/pkgs/development/r-modules/update-r-packages.sh

The whole patch: https://github.com/NixOS/nixpkgs/commit/895e2132b9a56a80c8b8146ad9884fac70c8102b.patch
