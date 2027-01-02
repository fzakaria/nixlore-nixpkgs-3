From: "Patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] php.buildComposerProject2: show why composer validation failed
Date: Sat, 02 Jan 2027 14:28:07 +0000
Message-ID: <610641.patch.175715530c1a@nixpkgs.nixlore.dev>
In-Reply-To: <610641@nixpkgs.nixlore.dev>
References: <610641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610641/commits/175715530c1a5c699c3d59d387c5679ea3f681bb
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-support/php/builders/v2/hooks/php-script-utils.bash | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/php/builders/v2/hooks/php-script-utils.bash b/pkgs/build-support/php/builders/v2/hooks/php-script-utils.bash
index 83dce2e9715a..6044040e5145 100644
--- a/pkgs/build-support/php/builders/v2/hooks/php-script-utils.bash
+++ b/pkgs/build-support/php/builders/v2/hooks/php-script-utils.bash
@@ -20,7 +20,7 @@ setComposerEnvVariables() {
 }
 
 checkComposerValidate() {
-  command="composer validate --strict --quiet --no-interaction --no-check-all --no-check-lock"
+  command="composer validate --strict --no-ansi --no-interaction --no-check-all --no-check-lock"
   if ! $command; then
     echo
     echo -e "\e[31mERROR: composer files validation failed\e[0m"
@@ -45,7 +45,7 @@ checkComposerValidate() {
     fi
   fi
 
-  command="composer validate --strict --no-ansi --no-interaction --quiet --no-check-all --check-lock"
+  command="composer validate --strict --no-ansi --no-interaction --no-check-all --check-lock"
   if ! $command; then
     echo
     echo -e "\e[31mERROR: composer files validation failed\e[0m"
