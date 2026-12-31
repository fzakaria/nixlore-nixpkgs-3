From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nix-heuristic-gc: migrate to pyproject
Date: Thu, 31 Dec 2026 01:06:42 +0000
Message-ID: <609663.patch.13b9c7fc9ccb@nixpkgs.nixlore.dev>
In-Reply-To: <609663@nixpkgs.nixlore.dev>
References: <609663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609663/commits/13b9c7fc9ccba303a436af9b9a4b0f356dfc62d3
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-heuristic-gc/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nix-heuristic-gc/package.nix b/pkgs/by-name/ni/nix-heuristic-gc/package.nix
index 79846824c36d..9f2ac13ba62e 100644
--- a/pkgs/by-name/ni/nix-heuristic-gc/package.nix
+++ b/pkgs/by-name/ni/nix-heuristic-gc/package.nix
@@ -10,7 +10,8 @@
 python3Packages.buildPythonPackage rec {
   pname = "nix-heuristic-gc";
   version = "0.7.5";
-  format = "setuptools";
+  pyproject = true;
+
   src = fetchFromGitHub {
     owner = "risicle";
     repo = "nix-heuristic-gc";
@@ -26,15 +27,19 @@ python3Packages.buildPythonPackage rec {
     nixVersions.nixComponents_2_35.nix-store
     nixVersions.nixComponents_2_35.nix-main
     python3Packages.pybind11
-    python3Packages.setuptools
   ];
+
   nativeBuildInputs = [
     pkg-config
   ];
-  propagatedBuildInputs = [
+
+  build-system = [ python3Packages.setuptools ];
+
+  dependencies = [
     python3Packages.humanfriendly
     python3Packages.rustworkx
   ];
+
   checkInputs = [ python3Packages.pytestCheckHook ];
 
   preCheck = "mv nix_heuristic_gc .nix_heuristic_gc";
