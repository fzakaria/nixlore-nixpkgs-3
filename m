From: "mucaho" <mkucko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode: shrink derivation size
Date: Mon, 04 Apr 2016 01:55:39 +0000
Message-ID: <14434.patch.0c195db5dd33@nixpkgs.nixlore.dev>
In-Reply-To: <14434@nixpkgs.nixlore.dev>
References: <14434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14434/commits/0c195db5dd33d3c2ab5e690659ba8d34fa70579d
X-GitHub-Login: mucaho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prune out compile-time dependencies.
---
 pkgs/applications/editors/vscode/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/default.nix b/pkgs/applications/editors/vscode/default.nix
index c1903f0c5cf2..64b46c2ac6ec 100644
--- a/pkgs/applications/editors/vscode/default.nix
+++ b/pkgs/applications/editors/vscode/default.nix
@@ -42,8 +42,8 @@ in
     '';
 
     buildPhase  = ''
-      # INSTALL COMPILE- & RUN-TIME DEPENDENCIES
-      echo "INSTALL COMPILE- & RUN-TIME DEPENDENCIES"
+      # BUILD COMPILE- & RUN-TIME DEPENDENCIES
+      echo "BUILD COMPILE- & RUN-TIME DEPENDENCIES"
       mkdir -p ./tmp
       HOME=./tmp ./scripts/npm.sh install
 
@@ -60,6 +60,10 @@ in
     '';
 
     installPhase = ''
+      # PRUNE COMPILE-TIME DEPENDENCIES
+      echo "PRUNE COMPILE-TIME DEPENDENCIES"
+      npm prune --production
+
       # COPY FILES NEEDED FOR RUNNING APPLICATION TO OUT DIRECTORY
       echo "COPY FILES NEEDED FOR RUNNING APPLICATION TO OUT DIRECTORY"
       mkdir -p "$out"
