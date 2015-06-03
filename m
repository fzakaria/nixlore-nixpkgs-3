From: "Michel Kuhlmann" <michel@kuhlmanns.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] r-modules: add a basic README how to use and check expression
Date: Wed, 03 Jun 2015 12:31:51 +0000
Message-ID: <8154.patch.77c606fb901f@nixpkgs.nixlore.dev>
In-Reply-To: <8154@nixpkgs.nixlore.dev>
References: <8154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8154/commits/77c606fb901f0df1212e3ba2b8994982a19c8448
X-GitHub-Login: michelk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/README.md | 47 ++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/development/r-modules/README.md

diff --git a/pkgs/development/r-modules/README.md b/pkgs/development/r-modules/README.md
new file mode 100644
index 000000000000..d6030d979b67
--- /dev/null
+++ b/pkgs/development/r-modules/README.md
@@ -0,0 +1,47 @@
+# R packages in NixOS
+
+## Development environment
+
+Define an environment for R that contains all the libraries that you'd like to
+use by adding the following snippet to your $HOME/.nixpkgs/config.nix file:
+
+```nix
+
+{
+    packageOverrides = super: let self = super.pkgs; in
+    {
+
+        rWrapper = super.rWrapper.override {
+            packages = with self.rPackages; [ 
+                devtools
+                ggplot2
+                reshape2
+                yaml
+                optparse
+                ];
+        };
+    };
+}
+
+```
+
+## Updating the CRAN package set
+
+```bash
+Rscript generate-cran-packages.R > cran-packages.nix.new
+mv cran-packages.nix.new cran-packages.nix
+```
+
+`generate-cran-packages.R` reads  `cran-packages.nix`, therefor the renaming.
+
+## Testing if the Nix-expression could be evaluated
+
+```bash
+nix-env -f ../../.. -qaP -A rPackages | tail -1
+edit default.nix
+```
+
+If this exits fine, the expression is ok.
+
+
+
