From: "Cursor Agent" <cursoragent@cursor.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/19] python3Packages.mpi-pytest: 2025.7 -> 2026.0
Date: Tue, 22 Dec 2026 14:24:26 +0000
Message-ID: <605994.patch.9a91419d8da1@nixpkgs.nixlore.dev>
In-Reply-To: <605994@nixpkgs.nixlore.dev>
References: <605994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605994/commits/9a91419d8da1b08d2e145f6c79e8c163353196af
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222142426.5rJ71z8fqlB9n96DDsrWdTle2sKqUrruiMNhnvRDHhM@z>

Diff: https://github.com/firedrakeproject/mpi-pytest/compare/v2025.7...2026.0
Changelog: https://github.com/firedrakeproject/mpi-pytest/releases/tag/2026.0
Assisted-by: Antigravity (Gemini 4 Neon)
Co-authored-by: qbisicwate <qbisicwate@gmail.com>
---
 pkgs/development/python-modules/mpi-pytest/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/mpi-pytest/default.nix b/pkgs/development/python-modules/mpi-pytest/default.nix
index cf908f2a0e32..67c81f21c95d 100644
--- a/pkgs/development/python-modules/mpi-pytest/default.nix
+++ b/pkgs/development/python-modules/mpi-pytest/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mpi-pytest";
-  version = "2025.7";
+  version = "2026.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "firedrakeproject";
     repo = "mpi-pytest";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-TZj1hObMVzYfAUC0UjXMvUThbKCNdiB1FMSA0AHjZ9s=";
+    tag = finalAttrs.version;
+    hash = "sha256-tlYPcfNOixbmBqBhvaBNpgyyR2Lkfq6V3NocyFKoRFU=";
   };
 
   build-system = [
@@ -45,7 +45,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     homepage = "https://github.com/firedrakeproject/mpi-pytest";
     description = "Pytest plugin that lets you run tests in parallel with MPI";
-    changelog = "https://github.com/firedrakeproject/mpi-pytest/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/firedrakeproject/mpi-pytest/releases/tag/${finalAttrs.version}";
     license = lib.licenses.lgpl3Plus;
     maintainers = with lib.maintainers; [ qbisi ];
   };
