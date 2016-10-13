From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] r-modules: fix and use nix-shell --pure
Date: Thu, 13 Oct 2016 21:01:44 +0000
Message-ID: <19531.patch.14d8be6c90b2@nixpkgs.nixlore.dev>
In-Reply-To: <19531@nixpkgs.nixlore.dev>
References: <19531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19531/commits/14d8be6c90b2c6835e4c6beaeb78c61513815bc2
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Encourage use of nix-shell --pure to increase reproducibility

Add required wget dependency to nix shell definition

Fixes #19530
---
 pkgs/development/r-modules/README.md          | 13 +++++--------
 pkgs/development/r-modules/generate-shell.nix |  3 ++-
 2 files changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/r-modules/README.md b/pkgs/development/r-modules/README.md
index 3a88f45b4ccb..33b2a97bba7e 100644
--- a/pkgs/development/r-modules/README.md
+++ b/pkgs/development/r-modules/README.md
@@ -31,18 +31,15 @@ output is the name that has to be passed to rWrapper in the code snipped above.
 
 ## Updating the package set
 
+To update the three main package sets, run the following commands:
 ```bash
-Rscript generate-r-packages.R cran  > cran-packages.nix.new
-mv cran-packages.nix.new cran-packages.nix
+nix-shell --pure generate-shell.nix --command "Rscript generate-r-packages.R cran > cran-packages.nix.new && mv cran-packages.nix.new cran-packages.nix"
 
-Rscript generate-r-packages.R bioc  > bioc-packages.nix.new
-mv bioc-packages.nix.new bioc-packages.nix
+nix-shell --pure generate-shell.nix --command "Rscript generate-r-packages.R bioc > bioc-packages.nix.new && mv bioc-packages.nix.new bioc-packages.nix"
 
-Rscript generate-r-packages.R irkernel  > irkernel-packages.nix.new
-mv irkernel-packages.nix.new irkernel-packages.nix
+nix-shell --pure generate-shell.nix --command "Rscript generate-r-packages.R irkernel > irkernel-packages.nix.new && mv irkernel-packages.nix.new irkernel-packages.nix"
 ```
-
-`generate-r-packages.R <repo>` reads  `<repo>-packages.nix`, therefor the renaming.
+`generate-r-packages.R <repo>` reads  `<repo>-packages.nix`, which makes the redirection/renaming necessary.
 
 
 ## Testing if the Nix-expression could be evaluated
diff --git a/pkgs/development/r-modules/generate-shell.nix b/pkgs/development/r-modules/generate-shell.nix
index 43c97e009c7e..1ea49648c97b 100644
--- a/pkgs/development/r-modules/generate-shell.nix
+++ b/pkgs/development/r-modules/generate-shell.nix
@@ -5,7 +5,8 @@ stdenv.mkDerivation {
 
   buildCommand = "exit 1";
 
-  nativeBuildInputs = [ 
+  buildInputs = [ wget ];
+  nativeBuildInputs = [
     (rWrapper.override {
       packages = with rPackages; [
         data_table
