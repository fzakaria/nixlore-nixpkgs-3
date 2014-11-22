From: "taku0" <mxxouy6x3m_github@tatapa.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] cran-packages: renamed the files from camelCase to kebab-case
Date: Sat, 22 Nov 2014 02:40:18 +0000
Message-ID: <5078.patch.27bc8c565c19@nixpkgs.nixlore.dev>
In-Reply-To: <5078@nixpkgs.nixlore.dev>
References: <5078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5078/commits/27bc8c565c19061679d9bd2bc0f08cdce1b7fa89
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/cran-packages.nix  |  12 +-
 .../r-modules/default-overrides.nix           | 148 +++++++++
 .../r-modules/defaultOverrides.nix            | 148 ---------
 pkgs/development/r-modules/generate-sources.R |  43 +++
 pkgs/development/r-modules/generate_sources.R |  43 ---
 .../development/r-modules/masked-packages.nix | 290 ++++++++++++++++++
 pkgs/development/r-modules/maskedPackages.nix | 290 ------------------
 .../r-modules/packages-requireing-x.nix       | 204 ++++++++++++
 .../r-modules/packages-to-skip-tests.nix      |   6 +
 .../r-modules/packages-with-build-inputs.nix  |  37 +++
 .../packages-with-native-build-inputs.nix     | 117 +++++++
 .../r-modules/packagesRequireingX.nix         | 204 ------------
 .../r-modules/packagesToSkipTests.nix         |   6 -
 .../r-modules/packagesWithBuildInputs.nix     |  37 ---
 .../packagesWithNativeBuildInputs.nix         | 117 -------
 15 files changed, 851 insertions(+), 851 deletions(-)
 create mode 100644 pkgs/development/r-modules/default-overrides.nix
 delete mode 100644 pkgs/development/r-modules/defaultOverrides.nix
 create mode 100644 pkgs/development/r-modules/generate-sources.R
 delete mode 100644 pkgs/development/r-modules/generate_sources.R
 create mode 100644 pkgs/development/r-modules/masked-packages.nix
 delete mode 100644 pkgs/development/r-modules/maskedPackages.nix
 create mode 100644 pkgs/development/r-modules/packages-requireing-x.nix
 create mode 100644 pkgs/development/r-modules/packages-to-skip-tests.nix
 create mode 100644 pkgs/development/r-modules/packages-with-build-inputs.nix
 create mode 100644 pkgs/development/r-modules/packages-with-native-build-inputs.nix
 delete mode 100644 pkgs/development/r-modules/packagesRequireingX.nix
 delete mode 100644 pkgs/development/r-modules/packagesToSkipTests.nix
 delete mode 100644 pkgs/development/r-modules/packagesWithBuildInputs.nix
 delete mode 100644 pkgs/development/r-modules/packagesWithNativeBuildInputs.nix

diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix
index 73e2828c6c09..11677e7c6ef1 100644
--- a/pkgs/development/r-modules/cran-packages.nix
+++ b/pkgs/development/r-modules/cran-packages.nix
@@ -132,10 +132,10 @@ let
     in
       builtins.listToAttrs nameValuePairs;
 
-  packagesWithNativeBuildInputs = import ./packagesWithNativeBuildInputs.nix pkgs;
-  packagesWithBuildInputs = import ./packagesWithBuildInputs.nix pkgs;
-  packagesRequireingX = import ./packagesRequireingX.nix;
-  packagesToSkipTests = import ./packagesToSkipTests.nix;
+  packagesWithNativeBuildInputs = import ./packages-with-native-build-inputs.nix pkgs;
+  packagesWithBuildInputs = import ./packages-with-build-inputs.nix pkgs;
+  packagesRequireingX = import ./packages-requireing-x.nix;
+  packagesToSkipTests = import ./packages-to-skip-tests.nix;
 
   defaultOverrides = old: new:
     let old0 = old; in
@@ -145,7 +145,7 @@ let
       old3 = old2 // (overrideNativeBuildInputs packagesWithNativeBuildInputs old2);
       old4 = old3 // (overrideBuildInputs packagesWithBuildInputs old3);
       old = old4;
-    in old // (import ./defaultOverrides.nix overrideDerivation pkgs old new);
+    in old // (import ./default-overrides.nix overrideDerivation pkgs old new);
 
 
   # Recursive override pattern.
@@ -154,7 +154,7 @@ let
   # packages in `_self` may depends on overridden packages.
   overridden = (defaultOverrides _self self) // overrides;
 
-  maskedPackages = import ./maskedPackages.nix;
+  maskedPackages = import ./masked-packages.nix;
   masked = removeAttrs overridden maskedPackages;
 
   self = masked;
diff --git a/pkgs/development/r-modules/default-overrides.nix b/pkgs/development/r-modules/default-overrides.nix
new file mode 100644
index 000000000000..bca7846b39b1
--- /dev/null
+++ b/pkgs/development/r-modules/default-overrides.nix
@@ -0,0 +1,148 @@
+overrideDerivation: pkgs: old: new: {
+  RcppArmadillo = overrideDerivation old.RcppArmadillo (attrs: {
+    patchPhase = "patchShebangs configure";
+  });
+
+  rpf = overrideDerivation old.rpf (attrs: {
+    patchPhase = "patchShebangs configure";
+  });
+
+  BayesXsrc = overrideDerivation old.BayesXsrc (attrs: {
+    patches = [ ./patches/BayesXsrc.patch ];
+  });
+
+  rJava = overrideDerivation old.rJava (attrs: {
+    preConfigure = ''
+      export JAVA_CPPFLAGS=-I${pkgs.jdk}/include/
+      export JAVA_HOME=${pkgs.jdk}
+    '';
+  });
+
+  JavaGD = overrideDerivation old.JavaGD (attrs: {
+    preConfigure = ''
+      export JAVA_CPPFLAGS=-I${pkgs.jdk}/include/
+      export JAVA_HOME=${pkgs.jdk}
+    '';
+  });
+
+  Mposterior = overrideDerivation old.Mposterior (attrs: {
+    PKG_LIBS = "-L${pkgs.atlas}/lib -lf77blas -latlas";
+  });
+
+  qtbase = overrideDerivation old.qtbase (attrs: {
+    patches = [ ./patches/qtbase.patch ];
+  });
+
+  Rmpi = overrideDerivation old.Rmpi (attrs: {
+    configureFlags = [
+      "--with-Rmpi-type=OPENMPI"
+    ];
+  });
+
+  npRmpi = overrideDerivation old.npRmpi (attrs: {
+    configureFlags = [
+      "--with-Rmpi-type=OPENMPI"
+    ];
+  });
+
+  Rmpfr = overrideDerivation old.Rmpfr (attrs: {
+    configureFlags = [
+      "--with-mpfr-include=${pkgs.mpfr}/include"
+    ];
+  });
+
+  RVowpalWabbit = overrideDerivation old.RVowpalWabbit (attrs: {
+    configureFlags = [
+      "--with-boost=${pkgs.boost.dev}" "--with-boost-libdir=${pkgs.boost.lib}/lib"
+    ];
+  });
+
+  RAppArmor = overrideDerivation old.RAppArmor (attrs: {
+    patches = [ ./patches/RAppArmor.patch ];
+    LIBAPPARMOR_HOME = "${pkgs.apparmor}";
+  });
+
+  RMySQL = overrideDerivation old.RMySQL (attrs: {
+    configureFlags = [
+      "--with-mysql-dir=${pkgs.mysql}"
+    ];
+  });
+
+  slfm = overrideDerivation old.slfm (attrs: {
+    PKG_LIBS = "-L${pkgs.atlas}/lib -lf77blas -latlas";
+  });
+
+  SamplerCompare = overrideDerivation old.SamplerCompare (attrs: {
+    PKG_LIBS = "-L${pkgs.atlas}/lib -lf77blas -latlas";
+  });
+
+  gputools = overrideDerivation old.gputools (attrs: {
+    patches = [ ./patches/gputools.patch ];
+    CUDA_HOME = "${pkgs.cudatoolkit}";
+  });
+
+  CARramps = overrideDerivation old.CARramps (attrs: {
+    patches = [ ./patches/CARramps.patch ];
+    configureFlags = [
+      "--with-cuda-home=${pkgs.cudatoolkit}"
+    ];
+  });
+
+  gmatrix = overrideDerivation old.gmatrix (attrs: {
+    patches = [ ./patches/gmatrix.patch ];
+    CUDA_LIB_PATH = "${pkgs.cudatoolkit}/lib64";
+    R_INC_PATH = "${pkgs.R}/lib/R/include";
+    CUDA_INC_PATH = "${pkgs.cudatoolkit}/usr_include";
+  });
+
+  rpud = overrideDerivation old.rpud (attrs: {
+    patches = [ ./patches/rpud.patch ];
+    CUDA_HOME = "${pkgs.cudatoolkit}";
+  });
+
+  WideLM = overrideDerivation old.WideLM (attrs: {
+    patches = [ ./patches/WideLM.patch ];
+    configureFlags = [
+      "--with-cuda-home=${pkgs.cudatoolkit}"
+    ];
+  });
+
+  EMCluster = overrideDerivation old.EMCluster (attrs: {
+    patches = [ ./patches/EMCluster.patch ];
+  });
+
+  spMC = overrideDerivation old.spMC (attrs: {
+    patches = [ ./patches/spMC.patch ];
+  });
+
+  BayesLogit = overrideDerivation old.BayesLogit (attrs: {
+    patches = [ ./patches/BayesLogit.patch ];
+  });
+
+  BayesBridge = overrideDerivation old.BayesBridge (attrs: {
+    patches = [ ./patches/BayesBridge.patch ];
+  });
+
+  dbarts = overrideDerivation old.dbarts (attrs: {
+    patches = [ ./patches/dbarts.patch ];
+  });
+
+  openssl = overrideDerivation old.openssl (attrs: {
+    patches = [ ./patches/openssl.patch ];
+    OPENSSL_HOME = "${pkgs.openssl}";
+  });
+
+  Rserve = overrideDerivation old.Rserve (attrs: {
+    patches = [ ./patches/Rserve.patch ];
+    configureFlags = [
+      "--with-server" "--with-client"
+    ];
+  });
+
+  nloptr = overrideDerivation old.nloptr (attrs: {
+    configureFlags = [
+      "--with-nlopt-cflags=-I${pkgs.nlopt}/include"
+      "--with-nlopt-libs='-L${pkgs.nlopt}/lib -lnlopt_cxx -lm'"
+    ];
+  });
+}
diff --git a/pkgs/development/r-modules/defaultOverrides.nix b/pkgs/development/r-modules/defaultOverrides.nix
deleted file mode 100644
index bca7846b39b1..000000000000
--- a/pkgs/development/r-modules/defaultOverrides.nix
+++ /dev/null
@@ -1,148 +0,0 @@
-overrideDerivation: pkgs: old: new: {
-  RcppArmadillo = overrideDerivation old.RcppArmadillo (attrs: {
-    patchPhase = "patchShebangs configure";
-  });
-
-  rpf = overrideDerivation old.rpf (attrs: {
-    patchPhase = "patchShebangs configure";
-  });
-
-  BayesXsrc = overrideDerivation old.BayesXsrc (attrs: {
-    patches = [ ./patches/BayesXsrc.patch ];
-  });
-
-  rJava = overrideDerivation old.rJava (attrs: {
-    preConfigure = ''
-      export JAVA_CPPFLAGS=-I${pkgs.jdk}/include/
-      export JAVA_HOME=${pkgs.jdk}
-    '';
-  });
-
-  JavaGD = overrideDerivation old.JavaGD (attrs: {
-    preConfigure = ''
-      export JAVA_CPPFLAGS=-I${pkgs.jdk}/include/
-      export JAVA_HOME=${pkgs.jdk}
-    '';
-  });
-
-  Mposterior = overrideDerivation old.Mposterior (attrs: {
-    PKG_LIBS = "-L${pkgs.atlas}/lib -lf77blas -latlas";
-  });
-
-  qtbase = overrideDerivation old.qtbase (attrs: {
-    patches = [ ./patches/qtbase.patch ];
-  });
-
-  Rmpi = overrideDerivation old.Rmpi (attrs: {
-    configureFlags = [
-      "--with-Rmpi-type=OPENMPI"
-    ];
-  });
-
-  npRmpi = overrideDerivation old.npRmpi (attrs: {
-    configureFlags = [
-      "--with-Rmpi-type=OPENMPI"
-    ];
-  });
-
-  Rmpfr = overrideDerivation old.Rmpfr (attrs: {
-    configureFlags = [
-      "--with-mpfr-include=${pkgs.mpfr}/include"
-    ];
-  });
-
-  RVowpalWabbit = overrideDerivation old.RVowpalWabbit (attrs: {
-    configureFlags = [
-      "--with-boost=${pkgs.boost.dev}" "--with-boost-libdir=${pkgs.boost.lib}/lib"
-    ];
-  });
-
-  RAppArmor = overrideDerivation old.RAppArmor (attrs: {
-    patches = [ ./patches/RAppArmor.patch ];
-    LIBAPPARMOR_HOME = "${pkgs.apparmor}";
-  });
-
-  RMySQL = overrideDerivation old.RMySQL (attrs: {
-    configureFlags = [
-      "--with-mysql-dir=${pkgs.mysql}"
-    ];
-  });
-
-  slfm = overrideDerivation old.slfm (attrs: {
-    PKG_LIBS = "-L${pkgs.atlas}/lib -lf77blas -latlas";
-  });
-
-  SamplerCompare = overrideDerivation old.SamplerCompare (attrs: {
-    PKG_LIBS = "-L${pkgs.atlas}/lib -lf77blas -latlas";
-  });
-
-  gputools = overrideDerivation old.gputools (attrs: {
-    patches = [ ./patches/gputools.patch ];
-    CUDA_HOME = "${pkgs.cudatoolkit}";
-  });
-
-  CARramps = overrideDerivation old.CARramps (attrs: {
-    patches = [ ./patches/CARramps.patch ];
-    configureFlags = [
-      "--with-cuda-home=${pkgs.cudatoolkit}"
-    ];
-  });
-
-  gmatrix = overrideDerivation old.gmatrix (attrs: {
-    patches = [ ./patches/gmatrix.patch ];
-    CUDA_LIB_PATH = "${pkgs.cudatoolkit}/lib64";
-    R_INC_PATH = "${pkgs.R}/lib/R/include";
-    CUDA_INC_PATH = "${pkgs.cudatoolkit}/usr_include";
-  });
-
-  rpud = overrideDerivation old.rpud (attrs: {
-    patches = [ ./patches/rpud.patch ];
-    CUDA_HOME = "${pkgs.cudatoolkit}";
-  });
-
-  WideLM = overrideDerivation old.WideLM (attrs: {
-    patches = [ ./patches/WideLM.patch ];
-    configureFlags = [
-      "--with-cuda-home=${pkgs.cudatoolkit}"
-    ];
-  });
-
-  EMCluster = overrideDerivation old.EMCluster (attrs: {
-    patches = [ ./patches/EMCluster.patch ];
-  });
-
-  spMC = overrideDerivation old.spMC (attrs: {
-    patches = [ ./patches/spMC.patch ];
-  });
-
-  BayesLogit = overrideDerivation old.BayesLogit (attrs: {
-    patches = [ ./patches/BayesLogit.patch ];
-  });
-
-  BayesBridge = overrideDerivation old.BayesBridge (attrs: {
-    patches = [ ./patches/BayesBridge.patch ];
-  });
-
-  dbarts = overrideDerivation old.dbarts (attrs: {
-    patches = [ ./patches/dbarts.patch ];
-  });
-
-  openssl = overrideDerivation old.openssl (attrs: {
-    patches = [ ./patches/openssl.patch ];
-    OPENSSL_HOME = "${pkgs.openssl}";
-  });
-
-  Rserve = overrideDerivation old.Rserve (attrs: {
-    patches = [ ./patches/Rserve.patch ];
-    configureFlags = [
-      "--with-server" "--with-client"
-    ];
-  });
-
-  nloptr = overrideDerivation old.nloptr (attrs: {
-    configureFlags = [
-      "--with-nlopt-cflags=-I${pkgs.nlopt}/include"
-      "--with-nlopt-libs='-L${pkgs.nlopt}/lib -lnlopt_cxx -lm'"
-    ];
-  });
-}
diff --git a/pkgs/development/r-modules/generate-sources.R b/pkgs/development/r-modules/generate-sources.R
new file mode 100644
index 000000000000..903be06f7d05
--- /dev/null
+++ b/pkgs/development/r-modules/generate-sources.R
@@ -0,0 +1,43 @@
+library(data.table)
+library(parallel)
+cl <- makeCluster(10)
+options(repos=structure(c(CRAN="http://cran.rstudio.com/")))
+
+nixPrefetch <- function(name, version) {
+    system(paste0("nix-prefetch-url --type sha256 http://cran.rstudio.com/src/contrib/", name, "_", version, ".tar.gz"), intern=TRUE)
+    # system(paste0("nix-hash --flat --base32 --type sha256 /nix/store/*", name, "_", version, ".tar.gz", "| head -n 1"), intern=TRUE)
+}
+
+formatPackage <- function(name, version, sha256, depends, imports, linkingTo, knownPackages) {
+    attr <- gsub(".", "_", name, fixed=TRUE)
+    if (is.na(depends)) depends <- "";
+    depends <- unlist(strsplit(depends, split="[ \t\n]*,[ \t\n]*", fixed=FALSE))
+    depends <- c(depends, unlist(strsplit(imports, split="[ \t\n]*,[ \t\n]*", fixed=FALSE)))
+    depends <- c(depends, unlist(strsplit(linkingTo, split="[ \t\n]*,[ \t\n]*", fixed=FALSE)))
+    depends <- sapply(depends, gsub, pattern="([^ \t\n(]+).*", replacement="\\1")
+    depends <- depends[depends %in% knownPackages]
+    depends <- sapply(depends, gsub, pattern=".", replacement="_", fixed=TRUE)
+    depends <- paste(depends, collapse=" ")
+    paste0(attr, " = derive { name=\"", name, "\"; version=\"", version, "\"; sha256=\"", sha256, "\"; depends=[", depends, "]; };")
+}
+
+clusterExport(cl, c("nixPrefetch"))
+
+pkgs <- as.data.table(available.packages(filters=c("R_version", "OS_type", "CRAN", "duplicates")))
+pkgs <- subset(pkgs, Repository=="http://cran.rstudio.com/src/contrib")
+pkgs <- pkgs[order(Package)]
+pkgs$sha256 <- parApply(cl, pkgs, 1, function(p) nixPrefetch(p[1], p[2]))
+knownPackages <- unique(pkgs$Package)
+
+nix <- apply(pkgs, 1, function(p) formatPackage(p[1], p[2], p[18], p[4], p[5], p[6], knownPackages))
+
+cat("# This file is generated from generate_sources.R. DO NOT EDIT.\n")
+cat("# Execute the following command to update the file.\n")
+cat("#\n")
+cat("# Rscript generate_sources.R > sources.nix\n")
+cat("\n")
+cat("{ self, derive }: with self; {\n")
+cat(paste(nix, collapse="\n"), "\n")
+cat("}\n")
+
+stopCluster(cl)
diff --git a/pkgs/development/r-modules/generate_sources.R b/pkgs/development/r-modules/generate_sources.R
deleted file mode 100644
index 903be06f7d05..000000000000
--- a/pkgs/development/r-modules/generate_sources.R
+++ /dev/null
@@ -1,43 +0,0 @@
-library(data.table)
-library(parallel)
-cl <- makeCluster(10)
-options(repos=structure(c(CRAN="http://cran.rstudio.com/")))
-
-nixPrefetch <- function(name, version) {
-    system(paste0("nix-prefetch-url --type sha256 http://cran.rstudio.com/src/contrib/", name, "_", version, ".tar.gz"), intern=TRUE)
-    # system(paste0("nix-hash --flat --base32 --type sha256 /nix/store/*", name, "_", version, ".tar.gz", "| head -n 1"), intern=TRUE)
-}
-
-formatPackage <- function(name, version, sha256, depends, imports, linkingTo, knownPackages) {
-    attr <- gsub(".", "_", name, fixed=TRUE)
-    if (is.na(depends)) depends <- "";
-    depends <- unlist(strsplit(depends, split="[ \t\n]*,[ \t\n]*", fixed=FALSE))
-    depends <- c(depends, unlist(strsplit(imports, split="[ \t\n]*,[ \t\n]*", fixed=FALSE)))
-    depends <- c(depends, unlist(strsplit(linkingTo, split="[ \t\n]*,[ \t\n]*", fixed=FALSE)))
-    depends <- sapply(depends, gsub, pattern="([^ \t\n(]+).*", replacement="\\1")
-    depends <- depends[depends %in% knownPackages]
-    depends <- sapply(depends, gsub, pattern=".", replacement="_", fixed=TRUE)
-    depends <- paste(depends, collapse=" ")
-    paste0(attr, " = derive { name=\"", name, "\"; version=\"", version, "\"; sha256=\"", sha256, "\"; depends=[", depends, "]; };")
-}
-
-clusterExport(cl, c("nixPrefetch"))
-
-pkgs <- as.data.table(available.packages(filters=c("R_version", "OS_type", "CRAN", "duplicates")))
-pkgs <- subset(pkgs, Repository=="http://cran.rstudio.com/src/contrib")
-pkgs <- pkgs[order(Package)]
-pkgs$sha256 <- parApply(cl, pkgs, 1, function(p) nixPrefetch(p[1], p[2]))
-knownPackages <- unique(pkgs$Package)
-
-nix <- apply(pkgs, 1, function(p) formatPackage(p[1], p[2], p[18], p[4], p[5], p[6], knownPackages))
-
-cat("# This file is generated from generate_sources.R. DO NOT EDIT.\n")
-cat("# Execute the following command to update the file.\n")
-cat("#\n")
-cat("# Rscript generate_sources.R > sources.nix\n")
-cat("\n")
-cat("{ self, derive }: with self; {\n")
-cat(paste(nix, collapse="\n"), "\n")
-cat("}\n")
-
-stopCluster(cl)
diff --git a/pkgs/development/r-modules/masked-packages.nix b/pkgs/development/r-modules/masked-packages.nix
new file mode 100644
index 000000000000..68f3a5c809f1
--- /dev/null
+++ b/pkgs/development/r-modules/masked-packages.nix
@@ -0,0 +1,290 @@
+# Packages which cannot be installed due to lack of dependencies or other reasons.
+[
+  # sort -t '#' -k 2
+
+  "rpanel" # I could not make Tcl to recognize BWidget. HELP WANTED!
+  "Actigraphy" # SDMTools.so: undefined symbol: X
+  "MigClim" # SDMTools.So: Undefined Symbol: X
+  "PatternClass" # SDMTools.So: Undefined Symbol: X
+  "lefse" # SDMTools.so: undefined symbol: X
+  "raincpc" # SDMTools.so: undefined symbol: X
+  "rainfreq" # SDMTools.so: undefined symbol: X
+  "CARrampsOcl" # depends on OpenCL
+  "RGA" # jsonlite.so: undefined symbol: XXX
+  "RSiteCatalyst" # jsonlite.so: undefined symbol: XXX
+  "RSocrata" # jsonlite.so: undefined symbol: XXX
+  "SGP" # jsonlite.so: undefined symbol: XXX
+  "SocialMediaMineR" # jsonlite.so: undefined symbol: XXX
+  "WikipediR" # jsonlite.so: undefined symbol: XXX
+  "alm" # jsonlite.so: undefined symbol: XXX
+  "archivist" # jsonlite.so: undefined symbol: XXX
+  "bold" # jsonlite.so: undefined symbol: XXX
+  "enigma" # jsonlite.so: undefined symbol: XXX
+  "exCon" # jsonlite.so: undefined symbol: XXX
+  "gender" # jsonlite.so: undefined symbol: XXX
+  "jSonarR" # jsonlite.so: undefined symbol: XXX
+  "leafletR" # jsonlite.so: undefined symbol: XXX
+  "opencpu" # jsonlite.so: undefined symbol: XXX
+  "pdfetch" # jsonlite.so: undefined symbol: XXX
+  "polidata" # jsonlite.so: undefined symbol: XXX
+  "pollstR" # jsonlite.so: undefined symbol: XXX
+  "rHealthDataGov" # jsonlite.so: undefined symbol: XXX
+  "rWBclimate" # jsonlite.so: undefined symbol: XXX
+  "rbison" # jsonlite.so: undefined symbol: XXX
+  "rinat" # jsonlite.so: undefined symbol: XXX
+  "rjstat" # jsonlite.so: undefined symbol: XXX
+  "rmongodb" # jsonlite.so: undefined symbol: XXX
+  "rnoaa" # jsonlite.so: undefined symbol: XXX
+  "rsunlight" # jsonlite.so: undefined symbol: XXX
+  "slackr" # jsonlite.so: undefined symbol: XXX
+  "webutils" # jsonlite.so: undefined symbol: XXX
+  "HPO" # requires AnnotationDbi
+  "HPO.db" # requires AnnotationDbi
+  "HPO_db" # requires AnnotationDbi
+  "msarc" # requires AnnotationDbi
+  "ppiPre" # requires AnnotationDbi
+  "RobLox" # requires Biobase
+  "RobLoxBioC" # requires Biobase
+  "compendiumdb" # requires Biobase
+  "ktspair" # requires Biobase
+  "permGPU" # requires Biobase
+  "propOverlap" # requires Biobase
+  "GExMap" # requires Biobase and multtest
+  "IsoGene" # requires Biobase, and affy
+  "mGSZ" # requires Biobase, and limma
+  "NCmisc" # requires BiocInstaller
+  "RADami" # requires Biostrings
+  "RAPIDR" # requires Biostrings, Rsamtools, and GenomicRanges
+  "SimRAD" # requires Biostrings, and ShortRead
+  "SeqFeatR" # requires Biostrings, qvalue, and widgetTools
+  "OpenCL" # requires CL/opencl.h
+  "cplexAPI" # requires CPLEX
+  "CHAT" # requires DNAcopy
+  "PSCBS" # requires DNAcopy
+  "ParDNAcopy" # requires DNAcopy
+  "Rcell" # requires EBImage
+  "RockFab" # requires EBImage
+  "gitter" # requires EBImage
+  "rggobi" # requires GGobi
+  "BiSEp" # requires GOSemSim, GO.db, and org.Hs.eg.db
+  "PubMedWordcloud" # requires GOsummaries
+  "ExomeDepth" # requires GenomicRanges, and Rsamtools
+  "HPOSim" # requires HPO_db
+  "HTSDiff" # requires HTSCluster
+  "RAM" # requires Heatplus
+  "RcppRedis" # requires Hiredis
+  "MSIseq" # requires IRanges
+  "SNPtools" # requires IRanges, GenomicRanges, Biostrings, and Rsamtools
+  "interval" # requires Icens
+  "PhViD" # requires LBE
+  "rLindo" # requires LINDO API
+  "magma" # requires MAGMA
+  "HiPLARM" # requires MAGMA or PLASMA
+  "bigGP" # requires MPI running. HELP WANTED!
+  "doMPI" # requires MPI running. HELP WANTED!
+  "metaMix" # requires MPI running. HELP WANTED!
+  "pbdMPI" # requires MPI running. HELP WANTED!
+  "pmclust" # requires MPI running. HELP WANTED!
+  "MSeasyTkGUI" # requires MSeasyTkGUI
+  "bigpca" # requires NCmisc
+  "reader" # requires NCmisc
+  "ROracle" # requires OCI
+  "BRugs" # requires OpenBUGS
+  "smart" # requires PMA
+  "aroma_cn" # requires PSCBS
+  "aroma_core" # requires PSCBS
+  "RQuantLib" # requires QuantLib
+  "RSeed" # requires RBGL, and graph
+  "gRbase" # requires RBGL, and graph
+  "ora" # requires ROracle
+  "semiArtificial" # requires RSNNS
+  "branchLars" # requires Rgraphviz
+  "gcExplorer" # requires Rgraphviz
+  "hasseDiagram" # requires Rgraphviz
+  "hpoPlot" # requires Rgraphviz
+  "strum" # requires Rgraphviz
+  "dagbag" # requires Rlapack
+  "ltsk" # requires Rlapack and Rblas
+  "REBayes" # requires Rmosek
+  "LinRegInteractive" # requires Rpanel
+  "RVideoPoker" # requires Rpanel
+  "ArrayBin" # requires SAGx
+  "RSAP" # requires SAPNWRFCSDK
+  "DBKGrad" # requires SDD
+  "pubmed_mineR" # requires SSOAP
+  "ENA" # requires WGCNA
+  "GOGANPA" # requires WGCNA
+  "nettools" # requires WGCNA
+  "rneos" # requires XMLRPC
+  "demi" # requires affy, affxparser, and oligo
+  "KANT" # requires affy, and Biobase
+  "pathClass" # requires affy, and Biobase
+  "ACNE" # requires aroma_affymetrix
+  "NSA" # requires aroma_core
+  "aroma_affymetrix" # requires aroma_core
+  "calmate" # requires aroma_core
+  "beadarrayFilter" # requires beadarray
+  "PepPrep" # requires biomaRt
+  "oposSOM" # requires biomaRt
+  "snplist" # requires biomaRt
+  "FunctionalNetworks" # requires breastCancerVDX, and Biobase
+  "rJPSGCS" # requires chopsticks
+  "clpAPI" # requires clp
+  "pcaL1" # requires clp
+  "bmrm" # requires clpAPI
+  "sequenza" # requires copynumber
+  "Rcplex" # requires cplexAPI
+  "dcGOR" # requires dnet
+  "bcool" # requires doMPI
+  "GSAgm" # requires edgeR
+  "HTSCluster" # requires edgeR
+  "QuasiSeq" # requires edgeR
+  "SimSeq" # requires edgeR
+  "babel" # requires edgeR
+  "edgeRun" # requires edgeR
+  "BcDiag" # requires fabia
+  "superbiclust" # requires fabia
+  "curvHDR" # requires flowCore
+  "RbioRXN" # requires fmcsR, and KEGGREST
+  "LogisticDx" # requires gRbase
+  "gRain" # requires gRbase
+  "gRbase" # requires gRbase
+  "gRc" # requires gRbase
+  "gRim" # requires gRbase
+  "topologyGSA" # requires gRbase
+  "qdap" # requires gender
+  "orQA" # requires genefilter
+  "apmsWAPP" # requires genefilter, Biobase, multtest, edgeR, DESeq, and aroma.light
+  "miRtest" # requires globaltest, GlobalAncova, and limma
+  "PairViz" # requires graph
+  "eulerian" # requires graph
+  "gRapHD" # requires graph
+  "msSurv" # requires graph
+  "RnavGraph" # requires graph, and RBGL
+  "iRefR" # requires graph, and RBGL
+  "pcalg" # requires graph, and RBGL
+  "protiq" # requires graph, and RBGL
+  "classGraph" # requires graph, and Rgraphviz
+  "epoc" # requires graph, and Rgraphviz
+  "gridGraphviz" # requires graph, and Rgraphviz
+  "ddepn" # requires graph, and genefilter
+  "gridDebug" # requires gridGraphviz
+  "DRI" # requires impute
+  "FAMT" # requires impute
+  "PMA" # requires impute
+  "WGCNA" # requires impute
+  "moduleColor" # requires impute
+  "samr" # requires impute
+  "swamp" # requires impute
+  "MetaDE" # requires impute, and Biobase
+  "FHtest" # requires interval
+  "RefFreeEWAS" # requires isva
+  "AntWeb" # requires leafletR
+  "ecoengine" # requires leafletR
+  "spocc" # requires leafletR
+  "sybilSBML" # requires libSBML
+  "RDieHarder" # requires libdieharder
+  "CORM" # requires limma
+  "DAAGbio" # requires limma
+  "DCGL" # requires limma
+  "GOsummaries" # requires limma
+  "SQDA" # requires limma
+  "metaMA" # requires limma
+  "plmDE" # requires limma
+  "RPPanalyzer" # requires limma, and Biobase
+  "PerfMeas" # requires limma, graph, and RBGL
+  "MAMA" # requires metaMA
+  "Rmosek" # requires mosek
+  "PCS" # requires multtest
+  "TcGSA" # requires multtest
+  "hddplot" # requires multtest
+  "mutoss" # requires multtest
+  "structSSI" # requires multtest
+  "mutossGUI" # requires mutoss
+  "Biograph" # requires mvna
+  "MSeasy" # requires mzR, and xcms
+  "x_ent" # requires opencpu
+  "pbdBASE" # requires pbdMPI
+  "pbdDEMO" # requires pbdMPI
+  "pbdDMAT" # requires pbdMPI
+  "pbdSLAP" # requires pbdMPI
+  "LOST" # requires pcaMethods
+  "multiDimBio" # requires pcaMethods
+  "crmn" # requires pcaMethods, and Biobase
+  "imputeLCMD" # requires pcaMethods, and impute
+  "MEET" # requires pcaMethods, and seqLogo
+  "qtlnet" # requires pcalg
+  "SigTree" # requires phyloseq
+  "saps" # requires piano, and survcomp
+  "sgof" # requires plot2D
+  "surveillance" # requires polyCub
+  "aLFQ" # requires protiq
+  "NLPutils" # requires qdap
+  "NBPSeq" # requires qvalue
+  "RSNPset" # requires qvalue
+  "evora" # requires qvalue
+  "isva" # requires qvalue
+  "pi0" # requires qvalue
+  "CrypticIBDcheck" # requires rJPSGCS
+  "PKgraph" # requires rggobi
+  "SeqGrapheR" # requires rggobi
+  "beadarrayMSV" # requires rggobi
+  "clusterfly" # requires rggobi
+  "HierO" # requires rneos
+  "fPortfolio" # requires rneos
+  "GUIDE" # requires rpanel
+  "SDD" # requires rpanel
+  "biotools" # requires rpanel
+  "erpR" # requires rpanel
+  "gamlss_demo" # requires rpanel
+  "lgcp" # requires rpanel
+  "optBiomarker" # requires rpanel
+  "soilphysics" # requires rpanel
+  "vows" # requires rpanel
+  "PCGSE" # requires safe
+  "DepthProc" # requires samr
+  "netClass" # requires samr
+  "RcmdrPlugin_seeg" # requires seeg
+  "EMA" # requires siggenes, affy, multtest, gcrma, biomaRt, and AnnotationDbi
+  "GeneticTools" # requires snpStats
+  "snpEnrichment" # requires snpStats
+  "snpStatsWriter" # requires snpStats
+  "wgsea" # requires snpStats
+  "rysgran" # requires soiltexture
+  "DSpat" # requires spatstat
+  "Digiroo2" # requires spatstat
+  "ETAS" # requires spatstat
+  "GriegSmith" # requires spatstat
+  "RImageJROI" # requires spatstat
+  "SGCS" # requires spatstat
+  "SpatialVx" # requires spatstat
+  "adaptsmoFMRI" # requires spatstat
+  "ads" # requires spatstat
+  "aoristic" # requires spatstat
+  "dbmss" # requires spatstat
+  "dixon" # requires spatstat
+  "dpcR" # requires spatstat
+  "ecespa" # requires spatstat
+  "ecospat" # requires spatstat
+  "intamapInteractive" # requires spatstat
+  "latticeDensity" # requires spatstat
+  "polyCub" # requires spatstat
+  "seeg" # requires spatstat
+  "siar" # requires spatstat
+  "siplab" # requires spatstat
+  "sparr" # requires spatstat
+  "spatialsegregation" # requires spatstat
+  "stpp" # requires spatstat
+  "trip" # requires spatstat
+  "dnet" # requires supraHex, graph, Rgraphviz, and Biobase
+  "plsRcox" # requires survcomp
+  "rsig" # requires survcomp
+  "ttScreening" # requires sva, and limma
+  "cudaBayesreg" # requres Rmath
+  "taxize" # requres bold
+  "rsprng" # requres sprng
+  "RNeXML" # requres taxize
+  "TR8" # requres taxize
+  "bdvis" # requres taxize
+  "evobiR" # requres taxiz
+]
diff --git a/pkgs/development/r-modules/maskedPackages.nix b/pkgs/development/r-modules/maskedPackages.nix
deleted file mode 100644
index 68f3a5c809f1..000000000000
--- a/pkgs/development/r-modules/maskedPackages.nix
+++ /dev/null
@@ -1,290 +0,0 @@
-# Packages which cannot be installed due to lack of dependencies or other reasons.
-[
-  # sort -t '#' -k 2
-
-  "rpanel" # I could not make Tcl to recognize BWidget. HELP WANTED!
-  "Actigraphy" # SDMTools.so: undefined symbol: X
-  "MigClim" # SDMTools.So: Undefined Symbol: X
-  "PatternClass" # SDMTools.So: Undefined Symbol: X
-  "lefse" # SDMTools.so: undefined symbol: X
-  "raincpc" # SDMTools.so: undefined symbol: X
-  "rainfreq" # SDMTools.so: undefined symbol: X
-  "CARrampsOcl" # depends on OpenCL
-  "RGA" # jsonlite.so: undefined symbol: XXX
-  "RSiteCatalyst" # jsonlite.so: undefined symbol: XXX
-  "RSocrata" # jsonlite.so: undefined symbol: XXX
-  "SGP" # jsonlite.so: undefined symbol: XXX
-  "SocialMediaMineR" # jsonlite.so: undefined symbol: XXX
-  "WikipediR" # jsonlite.so: undefined symbol: XXX
-  "alm" # jsonlite.so: undefined symbol: XXX
-  "archivist" # jsonlite.so: undefined symbol: XXX
-  "bold" # jsonlite.so: undefined symbol: XXX
-  "enigma" # jsonlite.so: undefined symbol: XXX
-  "exCon" # jsonlite.so: undefined symbol: XXX
-  "gender" # jsonlite.so: undefined symbol: XXX
-  "jSonarR" # jsonlite.so: undefined symbol: XXX
-  "leafletR" # jsonlite.so: undefined symbol: XXX
-  "opencpu" # jsonlite.so: undefined symbol: XXX
-  "pdfetch" # jsonlite.so: undefined symbol: XXX
-  "polidata" # jsonlite.so: undefined symbol: XXX
-  "pollstR" # jsonlite.so: undefined symbol: XXX
-  "rHealthDataGov" # jsonlite.so: undefined symbol: XXX
-  "rWBclimate" # jsonlite.so: undefined symbol: XXX
-  "rbison" # jsonlite.so: undefined symbol: XXX
-  "rinat" # jsonlite.so: undefined symbol: XXX
-  "rjstat" # jsonlite.so: undefined symbol: XXX
-  "rmongodb" # jsonlite.so: undefined symbol: XXX
-  "rnoaa" # jsonlite.so: undefined symbol: XXX
-  "rsunlight" # jsonlite.so: undefined symbol: XXX
-  "slackr" # jsonlite.so: undefined symbol: XXX
-  "webutils" # jsonlite.so: undefined symbol: XXX
-  "HPO" # requires AnnotationDbi
-  "HPO.db" # requires AnnotationDbi
-  "HPO_db" # requires AnnotationDbi
-  "msarc" # requires AnnotationDbi
-  "ppiPre" # requires AnnotationDbi
-  "RobLox" # requires Biobase
-  "RobLoxBioC" # requires Biobase
-  "compendiumdb" # requires Biobase
-  "ktspair" # requires Biobase
-  "permGPU" # requires Biobase
-  "propOverlap" # requires Biobase
-  "GExMap" # requires Biobase and multtest
-  "IsoGene" # requires Biobase, and affy
-  "mGSZ" # requires Biobase, and limma
-  "NCmisc" # requires BiocInstaller
-  "RADami" # requires Biostrings
-  "RAPIDR" # requires Biostrings, Rsamtools, and GenomicRanges
-  "SimRAD" # requires Biostrings, and ShortRead
-  "SeqFeatR" # requires Biostrings, qvalue, and widgetTools
-  "OpenCL" # requires CL/opencl.h
-  "cplexAPI" # requires CPLEX
-  "CHAT" # requires DNAcopy
-  "PSCBS" # requires DNAcopy
-  "ParDNAcopy" # requires DNAcopy
-  "Rcell" # requires EBImage
-  "RockFab" # requires EBImage
-  "gitter" # requires EBImage
-  "rggobi" # requires GGobi
-  "BiSEp" # requires GOSemSim, GO.db, and org.Hs.eg.db
-  "PubMedWordcloud" # requires GOsummaries
-  "ExomeDepth" # requires GenomicRanges, and Rsamtools
-  "HPOSim" # requires HPO_db
-  "HTSDiff" # requires HTSCluster
-  "RAM" # requires Heatplus
-  "RcppRedis" # requires Hiredis
-  "MSIseq" # requires IRanges
-  "SNPtools" # requires IRanges, GenomicRanges, Biostrings, and Rsamtools
-  "interval" # requires Icens
-  "PhViD" # requires LBE
-  "rLindo" # requires LINDO API
-  "magma" # requires MAGMA
-  "HiPLARM" # requires MAGMA or PLASMA
-  "bigGP" # requires MPI running. HELP WANTED!
-  "doMPI" # requires MPI running. HELP WANTED!
-  "metaMix" # requires MPI running. HELP WANTED!
-  "pbdMPI" # requires MPI running. HELP WANTED!
-  "pmclust" # requires MPI running. HELP WANTED!
-  "MSeasyTkGUI" # requires MSeasyTkGUI
-  "bigpca" # requires NCmisc
-  "reader" # requires NCmisc
-  "ROracle" # requires OCI
-  "BRugs" # requires OpenBUGS
-  "smart" # requires PMA
-  "aroma_cn" # requires PSCBS
-  "aroma_core" # requires PSCBS
-  "RQuantLib" # requires QuantLib
-  "RSeed" # requires RBGL, and graph
-  "gRbase" # requires RBGL, and graph
-  "ora" # requires ROracle
-  "semiArtificial" # requires RSNNS
-  "branchLars" # requires Rgraphviz
-  "gcExplorer" # requires Rgraphviz
-  "hasseDiagram" # requires Rgraphviz
-  "hpoPlot" # requires Rgraphviz
-  "strum" # requires Rgraphviz
-  "dagbag" # requires Rlapack
-  "ltsk" # requires Rlapack and Rblas
-  "REBayes" # requires Rmosek
-  "LinRegInteractive" # requires Rpanel
-  "RVideoPoker" # requires Rpanel
-  "ArrayBin" # requires SAGx
-  "RSAP" # requires SAPNWRFCSDK
-  "DBKGrad" # requires SDD
-  "pubmed_mineR" # requires SSOAP
-  "ENA" # requires WGCNA
-  "GOGANPA" # requires WGCNA
-  "nettools" # requires WGCNA
-  "rneos" # requires XMLRPC
-  "demi" # requires affy, affxparser, and oligo
-  "KANT" # requires affy, and Biobase
-  "pathClass" # requires affy, and Biobase
-  "ACNE" # requires aroma_affymetrix
-  "NSA" # requires aroma_core
-  "aroma_affymetrix" # requires aroma_core
-  "calmate" # requires aroma_core
-  "beadarrayFilter" # requires beadarray
-  "PepPrep" # requires biomaRt
-  "oposSOM" # requires biomaRt
-  "snplist" # requires biomaRt
-  "FunctionalNetworks" # requires breastCancerVDX, and Biobase
-  "rJPSGCS" # requires chopsticks
-  "clpAPI" # requires clp
-  "pcaL1" # requires clp
-  "bmrm" # requires clpAPI
-  "sequenza" # requires copynumber
-  "Rcplex" # requires cplexAPI
-  "dcGOR" # requires dnet
-  "bcool" # requires doMPI
-  "GSAgm" # requires edgeR
-  "HTSCluster" # requires edgeR
-  "QuasiSeq" # requires edgeR
-  "SimSeq" # requires edgeR
-  "babel" # requires edgeR
-  "edgeRun" # requires edgeR
-  "BcDiag" # requires fabia
-  "superbiclust" # requires fabia
-  "curvHDR" # requires flowCore
-  "RbioRXN" # requires fmcsR, and KEGGREST
-  "LogisticDx" # requires gRbase
-  "gRain" # requires gRbase
-  "gRbase" # requires gRbase
-  "gRc" # requires gRbase
-  "gRim" # requires gRbase
-  "topologyGSA" # requires gRbase
-  "qdap" # requires gender
-  "orQA" # requires genefilter
-  "apmsWAPP" # requires genefilter, Biobase, multtest, edgeR, DESeq, and aroma.light
-  "miRtest" # requires globaltest, GlobalAncova, and limma
-  "PairViz" # requires graph
-  "eulerian" # requires graph
-  "gRapHD" # requires graph
-  "msSurv" # requires graph
-  "RnavGraph" # requires graph, and RBGL
-  "iRefR" # requires graph, and RBGL
-  "pcalg" # requires graph, and RBGL
-  "protiq" # requires graph, and RBGL
-  "classGraph" # requires graph, and Rgraphviz
-  "epoc" # requires graph, and Rgraphviz
-  "gridGraphviz" # requires graph, and Rgraphviz
-  "ddepn" # requires graph, and genefilter
-  "gridDebug" # requires gridGraphviz
-  "DRI" # requires impute
-  "FAMT" # requires impute
-  "PMA" # requires impute
-  "WGCNA" # requires impute
-  "moduleColor" # requires impute
-  "samr" # requires impute
-  "swamp" # requires impute
-  "MetaDE" # requires impute, and Biobase
-  "FHtest" # requires interval
-  "RefFreeEWAS" # requires isva
-  "AntWeb" # requires leafletR
-  "ecoengine" # requires leafletR
-  "spocc" # requires leafletR
-  "sybilSBML" # requires libSBML
-  "RDieHarder" # requires libdieharder
-  "CORM" # requires limma
-  "DAAGbio" # requires limma
-  "DCGL" # requires limma
-  "GOsummaries" # requires limma
-  "SQDA" # requires limma
-  "metaMA" # requires limma
-  "plmDE" # requires limma
-  "RPPanalyzer" # requires limma, and Biobase
-  "PerfMeas" # requires limma, graph, and RBGL
-  "MAMA" # requires metaMA
-  "Rmosek" # requires mosek
-  "PCS" # requires multtest
-  "TcGSA" # requires multtest
-  "hddplot" # requires multtest
-  "mutoss" # requires multtest
-  "structSSI" # requires multtest
-  "mutossGUI" # requires mutoss
-  "Biograph" # requires mvna
-  "MSeasy" # requires mzR, and xcms
-  "x_ent" # requires opencpu
-  "pbdBASE" # requires pbdMPI
-  "pbdDEMO" # requires pbdMPI
-  "pbdDMAT" # requires pbdMPI
-  "pbdSLAP" # requires pbdMPI
-  "LOST" # requires pcaMethods
-  "multiDimBio" # requires pcaMethods
-  "crmn" # requires pcaMethods, and Biobase
-  "imputeLCMD" # requires pcaMethods, and impute
-  "MEET" # requires pcaMethods, and seqLogo
-  "qtlnet" # requires pcalg
-  "SigTree" # requires phyloseq
-  "saps" # requires piano, and survcomp
-  "sgof" # requires plot2D
-  "surveillance" # requires polyCub
-  "aLFQ" # requires protiq
-  "NLPutils" # requires qdap
-  "NBPSeq" # requires qvalue
-  "RSNPset" # requires qvalue
-  "evora" # requires qvalue
-  "isva" # requires qvalue
-  "pi0" # requires qvalue
-  "CrypticIBDcheck" # requires rJPSGCS
-  "PKgraph" # requires rggobi
-  "SeqGrapheR" # requires rggobi
-  "beadarrayMSV" # requires rggobi
-  "clusterfly" # requires rggobi
-  "HierO" # requires rneos
-  "fPortfolio" # requires rneos
-  "GUIDE" # requires rpanel
-  "SDD" # requires rpanel
-  "biotools" # requires rpanel
-  "erpR" # requires rpanel
-  "gamlss_demo" # requires rpanel
-  "lgcp" # requires rpanel
-  "optBiomarker" # requires rpanel
-  "soilphysics" # requires rpanel
-  "vows" # requires rpanel
-  "PCGSE" # requires safe
-  "DepthProc" # requires samr
-  "netClass" # requires samr
-  "RcmdrPlugin_seeg" # requires seeg
-  "EMA" # requires siggenes, affy, multtest, gcrma, biomaRt, and AnnotationDbi
-  "GeneticTools" # requires snpStats
-  "snpEnrichment" # requires snpStats
-  "snpStatsWriter" # requires snpStats
-  "wgsea" # requires snpStats
-  "rysgran" # requires soiltexture
-  "DSpat" # requires spatstat
-  "Digiroo2" # requires spatstat
-  "ETAS" # requires spatstat
-  "GriegSmith" # requires spatstat
-  "RImageJROI" # requires spatstat
-  "SGCS" # requires spatstat
-  "SpatialVx" # requires spatstat
-  "adaptsmoFMRI" # requires spatstat
-  "ads" # requires spatstat
-  "aoristic" # requires spatstat
-  "dbmss" # requires spatstat
-  "dixon" # requires spatstat
-  "dpcR" # requires spatstat
-  "ecespa" # requires spatstat
-  "ecospat" # requires spatstat
-  "intamapInteractive" # requires spatstat
-  "latticeDensity" # requires spatstat
-  "polyCub" # requires spatstat
-  "seeg" # requires spatstat
-  "siar" # requires spatstat
-  "siplab" # requires spatstat
-  "sparr" # requires spatstat
-  "spatialsegregation" # requires spatstat
-  "stpp" # requires spatstat
-  "trip" # requires spatstat
-  "dnet" # requires supraHex, graph, Rgraphviz, and Biobase
-  "plsRcox" # requires survcomp
-  "rsig" # requires survcomp
-  "ttScreening" # requires sva, and limma
-  "cudaBayesreg" # requres Rmath
-  "taxize" # requres bold
-  "rsprng" # requres sprng
-  "RNeXML" # requres taxize
-  "TR8" # requres taxize
-  "bdvis" # requres taxize
-  "evobiR" # requres taxiz
-]
diff --git a/pkgs/development/r-modules/packages-requireing-x.nix b/pkgs/development/r-modules/packages-requireing-x.nix
new file mode 100644
index 000000000000..d31b800ab534
--- /dev/null
+++ b/pkgs/development/r-modules/packages-requireing-x.nix
@@ -0,0 +1,204 @@
+[
+  "AnalyzeFMRI"
+  "AnnotLists"
+  "AnthropMMD"
+  "AtelieR"
+  "BCA"
+  "BEQI2"
+  "BHMSMAfMRI"
+  "BiodiversityR"
+  "CCTpack"
+  "ConvergenceConcepts"
+  "DALY"
+  "DSpat"
+  "Deducer"
+  "DeducerExtras"
+  "DeducerPlugInExample"
+  "DeducerPlugInScaling"
+  "DeducerSpatial"
+  "DeducerSurvival"
+  "DeducerText"
+  "DescTools"
+  "DivMelt"
+  "ENiRG"
+  "EcoVirtual"
+  "EnQuireR"
+  "FFD"
+  "FeedbackTS"
+  "GGEBiplotGUI"
+  "GPCSIV"
+  "Geneland"
+  "GeoGenetix"
+  "GeoXp"
+  "GrapheR"
+  "GroupSeq"
+  "HH"
+  "HiveR"
+  "JGR"
+  "KappaGUI"
+  "LS2Wstat"
+  "MAR1"
+  "MTurkR"
+  "MareyMap"
+  "MergeGUI"
+  "Meth27QC"
+  "MissingDataGUI"
+  "MplusAutomation"
+  "OligoSpecificitySystem"
+  "OpenRepGrid"
+  "PBSadmb"
+  "PBSmodelling"
+  "PKmodelFinder"
+  "PoMoS"
+  "PredictABEL"
+  "PrevMap"
+  "ProbForecastGOP"
+  "QCAGUI"
+  "R2STATS"
+  "RHRV"
+  "RNCEP"
+  "RSDA"
+  "RSurvey"
+  "RandomFields"
+  "Rcmdr"
+  "RcmdrPlugin_BCA"
+  "RcmdrPlugin_DoE"
+  "RcmdrPlugin_EACSPIR"
+  "RcmdrPlugin_EBM"
+  "RcmdrPlugin_EZR"
+  "RcmdrPlugin_EcoVirtual"
+  "RcmdrPlugin_FactoMineR"
+  "RcmdrPlugin_HH"
+  "RcmdrPlugin_IPSUR"
+  "RcmdrPlugin_KMggplot2"
+  "RcmdrPlugin_MA"
+  "RcmdrPlugin_MPAStats"
+  "RcmdrPlugin_NMBU"
+  "RcmdrPlugin_ROC"
+  "RcmdrPlugin_SCDA"
+  "RcmdrPlugin_SLC"
+  "RcmdrPlugin_SM"
+  "RcmdrPlugin_StatisticalURV"
+  "RcmdrPlugin_TeachingDemos"
+  "RcmdrPlugin_UCA"
+  "RcmdrPlugin_coin"
+  "RcmdrPlugin_depthTools"
+  "RcmdrPlugin_doex"
+  "RcmdrPlugin_epack"
+  "RcmdrPlugin_lfstat"
+  "RcmdrPlugin_mosaic"
+  "RcmdrPlugin_orloca"
+  "RcmdrPlugin_plotByGroup"
+  "RcmdrPlugin_pointG"
+  "RcmdrPlugin_qual"
+  "RcmdrPlugin_sampling"
+  "RcmdrPlugin_sos"
+  "RcmdrPlugin_steepness"
+  "RcmdrPlugin_survival"
+  "RcmdrPlugin_temis"
+  "RenextGUI"
+  "RunuranGUI"
+  "SOLOMON"
+  "SPACECAP"
+  "SRRS"
+  "SSDforR"
+  "Simile"
+  "SimpleTable"
+  "StatDA"
+  "SyNet"
+  "TDMR"
+  "TED"
+  "TIMP"
+  "TTAinterfaceTrendAnalysis"
+  "TestScorer"
+  "VIMGUI"
+  "VecStatGraphs3D"
+  "VisuClust"
+  "WMCapacity"
+  "accrual"
+  "ade4TkGUI"
+  "adehabitat"
+  "aplpack"
+  "aqfig"
+  "arf3DS4"
+  "asbio"
+  "bio_infer"
+  "biplotbootGUI"
+  "cairoDevice"
+  "cncaGUI"
+  "confidence"
+  "constrainedKriging"
+  "cpa"
+  "debug"
+  "detrendeR"
+  "dgmb"
+  "dpa"
+  "dynBiplotGUI"
+  "dynamicGraph"
+  "eVenn"
+  "exactLoglinTest"
+  "fSRM"
+  "fat2Lpoly"
+  "fbati"
+  "feature"
+  "fgui"
+  "fisheyeR"
+  "fit4NM"
+  "forensim"
+  "fscaret"
+  "gWidgets2RGtk2"
+  "gWidgets2tcltk"
+  "gWidgetstcltk"
+  "gcmr"
+  "geoR"
+  "geoRglm"
+  "georob"
+  "gnm"
+  "gsubfn"
+  "ic50"
+  "in2extRemes"
+  "iplots"
+  "likeLTD"
+  "logmult"
+  "migui"
+  "miniGUI"
+  "mixsep"
+  "mlDNA"
+  "mritc"
+  "multgee"
+  "multibiplotGUI"
+  "onemap"
+  "pbatR"
+  "playwith"
+  "plotSEMM"
+  "powerpkg"
+  "prefmod"
+  "qtbase"
+  "qtpaint"
+  "qtutils"
+  "r4ss"
+  "rAverage"
+  "relax"
+  "relimp"
+  "reportRx"
+  "ringscale"
+  "ripa"
+  "rite"
+  "rnbn"
+  "rriskDistributions"
+  "rsgcc"
+  "sdcMicroGUI"
+  "spatsurv"
+  "sqldf"
+  "stosim"
+  "stylo"
+  "svDialogstcltk"
+  "svIDE"
+  "svSocket"
+  "svWidgets"
+  "titan"
+  "tkrgl"
+  "twiddler"
+  "vcdExtra"
+  "x12GUI"
+]
diff --git a/pkgs/development/r-modules/packages-to-skip-tests.nix b/pkgs/development/r-modules/packages-to-skip-tests.nix
new file mode 100644
index 000000000000..b52b7518b1f4
--- /dev/null
+++ b/pkgs/development/r-modules/packages-to-skip-tests.nix
@@ -0,0 +1,6 @@
+[
+  "Rmpi" # tries to run MPI processes
+  "gmatrix" # requires CUDA runtime
+  "npRmpi" # tries to run MPI processes
+  "sprint" # tries to run MPI processes
+]
diff --git a/pkgs/development/r-modules/packages-with-build-inputs.nix b/pkgs/development/r-modules/packages-with-build-inputs.nix
new file mode 100644
index 000000000000..4ddb33bea504
--- /dev/null
+++ b/pkgs/development/r-modules/packages-with-build-inputs.nix
@@ -0,0 +1,37 @@
+pkgs: {
+  # sort -t '=' -k 2
+  qtpaint = [ pkgs.cmake ];
+  qtbase = [ pkgs.cmake pkgs.perl ];
+  gmatrix = [ pkgs.cudatoolkit ];
+  WideLM = [ pkgs.cudatoolkit ];
+  RCurl = [ pkgs.curl ];
+  Rgnuplot = [ pkgs.gnuplot ];
+  R2SWF = [ pkgs.pkgconfig ];
+  RGtk2 = [ pkgs.pkgconfig ];
+  RProtoBuf = [ pkgs.pkgconfig ];
+  Rpoppler = [ pkgs.pkgconfig ];
+  VBmix = [ pkgs.pkgconfig ];
+  XML = [ pkgs.pkgconfig ];
+  cairoDevice = [ pkgs.pkgconfig ];
+  chebpol = [ pkgs.pkgconfig ];
+  fftw = [ pkgs.pkgconfig ];
+  geoCount = [ pkgs.pkgconfig ];
+  kza = [ pkgs.pkgconfig ];
+  mwaved = [ pkgs.pkgconfig ];
+  showtext = [ pkgs.pkgconfig ];
+  spate = [ pkgs.pkgconfig ];
+  stringi = [ pkgs.pkgconfig ];
+  sysfonts = [ pkgs.pkgconfig ];
+  Cairo = [ pkgs.pkgconfig ];
+  Rsymphony = [ pkgs.pkgconfig pkgs.doxygen pkgs.graphviz pkgs.subversion ];
+  qtutils = [ pkgs.qt4 ];
+  tcltk2 = [ pkgs.tcl pkgs.tk ];
+  tikzDevice = [ pkgs.texLive ];
+  rPython = [ pkgs.which ];
+  CARramps = [ pkgs.which pkgs.cudatoolkit ];
+  gputools = [ pkgs.which pkgs.cudatoolkit ];
+  rpud = [ pkgs.which pkgs.cudatoolkit ];
+  adimpro = [ pkgs.which pkgs.xorg.xdpyinfo ];
+  PET = [ pkgs.which pkgs.xorg.xdpyinfo pkgs.imagemagick ];
+  dti = [ pkgs.which pkgs.xorg.xdpyinfo pkgs.imagemagick ];
+}
diff --git a/pkgs/development/r-modules/packages-with-native-build-inputs.nix b/pkgs/development/r-modules/packages-with-native-build-inputs.nix
new file mode 100644
index 000000000000..edf25fa8e0f4
--- /dev/null
+++ b/pkgs/development/r-modules/packages-with-native-build-inputs.nix
@@ -0,0 +1,117 @@
+pkgs: {
+  # sort -t '=' -k 2
+  RAppArmor = [ pkgs.apparmor ];
+  SOD = [ pkgs.cudatoolkit ]; # requres CL/cl.h
+  Rssa = [ pkgs.fftw ];
+  fftw = [ pkgs.fftw ];
+  fftwtools = [ pkgs.fftw ];
+  kza = [ pkgs.fftw ];
+  mwaved = [ pkgs.fftw ];
+  spate = [ pkgs.fftw ];
+  chebpol = [ pkgs.fftw ];
+  seewave = [ pkgs.fftw pkgs.libsndfile ];
+  rgeos = [ pkgs.geos ];
+  Rglpk = [ pkgs.glpk ];
+  RCA = [ pkgs.gmp ];
+  gmp = [ pkgs.gmp ];
+  rcdd = [ pkgs.gmp ];
+  igraph = [ pkgs.gmp ];
+  glpkAPI = [ pkgs.gmp pkgs.glpk ];
+  sdcTable = [ pkgs.gmp pkgs.glpk ];
+  Rmpfr = [ pkgs.gmp pkgs.mpfr ];
+  BNSP = [ pkgs.gsl ];
+  BayesSAE = [ pkgs.gsl ];
+  BayesVarSel = [ pkgs.gsl ];
+  HiCseg = [ pkgs.gsl ];
+  KFKSDS = [ pkgs.gsl ];
+  R2GUESS = [ pkgs.gsl ];
+  RcppZiggurat = [ pkgs.gsl ];
+  SemiCompRisks = [ pkgs.gsl ];
+  VBLPCM = [ pkgs.gsl ];
+  abn = [ pkgs.gsl ];
+  cit = [ pkgs.gsl ];
+  libamtrack = [ pkgs.gsl ];
+  mixcat = [ pkgs.gsl ];
+  outbreaker = [ pkgs.gsl ];
+  pcaPA = [ pkgs.gsl ];
+  ridge = [ pkgs.gsl ];
+  simplexreg = [ pkgs.gsl ];
+  stsm = [ pkgs.gsl ];
+  survSNP = [ pkgs.gsl ];
+  topicmodels = [ pkgs.gsl ];
+  RcppGSL = [ pkgs.gsl ];
+  bnpmr = [ pkgs.gsl ];
+  geoCount = [ pkgs.gsl ];
+  gsl = [ pkgs.gsl ];
+  mvabund = [ pkgs.gsl ];
+  diversitree = [ pkgs.gsl pkgs.fftw ];
+  VBmix = [ pkgs.gsl pkgs.fftw pkgs.qt4 ];
+  RGtk2 = [ pkgs.gtk2 ];
+  cairoDevice = [ pkgs.gtk2 ];
+  adimpro = [ pkgs.imagemagick ];
+  rjags = [ pkgs.jags ];
+  runjags = [ pkgs.jags ];
+  JavaGD = [ pkgs.jdk ];
+  RODBC = [ pkgs.libiodbc ];
+  RODBCext = [ pkgs.libiodbc ];
+  jpeg = [ pkgs.libjpeg ];
+  EMCluster = [ pkgs.liblapack ];
+  png = [ pkgs.libpng ];
+  rtiff = [ pkgs.libtiff ];
+  tiff = [ pkgs.libtiff ];
+  Cairo = [ pkgs.libtiff pkgs.libjpeg pkgs.cairo ];
+  XML = [ pkgs.libtool pkgs.libxml2 pkgs.xmlsec pkgs.libxslt ];
+  rpud = [ pkgs.linuxPackages.nvidia_x11 ];
+  CARramps = [ pkgs.linuxPackages.nvidia_x11 pkgs.liblapack ];
+  rgl = [ pkgs.mesa pkgs.x11 ];
+  ncdf = [ pkgs.netcdf ];
+  ncdf4 = [ pkgs.netcdf ];
+  pbdNCDF4 = [ pkgs.netcdf ];
+  RNetCDF = [ pkgs.netcdf pkgs.udunits ];
+  nloptr = [ pkgs.nlopt ];
+  npRmpi = [ pkgs.openmpi ];
+  pbdPROF = [ pkgs.openmpi ];
+  sprint = [ pkgs.openmpi ];
+  Rmpi = [ pkgs.openmpi ];
+  openssl = [ pkgs.openssl ];
+  PKI = [ pkgs.openssl ];
+  RSclient = [ pkgs.openssl ];
+  Rserve = [ pkgs.openssl ];
+  Rpoppler = [ pkgs.poppler ];
+  audio = [ pkgs.portaudio ];
+  rpg = [ pkgs.postgresql ];
+  RPostgreSQL = [ pkgs.postgresql ];
+  ssanv = [ pkgs.proj ];
+  proj4 = [ pkgs.proj ];
+  rgdal = [ pkgs.proj pkgs.gdal ];
+  RProtoBuf = [ pkgs.protobuf ];
+  rPython = [ pkgs.python ];
+  qtpaint = [ pkgs.qt4 ];
+  qtbase = [ pkgs.qt4 ];
+  BayesXsrc = [ pkgs.readline pkgs.ncurses ];
+  udunits2 = [ pkgs.udunits pkgs.expat ];
+  tkrplot = [ pkgs.xlibs.libX11 ];
+  rzmq = [ pkgs.zeromq2 ];
+  PopGenome = [ pkgs.zlib ];
+  RJaCGH = [ pkgs.zlib ];
+  RcppCNPy = [ pkgs.zlib ];
+  Rniftilib = [ pkgs.zlib ];
+  WhopGenome = [ pkgs.zlib ];
+  devEMF = [ pkgs.zlib ];
+  gdsfmt = [ pkgs.zlib ];
+  rbamtools = [ pkgs.zlib ];
+  rmatio = [ pkgs.zlib ];
+  RVowpalWabbit = [ pkgs.zlib pkgs.boost ];
+  seqminer = [ pkgs.zlib pkgs.bzip2 ];
+  rphast = [ pkgs.zlib pkgs.bzip2 pkgs.gzip pkgs.readline ];
+  rtfbs = [ pkgs.zlib pkgs.bzip2 pkgs.gzip pkgs.readline ];
+  Rhpc = [ pkgs.zlib pkgs.bzip2 pkgs.icu pkgs.lzma pkgs.openmpi pkgs.pcre ];
+  SAVE = [ pkgs.zlib pkgs.bzip2 pkgs.icu pkgs.lzma pkgs.pcre ];
+  RcppOctave = [ pkgs.zlib pkgs.bzip2 pkgs.icu pkgs.lzma pkgs.pcre pkgs.octave ];
+  rJava = [ pkgs.zlib pkgs.bzip2 pkgs.icu pkgs.lzma pkgs.pcre pkgs.jdk pkgs.libzip ];
+  R2SWF = [ pkgs.zlib pkgs.libpng pkgs.freetype ];
+  sysfonts = [ pkgs.zlib pkgs.libpng pkgs.freetype ];
+  showtext = [ pkgs.zlib pkgs.libpng pkgs.icu pkgs.freetype ];
+  XBRL = [ pkgs.zlib pkgs.libxml2 ];
+  RMySQL = [ pkgs.zlib pkgs.mysql ];
+}
diff --git a/pkgs/development/r-modules/packagesRequireingX.nix b/pkgs/development/r-modules/packagesRequireingX.nix
deleted file mode 100644
index d31b800ab534..000000000000
--- a/pkgs/development/r-modules/packagesRequireingX.nix
+++ /dev/null
@@ -1,204 +0,0 @@
-[
-  "AnalyzeFMRI"
-  "AnnotLists"
-  "AnthropMMD"
-  "AtelieR"
-  "BCA"
-  "BEQI2"
-  "BHMSMAfMRI"
-  "BiodiversityR"
-  "CCTpack"
-  "ConvergenceConcepts"
-  "DALY"
-  "DSpat"
-  "Deducer"
-  "DeducerExtras"
-  "DeducerPlugInExample"
-  "DeducerPlugInScaling"
-  "DeducerSpatial"
-  "DeducerSurvival"
-  "DeducerText"
-  "DescTools"
-  "DivMelt"
-  "ENiRG"
-  "EcoVirtual"
-  "EnQuireR"
-  "FFD"
-  "FeedbackTS"
-  "GGEBiplotGUI"
-  "GPCSIV"
-  "Geneland"
-  "GeoGenetix"
-  "GeoXp"
-  "GrapheR"
-  "GroupSeq"
-  "HH"
-  "HiveR"
-  "JGR"
-  "KappaGUI"
-  "LS2Wstat"
-  "MAR1"
-  "MTurkR"
-  "MareyMap"
-  "MergeGUI"
-  "Meth27QC"
-  "MissingDataGUI"
-  "MplusAutomation"
-  "OligoSpecificitySystem"
-  "OpenRepGrid"
-  "PBSadmb"
-  "PBSmodelling"
-  "PKmodelFinder"
-  "PoMoS"
-  "PredictABEL"
-  "PrevMap"
-  "ProbForecastGOP"
-  "QCAGUI"
-  "R2STATS"
-  "RHRV"
-  "RNCEP"
-  "RSDA"
-  "RSurvey"
-  "RandomFields"
-  "Rcmdr"
-  "RcmdrPlugin_BCA"
-  "RcmdrPlugin_DoE"
-  "RcmdrPlugin_EACSPIR"
-  "RcmdrPlugin_EBM"
-  "RcmdrPlugin_EZR"
-  "RcmdrPlugin_EcoVirtual"
-  "RcmdrPlugin_FactoMineR"
-  "RcmdrPlugin_HH"
-  "RcmdrPlugin_IPSUR"
-  "RcmdrPlugin_KMggplot2"
-  "RcmdrPlugin_MA"
-  "RcmdrPlugin_MPAStats"
-  "RcmdrPlugin_NMBU"
-  "RcmdrPlugin_ROC"
-  "RcmdrPlugin_SCDA"
-  "RcmdrPlugin_SLC"
-  "RcmdrPlugin_SM"
-  "RcmdrPlugin_StatisticalURV"
-  "RcmdrPlugin_TeachingDemos"
-  "RcmdrPlugin_UCA"
-  "RcmdrPlugin_coin"
-  "RcmdrPlugin_depthTools"
-  "RcmdrPlugin_doex"
-  "RcmdrPlugin_epack"
-  "RcmdrPlugin_lfstat"
-  "RcmdrPlugin_mosaic"
-  "RcmdrPlugin_orloca"
-  "RcmdrPlugin_plotByGroup"
-  "RcmdrPlugin_pointG"
-  "RcmdrPlugin_qual"
-  "RcmdrPlugin_sampling"
-  "RcmdrPlugin_sos"
-  "RcmdrPlugin_steepness"
-  "RcmdrPlugin_survival"
-  "RcmdrPlugin_temis"
-  "RenextGUI"
-  "RunuranGUI"
-  "SOLOMON"
-  "SPACECAP"
-  "SRRS"
-  "SSDforR"
-  "Simile"
-  "SimpleTable"
-  "StatDA"
-  "SyNet"
-  "TDMR"
-  "TED"
-  "TIMP"
-  "TTAinterfaceTrendAnalysis"
-  "TestScorer"
-  "VIMGUI"
-  "VecStatGraphs3D"
-  "VisuClust"
-  "WMCapacity"
-  "accrual"
-  "ade4TkGUI"
-  "adehabitat"
-  "aplpack"
-  "aqfig"
-  "arf3DS4"
-  "asbio"
-  "bio_infer"
-  "biplotbootGUI"
-  "cairoDevice"
-  "cncaGUI"
-  "confidence"
-  "constrainedKriging"
-  "cpa"
-  "debug"
-  "detrendeR"
-  "dgmb"
-  "dpa"
-  "dynBiplotGUI"
-  "dynamicGraph"
-  "eVenn"
-  "exactLoglinTest"
-  "fSRM"
-  "fat2Lpoly"
-  "fbati"
-  "feature"
-  "fgui"
-  "fisheyeR"
-  "fit4NM"
-  "forensim"
-  "fscaret"
-  "gWidgets2RGtk2"
-  "gWidgets2tcltk"
-  "gWidgetstcltk"
-  "gcmr"
-  "geoR"
-  "geoRglm"
-  "georob"
-  "gnm"
-  "gsubfn"
-  "ic50"
-  "in2extRemes"
-  "iplots"
-  "likeLTD"
-  "logmult"
-  "migui"
-  "miniGUI"
-  "mixsep"
-  "mlDNA"
-  "mritc"
-  "multgee"
-  "multibiplotGUI"
-  "onemap"
-  "pbatR"
-  "playwith"
-  "plotSEMM"
-  "powerpkg"
-  "prefmod"
-  "qtbase"
-  "qtpaint"
-  "qtutils"
-  "r4ss"
-  "rAverage"
-  "relax"
-  "relimp"
-  "reportRx"
-  "ringscale"
-  "ripa"
-  "rite"
-  "rnbn"
-  "rriskDistributions"
-  "rsgcc"
-  "sdcMicroGUI"
-  "spatsurv"
-  "sqldf"
-  "stosim"
-  "stylo"
-  "svDialogstcltk"
-  "svIDE"
-  "svSocket"
-  "svWidgets"
-  "titan"
-  "tkrgl"
-  "twiddler"
-  "vcdExtra"
-  "x12GUI"
-]
diff --git a/pkgs/development/r-modules/packagesToSkipTests.nix b/pkgs/development/r-modules/packagesToSkipTests.nix
deleted file mode 100644
index b52b7518b1f4..000000000000
--- a/pkgs/development/r-modules/packagesToSkipTests.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-[
-  "Rmpi" # tries to run MPI processes
-  "gmatrix" # requires CUDA runtime
-  "npRmpi" # tries to run MPI processes
-  "sprint" # tries to run MPI processes
-]
diff --git a/pkgs/development/r-modules/packagesWithBuildInputs.nix b/pkgs/development/r-modules/packagesWithBuildInputs.nix
deleted file mode 100644
index 4ddb33bea504..000000000000
--- a/pkgs/development/r-modules/packagesWithBuildInputs.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-pkgs: {
-  # sort -t '=' -k 2
-  qtpaint = [ pkgs.cmake ];
-  qtbase = [ pkgs.cmake pkgs.perl ];
-  gmatrix = [ pkgs.cudatoolkit ];
-  WideLM = [ pkgs.cudatoolkit ];
-  RCurl = [ pkgs.curl ];
-  Rgnuplot = [ pkgs.gnuplot ];
-  R2SWF = [ pkgs.pkgconfig ];
-  RGtk2 = [ pkgs.pkgconfig ];
-  RProtoBuf = [ pkgs.pkgconfig ];
-  Rpoppler = [ pkgs.pkgconfig ];
-  VBmix = [ pkgs.pkgconfig ];
-  XML = [ pkgs.pkgconfig ];
-  cairoDevice = [ pkgs.pkgconfig ];
-  chebpol = [ pkgs.pkgconfig ];
-  fftw = [ pkgs.pkgconfig ];
-  geoCount = [ pkgs.pkgconfig ];
-  kza = [ pkgs.pkgconfig ];
-  mwaved = [ pkgs.pkgconfig ];
-  showtext = [ pkgs.pkgconfig ];
-  spate = [ pkgs.pkgconfig ];
-  stringi = [ pkgs.pkgconfig ];
-  sysfonts = [ pkgs.pkgconfig ];
-  Cairo = [ pkgs.pkgconfig ];
-  Rsymphony = [ pkgs.pkgconfig pkgs.doxygen pkgs.graphviz pkgs.subversion ];
-  qtutils = [ pkgs.qt4 ];
-  tcltk2 = [ pkgs.tcl pkgs.tk ];
-  tikzDevice = [ pkgs.texLive ];
-  rPython = [ pkgs.which ];
-  CARramps = [ pkgs.which pkgs.cudatoolkit ];
-  gputools = [ pkgs.which pkgs.cudatoolkit ];
-  rpud = [ pkgs.which pkgs.cudatoolkit ];
-  adimpro = [ pkgs.which pkgs.xorg.xdpyinfo ];
-  PET = [ pkgs.which pkgs.xorg.xdpyinfo pkgs.imagemagick ];
-  dti = [ pkgs.which pkgs.xorg.xdpyinfo pkgs.imagemagick ];
-}
diff --git a/pkgs/development/r-modules/packagesWithNativeBuildInputs.nix b/pkgs/development/r-modules/packagesWithNativeBuildInputs.nix
deleted file mode 100644
index edf25fa8e0f4..000000000000
--- a/pkgs/development/r-modules/packagesWithNativeBuildInputs.nix
+++ /dev/null
@@ -1,117 +0,0 @@
-pkgs: {
-  # sort -t '=' -k 2
-  RAppArmor = [ pkgs.apparmor ];
-  SOD = [ pkgs.cudatoolkit ]; # requres CL/cl.h
-  Rssa = [ pkgs.fftw ];
-  fftw = [ pkgs.fftw ];
-  fftwtools = [ pkgs.fftw ];
-  kza = [ pkgs.fftw ];
-  mwaved = [ pkgs.fftw ];
-  spate = [ pkgs.fftw ];
-  chebpol = [ pkgs.fftw ];
-  seewave = [ pkgs.fftw pkgs.libsndfile ];
-  rgeos = [ pkgs.geos ];
-  Rglpk = [ pkgs.glpk ];
-  RCA = [ pkgs.gmp ];
-  gmp = [ pkgs.gmp ];
-  rcdd = [ pkgs.gmp ];
-  igraph = [ pkgs.gmp ];
-  glpkAPI = [ pkgs.gmp pkgs.glpk ];
-  sdcTable = [ pkgs.gmp pkgs.glpk ];
-  Rmpfr = [ pkgs.gmp pkgs.mpfr ];
-  BNSP = [ pkgs.gsl ];
-  BayesSAE = [ pkgs.gsl ];
-  BayesVarSel = [ pkgs.gsl ];
-  HiCseg = [ pkgs.gsl ];
-  KFKSDS = [ pkgs.gsl ];
-  R2GUESS = [ pkgs.gsl ];
-  RcppZiggurat = [ pkgs.gsl ];
-  SemiCompRisks = [ pkgs.gsl ];
-  VBLPCM = [ pkgs.gsl ];
-  abn = [ pkgs.gsl ];
-  cit = [ pkgs.gsl ];
-  libamtrack = [ pkgs.gsl ];
-  mixcat = [ pkgs.gsl ];
-  outbreaker = [ pkgs.gsl ];
-  pcaPA = [ pkgs.gsl ];
-  ridge = [ pkgs.gsl ];
-  simplexreg = [ pkgs.gsl ];
-  stsm = [ pkgs.gsl ];
-  survSNP = [ pkgs.gsl ];
-  topicmodels = [ pkgs.gsl ];
-  RcppGSL = [ pkgs.gsl ];
-  bnpmr = [ pkgs.gsl ];
-  geoCount = [ pkgs.gsl ];
-  gsl = [ pkgs.gsl ];
-  mvabund = [ pkgs.gsl ];
-  diversitree = [ pkgs.gsl pkgs.fftw ];
-  VBmix = [ pkgs.gsl pkgs.fftw pkgs.qt4 ];
-  RGtk2 = [ pkgs.gtk2 ];
-  cairoDevice = [ pkgs.gtk2 ];
-  adimpro = [ pkgs.imagemagick ];
-  rjags = [ pkgs.jags ];
-  runjags = [ pkgs.jags ];
-  JavaGD = [ pkgs.jdk ];
-  RODBC = [ pkgs.libiodbc ];
-  RODBCext = [ pkgs.libiodbc ];
-  jpeg = [ pkgs.libjpeg ];
-  EMCluster = [ pkgs.liblapack ];
-  png = [ pkgs.libpng ];
-  rtiff = [ pkgs.libtiff ];
-  tiff = [ pkgs.libtiff ];
-  Cairo = [ pkgs.libtiff pkgs.libjpeg pkgs.cairo ];
-  XML = [ pkgs.libtool pkgs.libxml2 pkgs.xmlsec pkgs.libxslt ];
-  rpud = [ pkgs.linuxPackages.nvidia_x11 ];
-  CARramps = [ pkgs.linuxPackages.nvidia_x11 pkgs.liblapack ];
-  rgl = [ pkgs.mesa pkgs.x11 ];
-  ncdf = [ pkgs.netcdf ];
-  ncdf4 = [ pkgs.netcdf ];
-  pbdNCDF4 = [ pkgs.netcdf ];
-  RNetCDF = [ pkgs.netcdf pkgs.udunits ];
-  nloptr = [ pkgs.nlopt ];
-  npRmpi = [ pkgs.openmpi ];
-  pbdPROF = [ pkgs.openmpi ];
-  sprint = [ pkgs.openmpi ];
-  Rmpi = [ pkgs.openmpi ];
-  openssl = [ pkgs.openssl ];
-  PKI = [ pkgs.openssl ];
-  RSclient = [ pkgs.openssl ];
-  Rserve = [ pkgs.openssl ];
-  Rpoppler = [ pkgs.poppler ];
-  audio = [ pkgs.portaudio ];
-  rpg = [ pkgs.postgresql ];
-  RPostgreSQL = [ pkgs.postgresql ];
-  ssanv = [ pkgs.proj ];
-  proj4 = [ pkgs.proj ];
-  rgdal = [ pkgs.proj pkgs.gdal ];
-  RProtoBuf = [ pkgs.protobuf ];
-  rPython = [ pkgs.python ];
-  qtpaint = [ pkgs.qt4 ];
-  qtbase = [ pkgs.qt4 ];
-  BayesXsrc = [ pkgs.readline pkgs.ncurses ];
-  udunits2 = [ pkgs.udunits pkgs.expat ];
-  tkrplot = [ pkgs.xlibs.libX11 ];
-  rzmq = [ pkgs.zeromq2 ];
-  PopGenome = [ pkgs.zlib ];
-  RJaCGH = [ pkgs.zlib ];
-  RcppCNPy = [ pkgs.zlib ];
-  Rniftilib = [ pkgs.zlib ];
-  WhopGenome = [ pkgs.zlib ];
-  devEMF = [ pkgs.zlib ];
-  gdsfmt = [ pkgs.zlib ];
-  rbamtools = [ pkgs.zlib ];
-  rmatio = [ pkgs.zlib ];
-  RVowpalWabbit = [ pkgs.zlib pkgs.boost ];
-  seqminer = [ pkgs.zlib pkgs.bzip2 ];
-  rphast = [ pkgs.zlib pkgs.bzip2 pkgs.gzip pkgs.readline ];
-  rtfbs = [ pkgs.zlib pkgs.bzip2 pkgs.gzip pkgs.readline ];
-  Rhpc = [ pkgs.zlib pkgs.bzip2 pkgs.icu pkgs.lzma pkgs.openmpi pkgs.pcre ];
-  SAVE = [ pkgs.zlib pkgs.bzip2 pkgs.icu pkgs.lzma pkgs.pcre ];
-  RcppOctave = [ pkgs.zlib pkgs.bzip2 pkgs.icu pkgs.lzma pkgs.pcre pkgs.octave ];
-  rJava = [ pkgs.zlib pkgs.bzip2 pkgs.icu pkgs.lzma pkgs.pcre pkgs.jdk pkgs.libzip ];
-  R2SWF = [ pkgs.zlib pkgs.libpng pkgs.freetype ];
-  sysfonts = [ pkgs.zlib pkgs.libpng pkgs.freetype ];
-  showtext = [ pkgs.zlib pkgs.libpng pkgs.icu pkgs.freetype ];
-  XBRL = [ pkgs.zlib pkgs.libxml2 ];
-  RMySQL = [ pkgs.zlib pkgs.mysql ];
-}
