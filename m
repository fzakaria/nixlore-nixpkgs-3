From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/47] Fix cedet's dependency on python (was `emacs24Packages.python')
Date: Sat, 22 Jun 2013 00:05:03 +0000
Message-ID: <664.patch.68860a0b19c3@nixpkgs.nixlore.dev>
In-Reply-To: <664@nixpkgs.nixlore.dev>
References: <664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/664/commits/68860a0b19c377a7263e036da3175caf031f5e6d
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Moritz Ulrich <moritz@tarn-vedra.de>
---
 pkgs/top-level/emacs-packages.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 9dd188e9e09e..5bf9478d6160 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -34,13 +34,14 @@ in rec {
         else
           value) (generatedPackages // otherPackages);
 
-  # Legacy emacs packages (not yet built via package.el). lowPrio
-  # because there might be newer releases in the generated package
-  # list.
+  # Legacy emacs packages, not yet built via package.el or newer
+  # version
   otherPackages = {
     autoComplete = callPackage ../applications/editors/emacs-modes/auto-complete { };
     bbdb = callPackage ../applications/editors/emacs-modes/bbdb { };
-    cedet = callPackage ../applications/editors/emacs-modes/cedet { };
+    cedet = callPackage ../applications/editors/emacs-modes/cedet {
+      python = pkgs.python;
+    };
     calfw = callPackage ../applications/editors/emacs-modes/calfw { };
     coffee = callPackage ../applications/editors/emacs-modes/coffee { };
     colorTheme = callPackage ../applications/editors/emacs-modes/color-theme { };
