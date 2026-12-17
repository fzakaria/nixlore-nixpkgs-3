From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pdb2pqr: migrate wrapper to by-name
Date: Thu, 17 Dec 2026 01:26:50 +0000
Message-ID: <603471.patch.a001ef692f80@nixpkgs.nixlore.dev>
In-Reply-To: <603471@nixpkgs.nixlore.dev>
References: <603471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603471/commits/a001ef692f80226cc3f6e73bd2f36e60c574d8c3
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdb2pqr/package.nix | 5 +++++
 pkgs/top-level/all-packages.nix     | 2 --
 2 files changed, 5 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/pd/pdb2pqr/package.nix

diff --git a/pkgs/by-name/pd/pdb2pqr/package.nix b/pkgs/by-name/pd/pdb2pqr/package.nix
new file mode 100644
index 000000000000..8d4a3a853a75
--- /dev/null
+++ b/pkgs/by-name/pd/pdb2pqr/package.nix
@@ -0,0 +1,5 @@
+{
+  python3Packages,
+}:
+
+python3Packages.toPythonApplication python3Packages.pdb2pqr
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3396e4d86929..26fcb4673e06 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9059,8 +9059,6 @@ with pkgs;
 
   ### SCIENCE/CHEMISTY
 
-  pdb2pqr = with python3Packages; toPythonApplication pdb2pqr;
-
   siesta-mpi = callPackage ../by-name/si/siesta/package.nix { useMpi = true; };
 
   ### SCIENCE/BIOLOGY
