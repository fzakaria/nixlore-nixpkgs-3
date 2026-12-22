From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nfs-ganesha: 15.14 -> 16.0
Date: Tue, 22 Dec 2026 14:12:13 +0000
Message-ID: <605991.patch.0a764631d1c6@nixpkgs.nixlore.dev>
In-Reply-To: <605991@nixpkgs.nixlore.dev>
References: <605991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605991/commits/0a764631d1c666705d4e6e2528216455caa4e978
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222141213.j4XCKwIbPNKuxbikbSGF5xbFuitOLnWkUTZxH5hXE04@z>

ntirpc: 15.11 -> 16.0
---
 pkgs/by-name/nf/nfs-ganesha/package.nix | 4 ++--
 pkgs/by-name/nt/ntirpc/package.nix      | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/nf/nfs-ganesha/package.nix b/pkgs/by-name/nf/nfs-ganesha/package.nix
index 5042a43fca2f..9e7a1bd7cdfb 100644
--- a/pkgs/by-name/nf/nfs-ganesha/package.nix
+++ b/pkgs/by-name/nf/nfs-ganesha/package.nix
@@ -27,7 +27,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nfs-ganesha";
-  version = "15.14"; # nixpkgs-update: no auto update
+  version = "16.0"; # nixpkgs-update: no auto update
 
   outputs = [
     "out"
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "nfs-ganesha";
     repo = "nfs-ganesha";
     tag = "V${finalAttrs.version}";
-    hash = "sha256-EpSqWEpfBWz7/kClt6z5c7w06YtR2fKhljX7iYT3zDA=";
+    hash = "sha256-cSJ8WrPN11x6yvuuev/YYgiBWVLbvzsVhcuKBchxjus=";
     fetchSubmodules = true;
   };
 
diff --git a/pkgs/by-name/nt/ntirpc/package.nix b/pkgs/by-name/nt/ntirpc/package.nix
index 899aa70125ce..3179f492b0d9 100644
--- a/pkgs/by-name/nt/ntirpc/package.nix
+++ b/pkgs/by-name/nt/ntirpc/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ntirpc";
-  version = "15.11"; # nixpkgs-update: no auto update
+  version = "16.0"; # nixpkgs-update: no auto update
 
   src = fetchFromGitHub {
     owner = "nfs-ganesha";
     repo = "ntirpc";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-CgSRianPcCuWyTY+VKMK3aQXjhBO7F7pDlY8oUAdTag=";
+    hash = "sha256-dkjRXkImP8o4/1BrBzW21NlJ6q55E4/11gfaCocxFq4=";
   };
 
   outputs = [
