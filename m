From: "Benjamin Andresen" <bandresen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cask: fix incorrect exec
Date: Sat, 23 Jun 2018 11:09:11 +0000
Message-ID: <42419.patch.b26755c14fcf@nixpkgs.nixlore.dev>
In-Reply-To: <42419@nixpkgs.nixlore.dev>
References: <42419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42419/commits/b26755c14fcf4cc58a2b6a4aace36a8c8eec22a8
X-GitHub-Login: bennyandresen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/cask/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/build-managers/cask/default.nix b/pkgs/development/tools/build-managers/cask/default.nix
index 234dab99c03c..3a100f3bd824 100644
--- a/pkgs/development/tools/build-managers/cask/default.nix
+++ b/pkgs/development/tools/build-managers/cask/default.nix
@@ -1,11 +1,10 @@
-{ emacsPackagesNg, writeScriptBin }:
+{ emacsPackages, writeScriptBin }:
 let
 
-  emacs = emacsPackagesNg.emacsWithPackages (epkgs: [ epkgs.cask-package-toolset ]);
-  cpt = emacsPackagesNg.cask-package-toolset;
+  cask = emacsPackages.cask;
 
 in writeScriptBin "cask" ''
 #!/bin/sh
 
-exec ${emacs}/bin/emacs --script ${cpt}/share/emacs/site-lisp/elpa/cask-package-toolset-${cpt.version}/cask-package-toolset.el -- "$@"
+exec ${cask}/bin/cask $@
 ''
