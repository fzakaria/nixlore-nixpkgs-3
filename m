From: "gerrydoro" <gerrydoro97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pcp: 7.1.1-unstable-2026-03-28 -> 7.2.2
Date: Fri, 20 Nov 2026 00:05:38 +0000
Message-ID: <590676.patch.5d1cb8cac456@nixpkgs.nixlore.dev>
In-Reply-To: <590676@nixpkgs.nixlore.dev>
References: <590676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590676/commits/5d1cb8cac45631db66b086799194992f27500cf7
X-GitHub-Login: gerrydoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120000538.jGJy8p4QgdKP4RPKJwIBrb4vrxu4M3KjTpygzG1s7VE@z>

Update to latest stable release 7.2.2 from November 2026.
Upstream now tags releases consistently.

Fix broken pmtop.1.gz man page symlink (htop subdirectory not built).
---
 pkgs/by-name/pc/pcp/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pc/pcp/package.nix b/pkgs/by-name/pc/pcp/package.nix
index f5fcbf1a50e4..4210e0441aeb 100644
--- a/pkgs/by-name/pc/pcp/package.nix
+++ b/pkgs/by-name/pc/pcp/package.nix
@@ -40,17 +40,17 @@
 
 stdenv.mkDerivation {
   pname = "pcp";
-  version = "7.1.1-unstable-2026-03-28";
+  version = "7.2.2";
 
-  # Upstream does not tag releases consistently, so we pin to a specific commit.
+  # Upstream now tags releases consistently.
   # NOTE: upstream has a flake.nix with package and NixOS module definitions:
   # https://github.com/performancecopilot/pcp/blob/main/flake.nix
   # For standalone use, `nix run github:performancecopilot/pcp` may be simpler.
   src = fetchFromGitHub {
     owner = "performancecopilot";
     repo = "pcp";
-    rev = "fd1045aabffa72f9ad2ff3aa3372993ab767a7a3";
-    hash = "sha256-N+W+WqJTYqffFIEWOzWqF5Qz3picu1OPcxb3SHpqlfA=";
+    rev = "87fc51f5ea667b1b532a03752b1a9091b5d6b3de";
+    hash = "sha256-3AO8O6Ux2HkjiMEQg7GC6K/0q/c2GJGepmSlZt/a19c=";
   };
 
   outputs = [
@@ -276,6 +276,9 @@ stdenv.mkDerivation {
       mkdir -p $man/share
       mv $out/share/man $man/share/
     fi
+    # Remove broken pmtop.1.gz symlink (points to non-existent pcp-htop.1.gz)
+    # htop subdirectory is not built in current build system
+    rm -f "$man/share/man/man1/pmtop.1.gz" 2>/dev/null || true
     for docdir in $out/share/doc/pcp*; do
       if [ -d "$docdir" ]; then
         mkdir -p $doc/share/doc
