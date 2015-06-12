From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] generate-cran-packages: make executable
Date: Fri, 12 Jun 2015 00:46:26 +0000
Message-ID: <8298.patch.9bb5e7edbdbe@nixpkgs.nixlore.dev>
In-Reply-To: <8298@nixpkgs.nixlore.dev>
References: <8298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8298/commits/9bb5e7edbdbe4631a4129f3fc0da2d52c30cd9bd
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/generate-cran-packages.R | 2 ++
 1 file changed, 2 insertions(+)
 mode change 100644 => 100755 pkgs/development/r-modules/generate-cran-packages.R

diff --git a/pkgs/development/r-modules/generate-cran-packages.R b/pkgs/development/r-modules/generate-cran-packages.R
old mode 100644
new mode 100755
index 3510a2fa92ce..ad6c103513fd
--- a/pkgs/development/r-modules/generate-cran-packages.R
+++ b/pkgs/development/r-modules/generate-cran-packages.R
@@ -1,3 +1,5 @@
+#!/usr/bin/env Rscript
+
 library(data.table)
 library(parallel)
 cl <- makeCluster(10)
