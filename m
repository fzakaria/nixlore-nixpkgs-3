From: "Michel Kuhlmann" <michel@kuhlmanns.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] r-modules: add information from the wiki to the README
Date: Wed, 03 Jun 2015 12:31:52 +0000
Message-ID: <8154.patch.a0b93d7959bc@nixpkgs.nixlore.dev>
In-Reply-To: <8154@nixpkgs.nixlore.dev>
References: <8154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8154/commits/a0b93d7959bc1fba65aa08d8cc8d03f78e44da09
X-GitHub-Login: michelk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/README.md | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/r-modules/README.md b/pkgs/development/r-modules/README.md
index d6030d979b67..15b9399fee2f 100644
--- a/pkgs/development/r-modules/README.md
+++ b/pkgs/development/r-modules/README.md
@@ -1,17 +1,15 @@
 # R packages in NixOS
 
-## Development environment
-
+## Installation
 Define an environment for R that contains all the libraries that you'd like to
 use by adding the following snippet to your $HOME/.nixpkgs/config.nix file:
 
 ```nix
-
 {
     packageOverrides = super: let self = super.pkgs; in
     {
 
-        rWrapper = super.rWrapper.override {
+        rEnv = super.rWrapper.override {
             packages = with self.rPackages; [ 
                 devtools
                 ggplot2
@@ -22,9 +20,14 @@ use by adding the following snippet to your $HOME/.nixpkgs/config.nix file:
         };
     };
 }
-
 ```
 
+Then you can use `nix-env -f "<nixpkgs>" -iA rEnv` to install it into your user
+profile. The set of available libraries can be discovered by running the
+command `nix-env -f "<nixpkgs>" -qaP -A rPackages`. The first column from that
+output is the name that has to be passed to rWrapper in the code snipped above.
+Generally speaking, we have all of CRAN.
+
 ## Updating the CRAN package set
 
 ```bash
