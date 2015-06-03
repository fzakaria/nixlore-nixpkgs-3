From: "Michel Kuhlmann" <michel@kuhlmanns.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] r-modules: add render function to generate-cran-packages.R
Date: Wed, 03 Jun 2015 12:31:49 +0000
Message-ID: <8154.patch.9a1ee542c79f@nixpkgs.nixlore.dev>
In-Reply-To: <8154@nixpkgs.nixlore.dev>
References: <8154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8154/commits/9a1ee542c79f249838d0d6ce41874d6756d92d7a
X-GitHub-Login: michelk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/generate-cran-packages.R        | 31 +++++++++++++------
 1 file changed, 22 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/r-modules/generate-cran-packages.R b/pkgs/development/r-modules/generate-cran-packages.R
index 3510a2fa92ce..030d1ed52740 100644
--- a/pkgs/development/r-modules/generate-cran-packages.R
+++ b/pkgs/development/r-modules/generate-cran-packages.R
@@ -1,5 +1,6 @@
 library(data.table)
 library(parallel)
+library(jsonlite)
 cl <- makeCluster(10)
 options(repos=structure(c(CRAN="http://cran.rstudio.com/")))
 
@@ -13,9 +14,28 @@ nixPrefetch <- function(name, version) {
     # system(paste0("nix-hash --flat --base32 --type sha256 /nix/store/*", name, "_", version, ".tar.gz", "| head -n 1"), intern=TRUE)
 }
 
+unlines <- function(x) paste(x, collapse = "\n")
+render <- function(x) {
+  header <-
+    unlines(
+      c("# This file is generated from generate-cran-packages.R. DO NOT EDIT."
+       ,"# Execute the following command to update the file."
+       ,"#"
+       ,"# Rscript generate-cran-packages.R > cran-packages.nix"
+       ,""))
+  nixExr <-
+    unlines(
+      c("{ self, derive }: with self; {"
+       ,unlines(x)
+       ,"}"
+        )
+    )
+}
+
 formatPackage <- function(name, version, sha256, depends, imports, linkingTo, knownPackages) {
     attr <- gsub(".", "_", name, fixed=TRUE)
     if (is.na(depends)) depends <- "";
+    if (is.na(imports)) imports <- "";
     depends <- unlist(strsplit(depends, split="[ \t\n]*,[ \t\n]*", fixed=FALSE))
     depends <- c(depends, unlist(strsplit(imports, split="[ \t\n]*,[ \t\n]*", fixed=FALSE)))
     depends <- c(depends, unlist(strsplit(linkingTo, split="[ \t\n]*,[ \t\n]*", fixed=FALSE)))
@@ -34,15 +54,8 @@ pkgs <- pkgs[order(Package)]
 pkgs$sha256 <- parApply(cl, pkgs, 1, function(p) nixPrefetch(p[1], p[2]))
 knownPackages <- unique(pkgs$Package)
 
-nix <- apply(pkgs, 1, function(p) formatPackage(p[1], p[2], p[18], p[4], p[5], p[6], knownPackages))
+nix <- apply(pkgs, 1, function(p) formatPackage(p[[1]], p[[2]], p[[18]], p[[4]], p[[5]], p[[6]], knownPackages))
 
-cat("# This file is generated from generate-cran-packages.R. DO NOT EDIT.\n")
-cat("# Execute the following command to update the file.\n")
-cat("#\n")
-cat("# Rscript generate-cran-packages.R > cran-packages.nix\n")
-cat("\n")
-cat("{ self, derive }: with self; {\n")
-cat(paste(nix, collapse="\n"), "\n")
-cat("}\n")
+cat(render(nix))
 
 stopCluster(cl)
