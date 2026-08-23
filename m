From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] treewide: remove redundant derivationArgs.strictDeps from buildEnv calls
Date: Sun, 23 Aug 2026 12:55:31 +0000
Message-ID: <555734.patch.4f1f82ed4023@nixpkgs.nixlore.dev>
In-Reply-To: <555734@nixpkgs.nixlore.dev>
References: <555734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555734/commits/4f1f82ed40234bea3b6f4663085f78cbada4ebea
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260823125531.R9JmJl6lFnfNbhye1mhcQHRlsCTy8B1egwBxu5GXUtw@z>

---
 pkgs/by-name/fl/flatpak-builder-tools/package.nix    | 1 -
 pkgs/development/interpreters/python/wrapper.nix     | 2 --
 pkgs/servers/sql/postgresql/wrapper.nix              | 1 -
 pkgs/tools/typesetting/tex/texlive/build-tex-env.nix | 2 --
 4 files changed, 6 deletions(-)

diff --git a/pkgs/by-name/fl/flatpak-builder-tools/package.nix b/pkgs/by-name/fl/flatpak-builder-tools/package.nix
index 0420ee7d3fb9..34a13467645c 100644
--- a/pkgs/by-name/fl/flatpak-builder-tools/package.nix
+++ b/pkgs/by-name/fl/flatpak-builder-tools/package.nix
@@ -37,7 +37,6 @@ buildEnv {
 
   derivationArgs = {
     inherit src;
-    strictDeps = true;
   };
 
   passthru.updateScript = unstableGitUpdater { };
diff --git a/pkgs/development/interpreters/python/wrapper.nix b/pkgs/development/interpreters/python/wrapper.nix
index 7aa8bae3cacb..f2562c3ec456 100644
--- a/pkgs/development/interpreters/python/wrapper.nix
+++ b/pkgs/development/interpreters/python/wrapper.nix
@@ -76,8 +76,6 @@ let
       ''
       + postBuild;
 
-      derivationArgs.strictDeps = true;
-
       inherit (python) meta;
 
       passthru = python.passthru // {
diff --git a/pkgs/servers/sql/postgresql/wrapper.nix b/pkgs/servers/sql/postgresql/wrapper.nix
index dbdfb136a2b5..64f9bdf19e36 100644
--- a/pkgs/servers/sql/postgresql/wrapper.nix
+++ b/pkgs/servers/sql/postgresql/wrapper.nix
@@ -38,7 +38,6 @@ buildEnv (finalAttrs: {
   ];
 
   derivationArgs = {
-    strictDeps = true;
     nativeBuildInputs = [ makeBinaryWrapper ];
   };
 
diff --git a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
index d3a27bd9dbf8..114210b2e7a4 100644
--- a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
+++ b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
@@ -474,8 +474,6 @@ lib.fix (
           builtins.attrValues nonEnvOutputs
         );
 
-        strictDeps = true;
-
         nativeBuildInputs = [
           makeWrapper
           libfaketime
