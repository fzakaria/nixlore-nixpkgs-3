From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] commonmark -> org
Date: Tue, 29 Oct 2019 12:00:55 +0000
Message-ID: <72244.patch.15baecd3a875@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/15baecd3a875af99064212f8df01bbd5af1f5fc8
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/r.section.md  | 120 ------------------------
 doc/languages-frameworks/r.section.org | 124 +++++++++++++++++++++++++
 2 files changed, 124 insertions(+), 120 deletions(-)
 delete mode 100644 doc/languages-frameworks/r.section.md
 create mode 100644 doc/languages-frameworks/r.section.org

diff --git a/doc/languages-frameworks/r.section.md b/doc/languages-frameworks/r.section.md
deleted file mode 100644
index d4e1617779ce..000000000000
--- a/doc/languages-frameworks/r.section.md
+++ /dev/null
@@ -1,120 +0,0 @@
-R
-=
-
-## Installation
-
-Define an environment for R that contains all the libraries that you'd like to
-use by adding the following snippet to your $HOME/.config/nixpkgs/config.nix file:
-
-```nix
-{
-    packageOverrides = super: let self = super.pkgs; in
-    {
-
-        rEnv = super.rWrapper.override {
-            packages = with self.rPackages; [
-                devtools
-                ggplot2
-                reshape2
-                yaml
-                optparse
-                ];
-        };
-    };
-}
-```
-
-Then you can use `nix-env -f "<nixpkgs>" -iA rEnv` to install it into your user
-profile. The set of available libraries can be discovered by running the
-command `nix-env -f "<nixpkgs>" -qaP -A rPackages`. The first column from that
-output is the name that has to be passed to rWrapper in the code snipped above.
-
-However, if you'd like to add a file to your project source to make the
-environment available for other contributors, you can create a `default.nix`
-file like so:
-```nix
-let
-  pkgs = import <nixpkgs> {};
-  stdenv = pkgs.stdenv;
-in with pkgs; {
-  myProject = stdenv.mkDerivation {
-    name = "myProject";
-    version = "1";
-    src = if pkgs.lib.inNixShell then null else nix;
-
-    buildInputs = with rPackages; [
-      R
-      ggplot2
-      knitr
-    ];
-  };
-}
-```
-and then run `nix-shell .` to be dropped into a shell with those packages
-available.
-
-## RStudio
-
-RStudio uses a standard set of packages and ignores any custom R
-environments or installed packages you may have.  To create a custom
-environment, see `rstudioWrapper`, which functions similarly to
-`rWrapper`:
-
-```nix
-{
-    packageOverrides = super: let self = super.pkgs; in
-    {
-
-        rstudioEnv = super.rstudioWrapper.override {
-            packages = with self.rPackages; [
-                dplyr
-                ggplot2
-                reshape2
-                ];
-        };
-    };
-}
-```
-
-Then like above, `nix-env -f "<nixpkgs>" -iA rstudioEnv` will install
-this into your user profile.
-
-Alternatively, you can create a self-contained `shell.nix` without the need to
-modify any configuration files:
-
-```nix
-{ pkgs ? import <nixpkgs> {}
-}:
-
-pkgs.rstudioWrapper.override {
-  packages = with pkgs.rPackages; [ dplyr ggplot2 reshape2 ];
-}
-
-```
-
-Executing `nix-shell` will then drop you into an environment equivalent to the
-one above. If you need additional packages just add them to the list and
-re-enter the shell.
-
-## Updating the package set
-
-```bash
-nix-shell generate-shell.nix
-
-Rscript generate-r-packages.R cran  > cran-packages.nix.new
-mv cran-packages.nix.new cran-packages.nix
-
-Rscript generate-r-packages.R bioc  > bioc-packages.nix.new
-mv bioc-packages.nix.new bioc-packages.nix
-```
-
-`generate-r-packages.R <repo>` reads  `<repo>-packages.nix`, therefor the renaming.
-
-
-## Testing if the Nix-expression could be evaluated
-
-```bash
-nix-build test-evaluation.nix --dry-run
-```
-
-If this exits fine, the expression is ok. If not, you have to edit `default.nix`
diff --git a/doc/languages-frameworks/r.section.org b/doc/languages-frameworks/r.section.org
new file mode 100644
index 000000000000..695f63b21228
--- /dev/null
+++ b/doc/languages-frameworks/r.section.org
@@ -0,0 +1,124 @@
+* R
+
+** Installation
+
+Define an environment for R that contains all the libraries that you'd
+like to use by adding the following snippet to your
+$HOME/.config/nixpkgs/config.nix file:
+
+#+BEGIN_EXAMPLE
+  {
+      packageOverrides = super: let self = super.pkgs; in
+      {
+
+          rEnv = super.rWrapper.override {
+              packages = with self.rPackages; [
+                  devtools
+                  ggplot2
+                  reshape2
+                  yaml
+                  optparse
+                  ];
+          };
+      };
+  }
+#+END_EXAMPLE
+
+Then you can use =nix-env -f "<nixpkgs>" -iA rEnv= to install it into
+your user profile. The set of available libraries can be discovered by
+running the command =nix-env -f "<nixpkgs>" -qaP -A rPackages=. The
+first column from that output is the name that has to be passed to
+rWrapper in the code snipped above.
+
+However, if you'd like to add a file to your project source to make the
+environment available for other contributors, you can create a
+=default.nix= file like so:
+
+#+BEGIN_EXAMPLE
+  let
+    pkgs = import <nixpkgs> {};
+    stdenv = pkgs.stdenv;
+  in with pkgs; {
+    myProject = stdenv.mkDerivation {
+      name = "myProject";
+      version = "1";
+      src = if pkgs.lib.inNixShell then null else nix;
+
+      buildInputs = with rPackages; [
+        R
+        ggplot2
+        knitr
+      ];
+    };
+  }
+#+END_EXAMPLE
+
+and then run =nix-shell .= to be dropped into a shell with those
+packages available.
+
+** RStudio
+
+RStudio uses a standard set of packages and ignores any custom R
+environments or installed packages you may have. To create a custom
+environment, see =rstudioWrapper=, which functions similarly to
+=rWrapper=:
+
+#+BEGIN_EXAMPLE
+  {
+      packageOverrides = super: let self = super.pkgs; in
+      {
+
+          rstudioEnv = super.rstudioWrapper.override {
+              packages = with self.rPackages; [
+                  dplyr
+                  ggplot2
+                  reshape2
+                  ];
+          };
+      };
+  }
+#+END_EXAMPLE
+
+Then like above, =nix-env -f "<nixpkgs>" -iA rstudioEnv= will install
+this into your user profile.
+
+Alternatively, you can create a self-contained =shell.nix= without the
+need to modify any configuration files:
+
+#+BEGIN_EXAMPLE
+  { pkgs ? import <nixpkgs> {}
+  }:
+
+  pkgs.rstudioWrapper.override {
+    packages = with pkgs.rPackages; [ dplyr ggplot2 reshape2 ];
+  }
+
+#+END_EXAMPLE
+
+Executing =nix-shell= will then drop you into an environment equivalent
+to the one above. If you need additional packages just add them to the
+list and re-enter the shell.
+
+** Updating the package set
+
+#+BEGIN_SRC sh
+  nix-shell generate-shell.nix
+
+  Rscript generate-r-packages.R cran  > cran-packages.nix.new
+  mv cran-packages.nix.new cran-packages.nix
+
+  Rscript generate-r-packages.R bioc  > bioc-packages.nix.new
+  mv bioc-packages.nix.new bioc-packages.nix
+#+END_SRC
+
+=generate-r-packages.R <repo>= reads =<repo>-packages.nix=, therefor the
+renaming.
+
+** Testing if the Nix-expression could be evaluated
+
+#+BEGIN_SRC sh
+  nix-build test-evaluation.nix --dry-run
+#+END_SRC
+
+If this exits fine, the expression is ok. If not, you have to edit
+=default.nix=
