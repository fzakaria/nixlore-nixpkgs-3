From: "Antoine R. Dumont (@ardumont)" <antoine.romain.dumont@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] emacs-packages: elpy add runtime dependencies on pythonpackages.elpy
Date: Thu, 01 Oct 2015 11:51:32 +0000
Message-ID: <10167.patch.2f5cbb1b625a@nixpkgs.nixlore.dev>
In-Reply-To: <10167@nixpkgs.nixlore.dev>
References: <10167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10167/commits/2f5cbb1b625a286cb7dc5bd2f9093dda828b3d01
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix   | 1 +
 pkgs/top-level/emacs-packages.nix | 4 +++-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5bb5c8183781..5d5b7771d427 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11287,6 +11287,7 @@ let
 
     external = {
       inherit (haskellPackages) ghc-mod structured-haskell-mode Agda;
+      inherit (pythonPackages) elpy;
     };
   };
 
diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 360096aa1ffb..d331850b504b 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -442,7 +442,7 @@ let self = _self // overrides;
 
   elpy = melpaBuild rec {
     pname   = "elpy";
-    version = "1.9.0";
+    version = external.elpy.version;
     src = fetchFromGitHub {
       owner  = "jorgenschaefer";
       repo   = pname;
@@ -465,6 +465,8 @@ let self = _self // overrides;
       company find-file-in-project highlight-indentation pyvenv yasnippet
     ];
 
+    propagatedUserEnvPkgs = [ external.elpy ] ++ packageRequires;
+
     meta = {
       description = "Emacs Python Development Environment";
       longDescription = ''
