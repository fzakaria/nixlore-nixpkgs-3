From: "nagatopain" <iuns@outlook.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Changing the module name to lower-case
Date: Sat, 19 May 2018 13:02:44 +0000
Message-ID: <40767.patch.710a48aca21c@nixpkgs.nixlore.dev>
In-Reply-To: <40767@nixpkgs.nixlore.dev>
References: <40767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40767/commits/710a48aca21c873b1772874802ea81ef706c1dd1
X-GitHub-Login: PsyanticY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ModernGL/default.nix | 1 +
 pkgs/top-level/python-packages.nix                   | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ModernGL/default.nix b/pkgs/development/python-modules/ModernGL/default.nix
index a1a309d8d016..f77965639d1c 100644
--- a/pkgs/development/python-modules/ModernGL/default.nix
+++ b/pkgs/development/python-modules/ModernGL/default.nix
@@ -19,6 +19,7 @@ buildPythonPackage rec {
   checkPhase = ''
     py.test
   '';
+
   meta = with stdenv.lib; {
     description = "ModernGL: High performance rendering for Python 3";
     homepage = https://github.com/cprogrammer1994/ModernGL;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 78456efe76f3..3c3118327614 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -279,7 +279,7 @@ in {
 
   mail-parser = callPackage ../development/python-modules/mail-parser { };
 
-  ModernGL = callPackage ../development/python-modules/ModernGL { };
+  moderngl = callPackage ../development/python-modules/ModernGL { };
 
   mpi4py = callPackage ../development/python-modules/mpi4py {
     mpi = pkgs.openmpi;
