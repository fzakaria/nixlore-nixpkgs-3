From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs: give melpa and melpa-stable own scope
Date: Mon, 05 Mar 2018 15:26:04 +0000
Message-ID: <36345.patch.ef5919d9a5ac@nixpkgs.nixlore.dev>
In-Reply-To: <36345@nixpkgs.nixlore.dev>
References: <36345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36345/commits/ef5919d9a5aceb96c089d7330f6bab2e317267b7
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Melpa and Melpa Stable interfere with each other. Before this, Melpa
unstable will pull in dependencies from MelpaStable (even when Melpa
has the dependency). This moves melpa unstable and stable into their
own scopes to keep them separate.
---
 pkgs/top-level/emacs-packages.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 99863eb76a88..8c38f0956d87 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -383,11 +383,21 @@ let
   };
 
 in
-  lib.makeScope newScope (self:
+
+  # melpaStable and melpa have the same packages
+  # so give each its own scope to make sure
+  # they don't interfere with each other
+
+  (lib.makeScope newScope (self:
     {}
     // melpaPackages self
     // elpaPackages self
+    // orgPackages self
+    // packagesFun self
+  )) // (lib.makeScope newScope (self:
+    {}
     // melpaStablePackages self
+    // elpaPackages self
     // orgPackages self
     // packagesFun self
-  )
+  ))
